package org.fundaciobit.pinbaladmin.back.controller.all;

import javax.ejb.EJB;
import javax.servlet.http.HttpServletRequest;
import org.fundaciobit.genapp.common.i18n.I18NException;
import org.fundaciobit.genapp.common.web.HtmlUtils;
import org.fundaciobit.pinbaladmin.back.form.webdb.ModificacioSolicitudFilterForm;
import org.fundaciobit.pinbaladmin.back.form.webdb.ModificacioSolicitudForm;
import org.fundaciobit.pinbaladmin.commons.utils.Constants;
import org.fundaciobit.pinbaladmin.hibernate.HibernateFileUtil;
import org.fundaciobit.pinbaladmin.persistence.ModificacioSolicitudJPA;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.servlet.ModelAndView;

/**
 * 
 * @author anadal
 *
 */
@Controller
@RequestMapping(value = EsmenarSolicitudPublicController.CONTEXT_WEB)
@SessionAttributes(types = { ModificacioSolicitudForm.class, ModificacioSolicitudFilterForm.class })
public class EsmenarSolicitudPublicController extends ModificarSolicitudPublicController {
	
	public static final String CONTEXT_WEB = "/public/esmenarSolicitud";
	public static final String MOD_SOLI_ID = "modsoliID";
	public static final String SOLICITUD_ID = "solicitudID";

	@Override
	public boolean isEsmena() {
		return true;
	}

	@Override
	public boolean isActiveFormNew() {
		return false;
	}

	@RequestMapping(value = "/tramitEsmena/{solicitudID}", method = RequestMethod.GET)
	public String iniciarTramitEsmena(HttpServletRequest request, HttpServletRequest response,
			@PathVariable("solicitudID") java.lang.Long solicitudID, @RequestParam(value = MOD_SOLI_ID) Long modsoliID)
			throws I18NException {

		log.info("tramitEsmena solicitudID: " + solicitudID);
		ModificacioSolicitudJPA modSolicitud = modificacioSolicitudLogicaEjb.findByPrimaryKey(modsoliID);

		// Esto comprueba que la solicitudID que viene en la URL coincide con la
		// solicitudID de la modificacio, y que es una esmena y que está en estado de
		// creación.
		// Esto es para evitar que alguien vuelva a utilizar la URL de una enmienda para
		// enmendar otra cosa.

		if (modSolicitud == null || !solicitudID.equals(modSolicitud.getSolicitudID()) || !modSolicitud.isEsmena()
				|| !Constants.ESTAT_MODIFICACIO_SOLICITUD_CREACIO.equals(modSolicitud.getEstatModificacio())) {

			String missatgeError = "L'enllaç d'esmena no és vàlid o ja s'ha utilitzat. SolicitudID: " + solicitudID;
			log.error(missatgeError);
			HtmlUtils.saveMessageError(request, missatgeError);
			
			// Si no puede continuar, redirigir al listado de eventos.
			String url = getUrlEventsModificacio(modSolicitud);
			return "redirect:" + url;
		}

		return "redirect:" + getContextWeb() + "/" + modSolicitud.getModsoliID() + "/edit";
	}

	@Override
	public String[] getMissatgePerSolicitant(ModificacioSolicitudJPA modificacio) {

		String asumpte = "PROCÉS AUTORITZACIÓ PROCEDIMENT " + modificacio.getProcedimentCodi() + ". Esmena rebuda.";
		String missatge = "<div>Bon dia, <br> Hem rebut la seva esmena, li respondrem al més aviat possible.</div>";

		
		return new String[] { missatge, asumpte };
	}
	
	
	@Override
	public ModificacioSolicitudForm getModificacioSolicitudForm(ModificacioSolicitudJPA _jpa, boolean __isView,
			HttpServletRequest request, ModelAndView mav) throws I18NException {
		if (!__isView && (_jpa == null || !_jpa.isEsmena()
				|| !Constants.ESTAT_MODIFICACIO_SOLICITUD_CREACIO.equals(_jpa.getEstatModificacio()))) {
			throw new I18NException("genapp.comodi", "L'enllaç d'esmena no és vàlid o ja s'ha utilitzat.");
		}

		ModificacioSolicitudForm form = super.getModificacioSolicitudForm(_jpa, __isView, request, mav);
		
		
		if (!form.isNou() && !__isView) {
			String missatge = form.getModificacioSolicitud().getNotes();
			if (missatge != null && !missatge.trim().isEmpty()) {
				mav.addObject("instructions", missatge);
			}
		}
		
		
		
		return form;
	}
	
	
//	@RequestMapping(value = "/new/{token}", method = RequestMethod.GET)
//	public String obtenirDadesFitxerToken(HttpServletRequest request, HttpServletRequest response,
//			@PathVariable("token") java.lang.String token) {
//
//		log.info("obtenirDadesFitxerToken token: " + token);
//		File file = new File(FileSystemManager.getFilesPath() + "/front", token + ".front");
//
//		Properties properties = new Properties();
//		try {
//			properties.load(new FileInputStream(file));
//		} catch (IOException e) {
//			log.error("An error occurred." + e.getMessage(), e);
//			e.printStackTrace();
//		}
//
//		request.getSession().setAttribute("properties", properties);
//		request.getSession().setAttribute("token", token);
//		return "redirect:" + CONTEXT_WEB + "/seleccionarProcediment";
//	}
//
//	@RequestMapping(value = "/seleccionarProcediment", method = RequestMethod.GET)
//	public ModelAndView seleccionarProcedimentGet(HttpServletRequest request, HttpServletResponse response)
//			throws I18NException {
//		log.info("Entra a seleccionarProcediment GET");
//		ModelAndView mav = new ModelAndView("seleccionarProcediment");
//
//		Properties properties = (Properties) request.getSession().getAttribute("properties");
//		String nomComplet = properties.getProperty("Nom") + " " + properties.getProperty("Cognom1") + " "
//				+ properties.getProperty("Cognom2");
//
//		String usuariNIF = properties.getProperty("NIF");
//		String username = properties.getProperty("Username");
//
//		request.getSession().setAttribute("usuariNIF", usuariNIF);
//		request.getSession().setAttribute("usuariNom", nomComplet);
//		request.getSession().setAttribute("usuariUsername", username);
//
//		return mav;
//	}

//	@RequestMapping(value = "/seleccionarProcediment", method = RequestMethod.POST)
//	public String seleccionarProcedimentPost(HttpServletRequest request, HttpServletResponse response)
//			throws I18NException {
//		log.info("Entra a seleccionarProcediment POST");
//		ModelAndView mav = new ModelAndView("editarProcedimentAll");
//
//		Long solicitudID = Long.valueOf(request.getParameter("solicitudID"));
//
//		String nomContacte = request.getParameter("nomContacte");
//		String mailContacte = request.getParameter("mailContacte");
//
//		log.info("nom: " + nomContacte);
//		log.info("mail: " + mailContacte);
//
//		// Aqui creamos el objeto de ModifSoli con los datos de la solicitud, y luego
//		// redirigimos a edit.
//
//		ModificacioSolicitudJPA modSolicitud = new ModificacioSolicitudJPA();
//		modSolicitud.setContactenom(nomContacte);
//		modSolicitud.setContactemail(mailContacte);
//		modSolicitud.setEsmena(false); // Es una modificacio
//
//		modSolicitud.setEstatModificacio(Constants.ESTAT_MODIFICACIO_SOLICITUD_CREACIO); // o el campo correcto
//
//		modSolicitud.setSolicitantNif((String) request.getSession().getAttribute("usuariNIF"));
//		modSolicitud.setSolicitantNom((String) request.getSession().getAttribute("usuariNom"));
//		modSolicitud.setSolicitantUsername((String) request.getSession().getAttribute("usuariUsername"));
//
//		assignarSolicitudAModificacio(modSolicitud, solicitudID);
//
//		ModificacioSolicitud mod = modificacioSolicitudLogicaEjb.create(modSolicitud);
//
//		return "redirect:" + getContextWeb() + "/" + mod.getModsoliID() + "/edit";
//	}

// 	public void assignarSolicitudAModificacio(ModificacioSolicitudJPA mod, Long solicitudID) throws I18NException {
		
// 		log.info("Assignant la solicitudID " + solicitudID + " a la modificacio.");
		
// //		log.info("solicitudLogicaEjb = " + solicitudLogicaEjb);
		
// 		SolicitudJPA solicitud = solicitudLogicaEjb.findByPrimaryKey(solicitudID);
		
// 		log.info("solicitud = " + solicitud);
		
// 		mod.setSolicitudID(solicitud.getSolicitudID());
// 		mod.setProcedimentCodi(solicitud.getProcedimentCodi());
// 		mod.setProcedimentNom(solicitud.getProcedimentNom());
// 		mod.setEstatID(solicitud.getEstatSolicitud());
// 		mod.setDataInici(solicitud.getDataInici());
// 		mod.setDataFi(solicitud.getDataFi());
// 		mod.setNotes(solicitud.getPinfo()); // o el campo correcto
// 		mod.setProcedimentTipus(solicitud.getProcedimentTipus());

// 		mod.setOrganID(solicitud.getOrganid());
// //		mod.setResponsableProcNom(solicitud.getResponsableProcNom());
// //		mod.setResponsableProceMail(solicitud.getResponsableProcEmail());
// 		mod.setConsentiment(solicitud.getConsentiment());
// 		mod.setDoCconsentimentID(solicitud.getFitxerConsentimentID());
		
// //		List<Long> listDocumentsSolicitud = documentSolicitudLogicaEjb.executeQuery(DocumentSolicitudFields.DOCUMENTID,
// //				DocumentSolicitudFields.SOLICITUDID.equal(solicitudID));
// //
// //		List<Long> tipusDocuments = new ArrayList<Long>();
// //		tipusDocuments.add(Constants.DOCUMENT_SOLICITUD_CONSENTIMENT_NOOP);
// //		tipusDocuments.add(Constants.DOCUMENT_SOLICITUD_CONSENTIMENT_SI);
// //
// //		List<Document> documents = documentLogicaEjb.select(Where
// //				.AND(DocumentFields.DOCUMENTID.in(listDocumentsSolicitud), DocumentFields.TIPUS.in(tipusDocuments)));
// //
// //		log.info("Tenim " + documents + " posibles documents de consentiment.");
// //		for (Document document : documents) {
// //			mod.setDoCconsentimentID(document.getFitxerOriginalID());
// //			break;
// //		}

// 	}

	@Override
	public String getRedirectWhenCancel(HttpServletRequest request, Long modsoliID) {
		return "https://www.google.com/?hl=es";
//		return "redirect:" + ModificarSolicitudPublicController.CONTEXT_WEB + "/seleccionarProcediment";
//		return "redirect:" + ModificarSolicitudPublicController.CONTEXT_WEB + "/" + modsoliID + "/edit";
	}

//	@Override
//	public String getRedirectWhenModified(HttpServletRequest request, ModificacioSolicitudForm modificacioSolicitudForm,
//			Throwable __e) {
//
//		// Redirigir al llistat d'events de la Solicitut que es modifica.
//
//		Long soliID = modificacioSolicitudForm.getModificacioSolicitud().getSolicitudID();
////		String destinatari = "Margarita Munar Florit";
//		String destinatari = modificacioSolicitudForm.getModificacioSolicitud().getSolicitantNom();
//		String cadenaDestinatari = "CONTACTE|" + destinatari;
//
//		String id = HibernateFileUtil.encryptFileID(soliID);
//		String dest = destinatari == null ? "" : ("/" + HibernateFileUtil.encryptString(cadenaDestinatari));
//
//		String url = EventSolicitudPublicController.CONTEXT_PATH + "/veureevents/" + id + dest;
//
//		log.info("redirectToEventsPinfo: " + url);
//		return "redirect:" + url;
//	}

}
