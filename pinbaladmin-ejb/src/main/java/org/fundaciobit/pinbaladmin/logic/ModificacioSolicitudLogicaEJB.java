package org.fundaciobit.pinbaladmin.logic;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

import javax.annotation.security.PermitAll;
import javax.ejb.EJB;
import javax.ejb.Stateless;

import org.fundaciobit.genapp.common.i18n.I18NException;
import org.fundaciobit.genapp.common.query.Where;
import org.fundaciobit.pinbaladmin.commons.utils.Constants;
import org.fundaciobit.pinbaladmin.ejb.ModificacioSolicitudEJB;
import org.fundaciobit.pinbaladmin.ejb.ServeiService;
import org.fundaciobit.pinbaladmin.logic.ContacteLogicaService;
import org.fundaciobit.pinbaladmin.logic.InfoMadridLogicaService;
import org.fundaciobit.pinbaladmin.model.entity.Contacte;
import org.fundaciobit.pinbaladmin.model.entity.Document;
import org.fundaciobit.pinbaladmin.model.entity.ModificacioSolicitud;
import org.fundaciobit.pinbaladmin.model.entity.SolicitudServei;
import org.fundaciobit.pinbaladmin.model.fields.ModificacioSolicitudFields;
import org.fundaciobit.pinbaladmin.model.fields.SolicitudServeiFields;
import org.fundaciobit.pinbaladmin.persistence.DocumentSolicitudJPA;
import org.fundaciobit.pinbaladmin.persistence.FitxerJPA;
import org.fundaciobit.pinbaladmin.persistence.InfoMadridJPA;
import org.fundaciobit.pinbaladmin.persistence.ModificacioSolicitudJPA;
import org.fundaciobit.pinbaladmin.persistence.SolicitudJPA;

/**
 * 
 * @author anadal
 *
 */
@Stateless(name = "ModificacioSolicitudLogicaEJB")
public class ModificacioSolicitudLogicaEJB extends ModificacioSolicitudEJB implements ModificacioSolicitudLogicaService {

	@EJB(mappedName = SolicitudLogicaService.JNDI_NAME)
    protected SolicitudLogicaService solicitudLogicaEjb;
    @EJB(mappedName = EventLogicaService.JNDI_NAME)
    protected EventLogicaService eventLogicaEjb;
    @EJB(mappedName = SolicitudServeiLogicaService.JNDI_NAME)
    protected SolicitudServeiLogicaService solicitudServeiLogicaEjb;
    @EJB(mappedName = ServeiService.JNDI_NAME)
    protected ServeiService serveiEjb;
    
    @EJB(mappedName = DocumentSolicitudLogicaService.JNDI_NAME)
    protected DocumentSolicitudLogicaService documentSolicitudLogicEjb;
    @EJB(mappedName = DocumentLogicaService.JNDI_NAME)
    protected DocumentLogicaService documentLogicaEjb;
    @EJB(mappedName = FitxerPublicLogicaService.JNDI_NAME)
    protected FitxerPublicLogicaService fitxerPublicLogicaEjb;

    @EJB(mappedName = ContacteLogicaService.JNDI_NAME)
    protected ContacteLogicaService contacteLogicaEjb;

    @EJB(mappedName = InfoMadridLogicaService.JNDI_NAME)
    protected InfoMadridLogicaService infoMadridLogicaEjb;
    
    @Override
    @PermitAll
    public ModificacioSolicitud create(ModificacioSolicitud instance) throws I18NException {
        return super.create(instance);
    }
    
    @Override
    @PermitAll
    public ModificacioSolicitudJPA findByPrimaryKey(Long _ID_) {
        return (ModificacioSolicitudJPA)super.findByPrimaryKey(_ID_);
    }
    
	@Override
	@PermitAll
	public ModificacioSolicitud update(ModificacioSolicitud instance) throws I18NException {
		return super.update(instance);
	}

	/**
	 * Reuses an open amendment for the same request, refreshing its instructions,
	 * or creates a fully initialized draft when none exists.
	 */
	@Override
	@PermitAll
	public ModificacioSolicitudJPA obtenirOCrearEsmenaSolicitud(SolicitudJPA solicitud, String instruccions)
			throws I18NException {
		if (solicitud == null || instruccions == null || instruccions.trim().isEmpty()) {
			throw new I18NException("genapp.comodi", "Cal indicar una sol·licitud i les instruccions de l'esmena.");
		}
		if (instruccions.trim().length() > 2000) {
			throw new I18NException("genapp.comodi", "Les instruccions de l'esmena no poden superar els 2000 caràcters.");
		}

		List<ModificacioSolicitud> pendents = select(Where.AND(
				ModificacioSolicitudFields.SOLICITUDID.equal(solicitud.getSolicitudID()),
				ModificacioSolicitudFields.ESMENA.equal(true),
				ModificacioSolicitudFields.ESTATMODIFICACIO
						.equal(Constants.ESTAT_MODIFICACIO_SOLICITUD_CREACIO)));
		ModificacioSolicitudJPA esmena = null;
		for (ModificacioSolicitud pendent : pendents) {
			if (esmena == null || pendent.getModsoliID() < esmena.getModsoliID()) {
				esmena = (ModificacioSolicitudJPA) pendent;
			}
		}

		boolean crear = esmena == null;
		if (crear) {
			esmena = new ModificacioSolicitudJPA();
			esmena.setEsmena(true);
			esmena.setEstatModificacio(Constants.ESTAT_MODIFICACIO_SOLICITUD_CREACIO);
			esmena.setSolicitantUsername(null);
		}
		if (crear || esmena.getProcedimentCodi() == null) {
			inicialitzarDadesEsmena(esmena, solicitud);
		}
		esmena.setNotes(instruccions.trim());

		return crear ? (ModificacioSolicitudJPA) create(esmena) : (ModificacioSolicitudJPA) update(esmena);
	}

	private void inicialitzarDadesEsmena(ModificacioSolicitudJPA esmena, SolicitudJPA solicitud) {
		esmena.setSolicitudID(solicitud.getSolicitudID());
		esmena.setProcedimentCodi(solicitud.getProcedimentCodi());
		esmena.setProcedimentNom(solicitud.getProcedimentNom());
		esmena.setEstatID(solicitud.getEstatSolicitud());
		esmena.setDataInici(solicitud.getDataInici());
		esmena.setDataFi(solicitud.getDataFi());
		esmena.setProcedimentTipus(solicitud.getProcedimentTipus());
		esmena.setOrganID(solicitud.getOrganid());
		esmena.setConsentiment(solicitud.getConsentiment());
		esmena.setDoCconsentimentID(solicitud.getFitxerConsentimentID());
		esmena.setContacteTitularID(solicitud.getContacteTitularID());
		esmena.setContacteSolicitantID(solicitud.getContacteSolicitantID());
		esmena.setContacteGestAutID(solicitud.getContacteGestAutID());
		esmena.setContacteAuditoriaID(solicitud.getContacteAuditoriaID());
		esmena.setContacteTecnicID(solicitud.getContacteTecnicID());

		String nomContacte = null;
		String emailContacte = null;
		if (solicitud.getContacteSolicitantID() != null) {
			Contacte contacte = contacteLogicaEjb.findByPrimaryKey(solicitud.getContacteSolicitantID());
			if (contacte != null) {
				nomContacte = obtenerNombreCompleto(contacte);
				emailContacte = contacte.getMail();
			}
		}
		if (nomContacte == null || nomContacte.trim().isEmpty()) {
			nomContacte = solicitud.getPersonacontacteold();
		}
		if (emailContacte == null || emailContacte.trim().isEmpty()) {
			emailContacte = solicitud.getPersonacontacteemailold();
		}
		esmena.setContactenom(nomContacte);
		esmena.setContactemail(emailContacte);
	}

	private String obtenerNombreCompleto(Contacte contacte) {
		String nomComplet = contacte.getNombrecompleto();
		if (nomComplet != null && !nomComplet.trim().isEmpty()) {
			return nomComplet.trim();
		}

		StringBuilder nom = new StringBuilder();
		for (String part : new String[] { contacte.getNom(), contacte.getLlinatge1(), contacte.getLlinatge2() }) {
			if (part != null && !part.trim().isEmpty()) {
				if (nom.length() > 0) {
					nom.append(' ');
				}
				nom.append(part.trim());
			}
		}
		return nom.toString();
	}

	@Override
	public void acceptarModificacio(ModificacioSolicitudJPA modSoli) throws I18NException {
		Long soliID = modSoli.getSolicitudID();
		log.info("Modificant dades de la solicitud " + modSoli.getSolicitudID() + " - ModSoliID: " + soliID);

		// 1. Recuperar solicitud original
		SolicitudJPA solicitud = (SolicitudJPA) solicitudLogicaEjb.findByPrimaryKey(soliID);

		// 2. Actualizar siempre los campos de solicitud con los de modSoli
		solicitud.setProcedimentNom(modSoli.getProcedimentNom());
//		solicitud.setResponsableProcNom(modSoli.getResponsableProcNom());
//		solicitud.setResponsableProcEmail(modSoli.getResponsableProceMail());
		solicitud.setConsentiment(modSoli.getConsentiment());
		solicitud.setProcedimentTipus(modSoli.getProcedimentTipus());
		solicitud.setDataFi(modSoli.getDataFi());
		solicitud.setContacteTitularID(modSoli.getContacteTitularID());
		solicitud.setContacteSolicitantID(modSoli.getContacteSolicitantID());
		solicitud.setContacteGestAutID(modSoli.getContacteGestAutID());
		solicitud.setContacteAuditoriaID(modSoli.getContacteAuditoriaID());
		solicitud.setContacteTecnicID(modSoli.getContacteTecnicID());
		
		//Afegir el nou codi SIA a la Convocatoria, si no es null.
		log.info("Codi SIA Anterior: " + solicitud.getCodiSiaConv());
		String codiSia =modSoli.getCodiSiaNou() ; 
		if (codiSia!= null && codiSia.trim().length() > 0) {
			solicitud.setCodiSiaConv(solicitud.getCodiSiaConv() + ", " + codiSia);
		}
		log.info("Codi SIA Posterior: " + solicitud.getCodiSiaConv());
		
		
		// 3. Actualizar Doc Consentimiento. Convertir un FitxerJPA en un DocumentSolicitudJPA

		if (modSoli.getDoCconsentimentID() != null) {
			FitxerJPA docConsentiment = fitxerPublicLogicaEjb.findByPrimaryKey(modSoli.getDoCconsentimentID());
			Long tipus = Constants.DOCUMENT_SOLICITUD_CONSENTIMENT;

			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
			String nom = "Document Consentiment " + LocalDateTime.now().format(formatter);

			afegirDocumentSolicitudAmbFitxer(docConsentiment, nom, tipus, soliID);
		}

		// Reanudar desde el punto del flujo en que se solicitó la corrección.
		Long estatPosterior = obtenirEstatPosteriorAcceptacio(modSoli.getEstatID());
		solicitud.setEstatSolicitud(estatPosterior);

		Long infoMadridID = solicitud.getInfomadridid();
		if (infoMadridID != null) {
			InfoMadridJPA infoMadrid = infoMadridLogicaEjb.findByPrimaryKey(infoMadridID);
			if (infoMadrid != null) {
				infoMadrid.setEstatProcediment(estatPosterior);
				infoMadridLogicaEjb.update(infoMadrid);
			}
		}

		// Guardar cambios de la solicitud.
		solicitudLogicaEjb.update(solicitud);

		// 5. Actualizar serveis en estado de modificació
		Where wSoli = SolicitudServeiFields.SOLICITUDID.equal(soliID);
		Long[] estatsModificacio = {
		    Constants.ESTAT_SOLICITUD_SERVEI_MODIFICACIO_NORMA,
		    Constants.ESTAT_SOLICITUD_SERVEI_MODIFICACIO_SERVEI
		};
		Where wEstats = SolicitudServeiFields.ESTATSOLICITUDSERVEIID.in(estatsModificacio);

		List<SolicitudServei> serveisPerModificar = solicitudServeiLogicaEjb.select(Where.AND(wSoli, wEstats));

		for (SolicitudServei ss : serveisPerModificar) {
		    ss.setEstatSolicitudServeiID(estatPosterior == Constants.SOLI_ESTAT_PENDENT_ENVIAR_MADRID
		            ? Constants.ESTAT_SOLICITUD_SERVEI_PENDENT_AUTORITZAR
		            : Constants.ESTAT_SOLICITUD_SERVEI_REBUT);
		    solicitudServeiLogicaEjb.update(ss);
		}
		
		//Actualitzar estat de la modificació a Solicitada.
		modSoli.setEstatModificacio(Constants.ESTAT_MODIFICACIO_SOLICITUD_ACEPTADA);
		update(modSoli);

		log.info("Modificació de la solicitud [" + soliID + "] acceptada correctament.");
	}

	private Long obtenirEstatPosteriorAcceptacio(Long estatEnSollicitarCanvis) {
		if (estatEnSollicitarCanvis == null) {
			return Constants.SOLI_ESTAT_PENDENT_ENVIAR_MADRID;
		}
		if (estatEnSollicitarCanvis == Constants.SOLI_ESTAT_PENDENT_DISTRIBUCIO) {
			return Constants.SOLI_ESTAT_PENDENT_DISTRIBUCIO;
		}
		if (estatEnSollicitarCanvis == Constants.SOLI_ESTAT_PENDENT_Enviar_Director) {
			return Constants.SOLI_ESTAT_PENDENT_Enviar_Director;
		}
		if (estatEnSollicitarCanvis == Constants.SOLI_ESTAT_PENDENT_Firma_Director) {
			return Constants.SOLI_ESTAT_PENDENT_Enviar_Director;
		}
		if (estatEnSollicitarCanvis == Constants.SOLI_ESTAT_PENDENT_Enviar_Cedents) {
			return Constants.SOLI_ESTAT_PENDENT_Enviar_Cedents;
		}
		if (estatEnSollicitarCanvis == Constants.SOLI_ESTAT_PENDENT_Firma_Cedent) {
			return Constants.SOLI_ESTAT_PENDENT_Enviar_Cedents;
		}
		return Constants.SOLI_ESTAT_PENDENT_ENVIAR_MADRID;
	}
	
    private void afegirDocumentSolicitudAmbFitxer(FitxerJPA fitxer, String nom, Long tipus, Long soliID) throws I18NException  {
        
        Document doc = documentLogicaEjb.create(nom, fitxer.getFitxerID(), null, null, tipus);

        DocumentSolicitudJPA ds = new DocumentSolicitudJPA(doc.getDocumentID(), soliID);

        documentSolicitudLogicEjb.create(ds);
        log.info("Afegit document: " + nom + " a la solicitud: " + soliID );
    }

}