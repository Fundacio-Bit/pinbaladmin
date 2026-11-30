package org.fundaciobit.pinbaladmin.back.controller.all;

import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.MalformedURLException;
import java.net.URISyntaxException;
import java.net.URL;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.ejb.EJB;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.fundaciobit.genapp.common.StringKeyValue;
import org.fundaciobit.genapp.common.filesystem.FileSystemManager;
import org.fundaciobit.genapp.common.i18n.I18NArgumentString;
import org.fundaciobit.genapp.common.i18n.I18NException;
import org.fundaciobit.genapp.common.i18n.I18NValidationException;
import org.fundaciobit.genapp.common.query.Field;
import org.fundaciobit.genapp.common.query.Where;
import org.fundaciobit.genapp.common.web.HtmlUtils;
import org.fundaciobit.genapp.common.web.controller.FilesFormManager;
import org.fundaciobit.genapp.common.web.form.AdditionalButton;
import org.fundaciobit.genapp.common.web.form.AdditionalButtonStyle;
import org.fundaciobit.genapp.common.web.i18n.I18NUtils;
import org.fundaciobit.pinbaladmin.back.controller.FileDownloadController;
import org.fundaciobit.pinbaladmin.back.controller.PinbalAdminFilesFormManager;
import org.fundaciobit.pinbaladmin.back.controller.webdb.ModificacioSolicitudController;
import org.fundaciobit.pinbaladmin.back.form.webdb.ModificacioSolicitudFilterForm;
import org.fundaciobit.pinbaladmin.back.form.webdb.ModificacioSolicitudForm;
import org.fundaciobit.pinbaladmin.commons.utils.Constants;
import org.fundaciobit.pinbaladmin.commons.utils.TipusProcediments;
import org.fundaciobit.pinbaladmin.commons.utils.TipusProcediments.TipusProcediment;
import org.fundaciobit.pinbaladmin.hibernate.HibernateFileUtil;
import org.fundaciobit.pinbaladmin.logic.ContacteLogicaService;
import org.fundaciobit.pinbaladmin.logic.DocumentLogicaService;
import org.fundaciobit.pinbaladmin.logic.DocumentSolicitudLogicaService;
import org.fundaciobit.pinbaladmin.logic.EventLogicaService;
import org.fundaciobit.pinbaladmin.logic.FitxerPublicLogicaService;
import org.fundaciobit.pinbaladmin.logic.InfoMadridLogicaService;
import org.fundaciobit.pinbaladmin.logic.ModificacioSolicitudLogicaService;
import org.fundaciobit.pinbaladmin.logic.OrganLogicaService;
import org.fundaciobit.pinbaladmin.logic.ServeiLogicaService;
import org.fundaciobit.pinbaladmin.logic.SolicitudLogicaService;
import org.fundaciobit.pinbaladmin.logic.SolicitudServeiLogicaService;
import org.fundaciobit.pinbaladmin.model.entity.Contacte;
import org.fundaciobit.pinbaladmin.model.entity.Fitxer;
import org.fundaciobit.pinbaladmin.model.entity.InfoMadrid;
import org.fundaciobit.pinbaladmin.model.entity.ModificacioSolicitud;
import org.fundaciobit.pinbaladmin.model.entity.Organ;
import org.fundaciobit.pinbaladmin.model.entity.Servei;
import org.fundaciobit.pinbaladmin.model.entity.Solicitud;
import org.fundaciobit.pinbaladmin.model.entity.SolicitudServei;
import org.fundaciobit.pinbaladmin.model.fields.ModificacioSolicitudFields;
import org.fundaciobit.pinbaladmin.model.fields.ContacteFields;
import org.fundaciobit.pinbaladmin.model.fields.SolicitudFields;
import org.fundaciobit.pinbaladmin.model.fields.SolicitudServeiFields;
import org.fundaciobit.pinbaladmin.persistence.EventJPA;
import org.fundaciobit.pinbaladmin.persistence.FitxerJPA;
import org.fundaciobit.pinbaladmin.persistence.ModificacioSolicitudJPA;
import org.fundaciobit.pinbaladmin.persistence.SolicitudJPA;
import org.fundaciobit.pinbaladmin.persistence.SolicitudServeiJPA;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

import com.google.gson.Gson;

/**
 * 
 * @author anadal
 *
 */
@Controller
@RequestMapping(value = ModificarSolicitudPublicController.CONTEXT_WEB)
@SessionAttributes(types = { ModificacioSolicitudForm.class, ModificacioSolicitudFilterForm.class })
public class ModificarSolicitudPublicController extends ModificacioSolicitudController {

	public static final String CONTEXT_WEB = "/public/modificarsolicitud";
	public static final String MOD_SOLI_ID = "modsoliID";
	public static final String SOLICITUD_ID = "solicitudID";

	public static final SimpleDateFormat SDF = new SimpleDateFormat("dd/MM/yyyy");

	@EJB(mappedName = ModificacioSolicitudLogicaService.JNDI_NAME)
	protected ModificacioSolicitudLogicaService modificacioSolicitudLogicaEjb;

	@EJB(mappedName = SolicitudLogicaService.JNDI_NAME)
	protected SolicitudLogicaService solicitudLogicaEjb;

	@EJB(mappedName = SolicitudServeiLogicaService.JNDI_NAME)
	protected SolicitudServeiLogicaService solicitudServeiLogicaEjb;

	@EJB(mappedName = ServeiLogicaService.JNDI_NAME)
	protected ServeiLogicaService serveiLogicaEjb;

	@EJB(mappedName = DocumentSolicitudLogicaService.JNDI_NAME)
	protected DocumentSolicitudLogicaService documentSolicitudLogicaEjb;

	@EJB(mappedName = DocumentLogicaService.JNDI_NAME)
	protected DocumentLogicaService documentLogicaEjb;

	@EJB(mappedName = FitxerPublicLogicaService.JNDI_NAME)
	protected FitxerPublicLogicaService fitxerLogicEjb;

	@EJB(mappedName = OrganLogicaService.JNDI_NAME)
	protected OrganLogicaService organLogicEjb;

	@EJB(mappedName = EventLogicaService.JNDI_NAME)
	protected EventLogicaService eventLogicaEjb;

	@EJB(mappedName = FitxerPublicLogicaService.JNDI_NAME)
	protected FitxerPublicLogicaService fitxerPublicLogicaEjb;

	@EJB(mappedName = InfoMadridLogicaService.JNDI_NAME)
	protected InfoMadridLogicaService infoMadridLogicaEjb;

	@EJB(mappedName = ContacteLogicaService.JNDI_NAME)
	protected ContacteLogicaService contacteLogicaEjb;

	@Override
	protected FilesFormManager<Fitxer> getFilesFormManager() {
		return new PinbalAdminFilesFormManager(fitxerPublicLogicaEjb);
	}

	@RequestMapping(value = "/new/{token}", method = RequestMethod.GET)
	public String obtenirDadesFitxerToken(HttpServletRequest request, HttpServletRequest response,
			@PathVariable("token") java.lang.String token) {

		log.info("obtenirDadesFitxerToken token: " + token);
		File file = new File(FileSystemManager.getFilesPath() + "/front", token + ".front");

		Properties properties = new Properties();
		try {
			properties.load(new FileInputStream(file));
		} catch (IOException e) {
			log.error("An error occurred." + e.getMessage(), e);
			e.printStackTrace();
		}

		request.getSession().setAttribute("properties", properties);
		request.getSession().setAttribute("token", token);
		return "redirect:" + CONTEXT_WEB + "/seleccionarProcediment";
	}

	@RequestMapping(value = "/seleccionarProcediment", method = RequestMethod.GET)
	public ModelAndView seleccionarProcedimentGet(HttpServletRequest request, HttpServletResponse response)
			throws I18NException {
		log.info("Entra a seleccionarProcediment GET");
		ModelAndView mav = new ModelAndView("seleccionarProcediment");

		Properties properties = (Properties) request.getSession().getAttribute("properties");
		String nomComplet = properties.getProperty("Nom") + " " + properties.getProperty("Cognom1") + " "
				+ properties.getProperty("Cognom2");

		String usuariNIF = properties.getProperty("NIF");
		String username = properties.getProperty("Username");

		request.getSession().setAttribute("usuariNIF", usuariNIF);
		request.getSession().setAttribute("usuariNom", nomComplet);
		request.getSession().setAttribute("usuariUsername", username);

		return mav;
	}

	@Override
	public String getTileForm() {
		return "modificacioSolicitudFormPublic";
	}

	public boolean isEsmena() {
		return false;
	}
	
	
	@Override
	public ModificacioSolicitudForm getModificacioSolicitudForm(ModificacioSolicitudJPA _jpa, boolean __isView,
			HttpServletRequest request, ModelAndView mav) throws I18NException {

		ModificacioSolicitudForm form = super.getModificacioSolicitudForm(_jpa, __isView, request, mav);

		log.info("Esteim a ModificacioSolicitudForm");

		if (!form.isNou() && !__isView) {
			form.addHiddenField(ModificacioSolicitudFields.SOLICITUDID);
			form.addHiddenField(ModificacioSolicitudFields.NOTES);
			form.addHiddenField(ModificacioSolicitudFields.SOLICITANTNOM);
			form.addHiddenField(ModificacioSolicitudFields.SOLICITANTNIF);
			form.addHiddenField(ModificacioSolicitudFields.SOLICITANTUSERNAME);
			form.addHiddenField(ModificacioSolicitudFields.SOLICITANTMAIL);
			form.addHiddenField(ModificacioSolicitudFields.ESTATMODIFICACIO);
			form.addHiddenField(ModificacioSolicitudFields.ESTATID);
//			form.addHiddenField(ModificacioSolicitudFields.DATAINICI);

			// Ocultar campos de contacto - se muestran desde la solicitud original
			form.addHiddenField(ModificacioSolicitudFields.CONTACTENOM);
			form.addHiddenField(ModificacioSolicitudFields.CONTACTEMAIL);
			form.addHiddenField(ModificacioSolicitudFields.RESPONSABLEPROCNOM);
			form.addHiddenField(ModificacioSolicitudFields.RESPONSABLEPROCEMAIL);

			form.addHiddenField(ModificacioSolicitudFields.ESMENA);
			
			
//			Section secProcediment = new Section("secProcediment", "procediment", ModificacioSolicitudFields.PROCEDIMENTCODI, ModificacioSolicitudFields.PROCEDIMENTNOM, ModificacioSolicitudFields.CODISIANOU, ModificacioSolicitudFields.DATAINICI, ModificacioSolicitudFields.DATAFI, ModificacioSolicitudFields.ORGANID );
//			Section secResponsable = new Section("secResponsable", "responsable", ModificacioSolicitudFields.RESPONSABLEPROCNOM, ModificacioSolicitudFields.RESPONSABLEPROCEMAIL);
//			Section secConstentiment = new Section("secConstentiment", "constentiment", ModificacioSolicitudFields.CONSENTIMENT, ModificacioSolicitudFields.DOCCONSENTIMENTID);
//			
//			form.addSection(secProcediment);
//			form.addSection(secResponsable);
//			form.addSection(secConstentiment);
			
			ModificacioSolicitud mod = form.getModificacioSolicitud(); 
			
			mav.addObject("isEsmena", isEsmena());
			
			form.setTitleCode("=" + mod.getProcedimentCodi() + " - " + mod.getProcedimentNom());
			form.setAttachedAdditionalJspCode(true);

			form.setDeleteButtonVisible(false);

			Long solicitudID = mod.getSolicitudID();
			
			// Cargar datos de contactos de la solicitud original para mostrarlos
			// cargarContactesSolicitud(solicitudID, mav);

			List<ServeiInfo> serveis = getServeisSolicitud(solicitudID);
			mav.addObject("serveis", serveis);

			Long modsoliID = mod.getModsoliID();
			log.info("modSoli: " + modsoliID);
			request.getSession().setAttribute(MOD_SOLI_ID, modsoliID);
			request.getSession().setAttribute(SOLICITUD_ID, solicitudID);

			form.setSaveButtonVisible(false);
			form.addAdditionalButton(new AdditionalButton("", "tramit.modificacions.finalitzar",
					"javascript:submitForm();", AdditionalButtonStyle.PRIMARY));

			form.setCancelButtonVisible(false);
			form.addAdditionalButton(new AdditionalButton("", "genapp.cancel",
					"javascript:cancelarForm();", AdditionalButtonStyle.SECONDARY));

		}

		return form;
	}

	private List<StringKeyValue> getReferenceListForPublicContactes(Where where) throws I18NException {
		return contacteLogicaEjb.getLlistaContactesWhere(where, false, true);
	}

	@Override
	public List<StringKeyValue> getReferenceListForContacteTitularID(HttpServletRequest request, ModelAndView mav,
			ModificacioSolicitudForm form, Where where) throws I18NException {
		return getContacteSeleccionat(form, CONTACTETITULARID,
				form.getModificacioSolicitud().getContacteTitularID(), where);
	}

	@Override
	public List<StringKeyValue> getReferenceListForContacteSolicitantID(HttpServletRequest request, ModelAndView mav,
			ModificacioSolicitudForm form, Where where) throws I18NException {
		return getContacteSeleccionat(form, CONTACTESOLICITANTID,
				form.getModificacioSolicitud().getContacteSolicitantID(), where);
	}

	@Override
	public List<StringKeyValue> getReferenceListForContacteGestAutID(HttpServletRequest request, ModelAndView mav,
			ModificacioSolicitudForm form, Where where) throws I18NException {
		return getContacteSeleccionat(form, CONTACTEGESTAUTID,
				form.getModificacioSolicitud().getContacteGestAutID(), where);
	}

	@Override
	public List<StringKeyValue> getReferenceListForContacteAuditoriaID(HttpServletRequest request, ModelAndView mav,
			ModificacioSolicitudForm form, Where where) throws I18NException {
		return getContacteSeleccionat(form, CONTACTEAUDITORIAID,
				form.getModificacioSolicitud().getContacteAuditoriaID(), where);
	}

	@Override
	public List<StringKeyValue> getReferenceListForContacteTecnicID(HttpServletRequest request, ModelAndView mav,
			ModificacioSolicitudForm form, Where where) throws I18NException {
		return getContacteSeleccionat(form, CONTACTETECNICID,
				form.getModificacioSolicitud().getContacteTecnicID(), where);
	}

	private List<StringKeyValue> getContacteSeleccionat(ModificacioSolicitudForm form, Field<?> field,
			Long contacteID, Where where) throws I18NException {
		if (form.isHiddenField(field) || contacteID == null) {
			return java.util.Collections.emptyList();
		}
		return getReferenceListForPublicContactes(
				Where.AND(where, ContacteFields.CONTACTEID.equal(contacteID)));
	}

	@Override
	public List<StringKeyValue> getReferenceListForContacteTitularID(HttpServletRequest request, ModelAndView mav,
			Where where) throws I18NException {
		return getReferenceListForPublicContactes(where);
	}

	@Override
	public List<StringKeyValue> getReferenceListForContacteSolicitantID(HttpServletRequest request, ModelAndView mav,
			Where where) throws I18NException {
		return getReferenceListForPublicContactes(where);
	}

	@Override
	public List<StringKeyValue> getReferenceListForContacteGestAutID(HttpServletRequest request, ModelAndView mav,
			Where where) throws I18NException {
		return getReferenceListForPublicContactes(where);
	}

	@Override
	public List<StringKeyValue> getReferenceListForContacteAuditoriaID(HttpServletRequest request, ModelAndView mav,
			Where where) throws I18NException {
		return getReferenceListForPublicContactes(where);
	}

	@Override
	public List<StringKeyValue> getReferenceListForContacteTecnicID(HttpServletRequest request, ModelAndView mav,
			Where where) throws I18NException {
		return getReferenceListForPublicContactes(where);
	}
	
	/**
	 * Carga los datos de contacto de la solicitud original para mostrarlos como información read-only
	 */
	private void cargarContactesSolicitud(Long solicitudID, ModelAndView mav) {
		try {
			SolicitudJPA solicitud = (SolicitudJPA) solicitudLogicaEjb.findByPrimaryKey(solicitudID);
			if (solicitud != null) {
				// Cargar contacto solicitante
				if (solicitud.getContacteSolicitantID() != null) {
					Contacte contacteSolicitant = contacteLogicaEjb.findByPrimaryKey(solicitud.getContacteSolicitantID());
					if (contacteSolicitant != null) {
						String nomSolicitant = obtenerNombreCompleto(contacteSolicitant);
						mav.addObject("solicitudContacteSolicitantNom", nomSolicitant);
						mav.addObject("solicitudContacteSolicitantMail", contacteSolicitant.getMail());
					}
				} else if (solicitud.getPersonacontacteold() != null) {
					// Fallback a campos antiguos
					mav.addObject("solicitudContacteSolicitantNom", solicitud.getPersonacontacteold());
					mav.addObject("solicitudContacteSolicitantMail", solicitud.getPersonacontacteemailold());
				}
				
				// Cargar contacto responsable
				if (solicitud.getContacteResponsableID() != null) {
					Contacte contacteResponsable = contacteLogicaEjb.findByPrimaryKey(solicitud.getContacteResponsableID());
					if (contacteResponsable != null) {
						String nomResponsable = obtenerNombreCompleto(contacteResponsable);
						mav.addObject("solicitudContacteResponsableNom", nomResponsable);
						mav.addObject("solicitudContacteResponsableMail", contacteResponsable.getMail());
					}
				} else if (solicitud.getResponsableprocnomold() != null) {
					// Fallback a campos antiguos
					mav.addObject("solicitudContacteResponsableNom", solicitud.getResponsableprocnomold());
					mav.addObject("solicitudContacteResponsableMail", solicitud.getResponsableprocemailold());
				}
				
				// Cargar titular firma
				if (solicitud.getContacteTitularID() != null) {
					Contacte contacteTitular = contacteLogicaEjb.findByPrimaryKey(solicitud.getContacteTitularID());
					if (contacteTitular != null) {
						String nomTitular = obtenerNombreCompleto(contacteTitular);
						mav.addObject("solicitudContacteTitularNom", nomTitular);
						mav.addObject("solicitudContacteTitularMail", contacteTitular.getMail());
						mav.addObject("solicitudContacteTitularNif", contacteTitular.getNif());
					}
				} else if (solicitud.getTitularfirmanomold() != null) {
					// Fallback a campos antiguos
					mav.addObject("solicitudContacteTitularNom", solicitud.getTitularfirmanomold());
					mav.addObject("solicitudContacteTitularMail", solicitud.getTitularfirmaemailold());
					mav.addObject("solicitudContacteTitularNif", solicitud.getTitularFirmaNifOld());
				}
			}
		} catch (Exception e) {
			log.error("Error cargando contactos de la solicitud " + solicitudID, e);
		}
	}
	
	/**
	 * Obtiene el nombre completo de un contacto
	 */
	protected String obtenerNombreCompleto(Contacte contacte) {
		String nom = contacte.getNombrecompleto();
		if (nom == null || nom.trim().isEmpty()) {
			StringBuilder sb = new StringBuilder();
			if (contacte.getNom() != null) sb.append(contacte.getNom());
			if (contacte.getLlinatge1() != null) {
				if (sb.length() > 0) sb.append(" ");
				sb.append(contacte.getLlinatge1());
			}
			if (contacte.getLlinatge2() != null) {
				if (sb.length() > 0) sb.append(" ");
				sb.append(contacte.getLlinatge2());
			}
			nom = sb.toString();
		}
		return nom;
	}
	
	@Override
		public void postValidate(HttpServletRequest request, ModificacioSolicitudForm modificacioSolicitudForm,
				BindingResult result) throws I18NException {

			super.postValidate(request, modificacioSolicitudForm, result);

			if (modificacioSolicitudForm.getModificacioSolicitud().getConsentiment() == null) {

				result.rejectValue(get(CONSENTIMENT), "genapp.validation.malformed",
						new String[] { I18NUtils.tradueix(CONSENTIMENT.fullName) }, null);
			}

		}

	private List<ServeiInfo> getServeisSolicitud(Long solicitudID) throws I18NException {

		log.info("Test serveis Solicitud " + solicitudID);

		List<ServeiInfo> serveis = new ArrayList<ModificarSolicitudPublicController.ServeiInfo>();
		Where wSoliID = SolicitudServeiFields.SOLICITUDID.equal(solicitudID);

		Long[] estatsNoAfegir = { Constants.ESTAT_SOLICITUD_SERVEI_MODIFICACIO_NORMA,
				Constants.ESTAT_SOLICITUD_SERVEI_MODIFICACIO_SERVEI };

		Where wEstatNoPerAfegir = SolicitudServeiFields.ESTATSOLICITUDSERVEIID.notIn(estatsNoAfegir);

		List<SolicitudServei> solicitudServeiList = solicitudServeiLogicaEjb
				.select(Where.AND(wSoliID, wEstatNoPerAfegir));

		for (SolicitudServei ss : solicitudServeiList) {
			Servei servei = serveiLogicaEjb.findByPrimaryKey(ss.getServeiID());

			if (servei != null) {

				String estat = I18NUtils.tradueix("estat.solicitudservei." + ss.getEstatSolicitudServeiID());

				List<String> normes = new ArrayList<String>();

				if (ss.getFitxernorma() != null) {
					normes.add(normaToHref(ss.getFitxernorma(), ss.getNormaLegal()));
				} else if (ss.getEnllazNormaLegal() != null && isValidURL(ss.getEnllazNormaLegal())) {
					normes.add("<a href=\"" + ss.getEnllazNormaLegal() + "\">" + ss.getNormaLegal() + "</a>");

				}
				if (ss.getFitxernorma2() != null) {
					normes.add(normaToHref(ss.getFitxernorma2(), ss.getNorma2()));
				}
				if (ss.getFitxernorma3() != null) {
					normes.add(normaToHref(ss.getFitxernorma3(), ss.getNorma3()));
				}

				ServeiInfo sInfo = new ServeiInfo(ss.getId(), servei.getCodi(), servei.getNom(), estat,
						String.join("<br>", normes));

				serveis.add(sInfo);
			}
		}
		return serveis;
	}

	@RequestMapping(value = "/seleccionarProcediment", method = RequestMethod.POST)
	public String seleccionarProcedimentPost(HttpServletRequest request, HttpServletResponse response)
			throws I18NException {
		log.info("Entra a seleccionarProcediment POST");
		//ModelAndView mav = new ModelAndView("editarProcedimentAll");

		Long solicitudID = Long.valueOf(request.getParameter("solicitudID"));
		
		String nomContacte = request.getParameter("nomContacte");
		String mailContacte = request.getParameter("mailContacte");
		
		log.info("nom: " + nomContacte);
		log.info("mail: " + mailContacte);
		
		// Aqui creamos el objeto de ModifSoli con los datos de la solicitud, y luego
		// redirigimos a edit.

		ModificacioSolicitudJPA modSolicitud = new ModificacioSolicitudJPA();
		modSolicitud.setContactenom(nomContacte);
		modSolicitud.setContactemail(mailContacte);
		modSolicitud.setEsmena(isEsmena()); //Es una modificacio

		modSolicitud.setEstatModificacio(Constants.ESTAT_MODIFICACIO_SOLICITUD_CREACIO); // o el campo correcto
		
		modSolicitud.setSolicitantNif((String) request.getSession().getAttribute("usuariNIF"));
		modSolicitud.setSolicitantNom((String)request.getSession().getAttribute("usuariNom"));
		modSolicitud.setSolicitantUsername((String)request.getSession().getAttribute("usuariUsername"));
		
		assignarSolicitudAModificacio(modSolicitud, solicitudID);
		

		ModificacioSolicitud mod = modificacioSolicitudLogicaEjb.create(modSolicitud);

		return "redirect:" + getContextWeb() + "/" + mod.getModsoliID() + "/edit";
	}
	
	public void assignarSolicitudAModificacio(ModificacioSolicitudJPA mod, Long solicitudID) throws I18NException {
		Solicitud solicitud = solicitudLogicaEjb.findByPrimaryKey(solicitudID);
		mod.setSolicitudID(solicitud.getSolicitudID());
		mod.setProcedimentCodi(solicitud.getProcedimentCodi());
		mod.setProcedimentNom(solicitud.getProcedimentNom());
		mod.setEstatID(solicitud.getEstatSolicitud());
		mod.setDataInici(solicitud.getDataInici());
		mod.setDataFi(solicitud.getDataFi());
		if (!isEsmena()) {
			mod.setNotes(solicitud.getPinfo());
		}
		mod.setProcedimentTipus(solicitud.getProcedimentTipus());

		mod.setOrganID(solicitud.getOrganid());
//		mod.setResponsableProcNom(solicitud.getResponsableProcNom());
//		mod.setResponsableProceMail(solicitud.getResponsableProcEmail());
		mod.setConsentiment(solicitud.getConsentiment());
		mod.setDoCconsentimentID(solicitud.getFitxerConsentimentID());
		mod.setContacteTitularID(solicitud.getContacteTitularID());
		mod.setContacteSolicitantID(solicitud.getContacteSolicitantID());
		mod.setContacteGestAutID(solicitud.getContacteGestAutID());
		mod.setContacteAuditoriaID(solicitud.getContacteAuditoriaID());
		mod.setContacteTecnicID(solicitud.getContacteTecnicID());
		
//		List<Long> listDocumentsSolicitud = documentSolicitudLogicaEjb.executeQuery(DocumentSolicitudFields.DOCUMENTID,
//				DocumentSolicitudFields.SOLICITUDID.equal(solicitudID));
//
//		List<Long> tipusDocuments = new ArrayList<Long>();
//		tipusDocuments.add(Constants.DOCUMENT_SOLICITUD_CONSENTIMENT_NOOP);
//		tipusDocuments.add(Constants.DOCUMENT_SOLICITUD_CONSENTIMENT_SI);
//
//		List<Document> documents = documentLogicaEjb.select(Where
//				.AND(DocumentFields.DOCUMENTID.in(listDocumentsSolicitud), DocumentFields.TIPUS.in(tipusDocuments)));
//
//		log.info("Tenim " + documents + " posibles documents de consentiment.");
//		for (Document document : documents) {
//			mod.setDoCconsentimentID(document.getFitxerOriginalID());
//			break;
//		}

	}
	

	private String normaToHref(Fitxer f, String norma) {
		String url = "/pinbaladmin" + FileDownloadController.fileUrl(f);
		log.info(url);

		return "<a href=\"" + url + "\">" + norma + "</a>";

	}

	boolean isValidURL(String url) {
		try {
			new URL(url).toURI();
			return true;
		} catch (MalformedURLException e) {
			return false;
		} catch (URISyntaxException e) {
			return false;
		}
	}

//	public class SolicitudInfo {
//		private Long solicitudID;
//		private String nom;
//		private String codi;
//		private String estat;
//		private String organGestor;
//		private String responsable;
//		private String responsableMail;
//		private String dataInici;
//		private String dataFi;
//		private String consentiment;
//		private String notes;
//
//		public SolicitudInfo(Long solicitudID, String nom, String codi, String estat, String organGestor,
//				String responsable, String responsableMail, String dataInici, String dataFi, String consentiment,
//				String notes) {
//			super();
//			this.solicitudID = solicitudID;
//			this.nom = nom;
//			this.codi = codi;
//			this.estat = estat;
//			this.organGestor = organGestor;
//			this.responsable = responsable;
//			this.responsableMail = responsableMail;
//			this.dataInici = dataInici;
//			this.dataFi = dataFi;
//			this.consentiment = consentiment;
//			this.notes = notes;
//		}
//
//		public Long getSolicitudID() {
//			return solicitudID;
//		}
//
//		public String getNom() {
//			return nom;
//		}
//
//		public String getCodi() {
//			return codi;
//		}
//
//		public String getEstat() {
//			return estat;
//		}
//
//		public String getOrganGestor() {
//			return organGestor;
//		}
//
//		public String getResponsable() {
//			return responsable;
//		}
//
//		public String getResponsableMail() {
//			return responsableMail;
//		}
//
//		public String getDataInici() {
//			return dataInici;
//		}
//
//		public String getDataFi() {
//			return dataFi;
//		}
//
//		public String getConsentiment() {
//			return consentiment;
//		}
//
//		public String getNotes() {
//			return notes;
//		}
//
//	}

	public class ServeiInfo {
		private Long id;
		private String codi;
		private String nom;
		private String estat;
		private String normes;

		public Long getId() {
			return id;
		}

		public String getCodi() {
			return codi;
		}

		public String getNom() {
			return nom;
		}

		public String getEstat() {
			return estat;
		}

		public String getNormes() {
			return normes;
		}

		public ServeiInfo(Long id, String codi, String nom, String estat, String normes) {
			super();
			this.id = id;
			this.codi = codi;
			this.nom = nom;
			this.estat = estat;
			this.normes = normes;
		}

	}

	public class DocumentConsentimentInfo {
		private String tipus;
		private String nom;
		private String nomFitxer;
		private String urlDownload;

		public DocumentConsentimentInfo(String tipus, String nom, String nomFitxer, String urlDownload) {
			super();
			this.tipus = tipus;
			this.nom = nom;
			this.nomFitxer = nomFitxer;
			this.urlDownload = urlDownload;
		}

		public String getTipus() {
			return tipus;
		}

		public String getNom() {
			return nom;
		}

		public String getNomFitxer() {
			return nomFitxer;
		}

		public String getUrlDownload() {
			return urlDownload;
		}

	}

	public class Item {
		private String id;
		private String key;
		private String value;
		private Long estat;

		public Item(String id, String key, String value, Long estat) {
			this.setId(id);
			this.setKey(key);
			this.setValue(value);
			this.setEstat(estat);
		}

		public String getId() {
			return id;
		}

		public void setId(String id) {
			this.id = id;
		}

		public String getKey() {
			return key;
		}

		public void setKey(String key) {
			this.key = key;
		}

		public String getValue() {
			return value;
		}

		public void setValue(String value) {
			this.value = value;
		}

		public Long getEstat() {
			return estat;
		}

		public void setEstat(Long estat) {
			this.estat = estat;
		}
	}

	@RequestMapping(value = { "/jsonProcediments" }, method = RequestMethod.GET)
	public void obtenirJsonProcediments(HttpServletRequest request, HttpServletResponse response) throws Exception {

		String param = (String) request.getParameter("query");
		log.info("param: ]" + param + "[");

		Where wProcediment = Where.OR(SolicitudFields.PROCEDIMENTCODI.like("%" + param + "%"),
				SolicitudFields.PROCEDIMENTNOM.like("%" + param + "%"));
		
		Where wNoFusionat= SolicitudFields.ESTATSOLICITUD.notEqual(Constants.SOLI_ESTAT_FUSIONADA);

		Where wLocal = SolicitudFields.ORGANID.isNotNull();
		
//		Long[] estats = {Constants.SOLI_ESTAT_AUTORITZAT, Constants.SOLI_ESTAT_TANCAT};
//		Where wEstats = SolicitudFields.ESTATSOLICITUD.in(estats);
		
		List<Solicitud> solicituds = solicitudLogicaEjb.select(Where.AND(wProcediment, wNoFusionat, wLocal));//, wEstats));

		List<Item> items = new java.util.ArrayList<Item>();

		// log.info("solicituds: " + solicituds.size());

		for (Solicitud soli : solicituds) {
			String id = String.valueOf(soli.getSolicitudID());
			String key = soli.getProcedimentCodi();
			String value = soli.getProcedimentNom();
			Long estat = soli.getEstatSolicitud();

			Item item = new Item(id, key, value, estat);
			items.add(item);
		}

		Gson g = new Gson();
		String procedimentsJsonString = g.toJson(items);

		// log.info(procedimentsJsonString );

		PrintWriter out = response.getWriter();
		response.setContentType("application/json");
		response.setCharacterEncoding("UTF-8");
		out.print(procedimentsJsonString);
		out.flush();
	}

//	@RequestMapping(value = "/modificarSolicitud/{solicitudID}", method = RequestMethod.GET)
//	public ModelAndView modificarSolicitud(HttpServletRequest request, HttpServletResponse response,
//	        @PathVariable("solicitudID") String solicitudID) throws I18NException {
//
//	    log.info("Entra a modificarSolicitud GET");
//	    ModelAndView mav = new ModelAndView("modificarSolicitudEdit");
//
//	    mav.addObject("solicitudID", solicitudID);
//	    return mav;
//	}
//
//	@RequestMapping(value = "/modificarServeis/{solicitudID}", method = RequestMethod.GET)
//	public ModelAndView modificarServeis(HttpServletRequest request, HttpServletResponse response,
//	        @PathVariable("solicitudID") String solicitudID) throws I18NException {
//
//	    log.info("Entra a modificarServeis GET");
//	    String serveis = request.getParameter("serveis");
//
//	    ModelAndView mav = new ModelAndView("modificarServeisEdit");
//	    mav.addObject("solicitudID", solicitudID);
//	    mav.addObject("serveis", serveis);
//
//	    return mav;
//	}
//
//	@RequestMapping(value = "/modificarConsentiment/{solicitudID}", method = RequestMethod.GET)
//	public ModelAndView modificarConsentiment(HttpServletRequest request, HttpServletResponse response,
//	        @PathVariable("solicitudID") String solicitudID) throws I18NException {
//
//	    log.info("Entra a modificarConsentiment GET");
//	    String docInfos = request.getParameter("docInfos");
//
//	    ModelAndView mav = new ModelAndView("modificarConsentimentEdit");
//	    mav.addObject("solicitudID", solicitudID);
//	    mav.addObject("docInfos", docInfos);
//
//	    return mav;
//	}

	public ModificacioSolicitudJPA findByPrimaryKey(HttpServletRequest request, java.lang.Long modsoliID)
			throws I18NException {
		return (ModificacioSolicitudJPA) modificacioSolicitudLogicaEjb.findByPrimaryKey(modsoliID);
	}

	public ModificacioSolicitudJPA update(HttpServletRequest request, ModificacioSolicitudJPA modificacio)
			throws I18NException, I18NValidationException {

		if (isEsmena()) {
			Long modsoliID = modificacio.getModsoliID();
			Long solicitudID = modificacio.getSolicitudID();
			if (modsoliID == null || solicitudID == null) {
				throw new I18NException("genapp.comodi", "L'enllaç d'esmena no és vàlid o ja s'ha utilitzat.");
			}
			ModificacioSolicitudJPA esmenaGuardada = modificacioSolicitudLogicaEjb.findByPrimaryKey(modsoliID);
			if (esmenaGuardada == null || !esmenaGuardada.isEsmena()
					|| !solicitudID.equals(esmenaGuardada.getSolicitudID())
					|| !Constants.ESTAT_MODIFICACIO_SOLICITUD_CREACIO
							.equals(esmenaGuardada.getEstatModificacio())) {
				throw new I18NException("genapp.comodi", "L'enllaç d'esmena no és vàlid o ja s'ha utilitzat.");
			}
			modificacio.setSolicitudID(esmenaGuardada.getSolicitudID());
			modificacio.setEstatID(esmenaGuardada.getEstatID());
		}

		Long soliID = modificacio.getSolicitudID();
		SolicitudJPA solicitudOriginal = solicitudLogicaEjb.findByPrimaryKey(soliID);

		// Preparar missatge per amb informacio dels canvis fets.
		String msg = prepararMissatge(modificacio, solicitudOriginal);
		crearEventModificacio(modificacio, msg);
		
		// Missatge al solicitant indicant que hem rebut l'esmena.
		try {
			enviarMissatgeAlContacte(modificacio);
			log.info("Missatge enviat al solicitant " + modificacio.getSolicitantMail());
		} catch (Exception e) {
			log.error("Error enviant missatge al solicitant " + modificacio.getSolicitantMail(), e);
		}

		// Actualitzar estat solicitud a PENDENT_REVISIO_MODIFICACIO
		solicitudOriginal.setEstatSolicitud(Constants.SOLI_ESTAT_CANVI_PENDENT_REVISAR);
		
		Long infoMadridID = solicitudOriginal.getInfomadridid();
		if (infoMadridID != null) {
			InfoMadrid im = infoMadridLogicaEjb.findByPrimaryKey(infoMadridID);
			if (im != null) {
				im.setEstatProcediment(Constants.SOLI_ESTAT_CANVI_PENDENT_REVISAR);
				infoMadridLogicaEjb.update(im);
			}
		}
		
		solicitudLogicaEjb.update(solicitudOriginal);
		
		modificacio.setEstatModificacio(Constants.ESTAT_MODIFICACIO_SOLICITUD_ENVIADA);
		ModificacioSolicitudJPA modificacioSolicitud = (ModificacioSolicitudJPA) modificacioSolicitudLogicaEjb
				.update(modificacio);
		
		return modificacioSolicitud;
	}

	private String prepararMissatge(ModificacioSolicitudJPA modificacio, SolicitudJPA original)
			throws I18NException {

		Long soliID = modificacio.getSolicitudID();
		// Afegir evet amb els canvis.
//		
//		Solicitud de modificació del procediment 2411062666.
//		
//		L'usuari Juan Pablo Trias Segura amb NIF 45186147W (ptrias) ha tramitat la modificació de la solicitud 2411062666:
//		
//		Canvis realitzats:
//			
//		Nom Procediment:
//			Reconocimiento del grado de discapacidad y de dependencia -> Reconocimiento del grado de discapacidad y de dependencia 2025
//		Responsable procediment:
//			Margarita Munar -> Margalita Munar
//		Document de Consentiment:
//			 FitxerProves5.pdf -> FitxerProves10.pdf 
//			
//		Serveis amb normes modificades (3):
//			DGSFP0003
//			DGSFP0001
//			
//		Serveis afegits (1):
//			SVDCTITWS02

		String nomUsuari = modificacio.getSolicitantNom();
		String nifUsuari = modificacio.getSolicitantNif();
		String loginUsuari = modificacio.getSolicitantUsername();

		StringBuilder msg = new StringBuilder();

		String codiProcediment = original.getProcedimentCodi();

		msg.append("<div style='font-family: sans-serif;'>");

		String tipusCanvi = isEsmena() ? "d'esmena" : "de modificació";
		String articleCanvi = isEsmena() ? "l'esmena" : "la modificació";
		msg.append("<p><strong>Sol·licitud ").append(tipusCanvi).append(" del procediment ")
				.append(codiProcediment).append(".</strong></p>");

		msg.append("<p>L'usuari <strong>").append(nomUsuari).append("</strong>");

		if (!isEsmena()) {
			msg.append("amb NIF <strong>").append(nifUsuari).append("</strong> (").append(loginUsuari).append(")");
		}

		msg.append(" ha tramitat ").append(articleCanvi).append(" de la sol·licitud <strong>").append(codiProcediment)
				.append("</strong>:</p>");

		msg.append("<p><strong>Canvis realitzats:</strong></p><ul>");

		// Comparaciones
		appendSiModificat(msg, "Nom Procediment", original.getProcedimentNom(), modificacio.getProcedimentNom());

		// Afegir CODI SIA NOU si no es null.
		if (modificacio.getCodiSiaNou() != null && modificacio.getCodiSiaNou().trim().length() > 0) {
			// StringBuilder msg, String label, Object original, Object modificado
			msg.append("<li><strong>").append("Codi SIA Nova Convocatoria").append(":</strong><br>")
					.append("&nbsp;&nbsp;&nbsp;&nbsp;").append(modificacio.getCodiSiaNou()).append("</li>");
		}

		String tpOriginal = getTipusDocFromID(original.getProcedimentTipus());
		String tpModificat = getTipusDocFromID(modificacio.getProcedimentTipus());

		appendSiModificat(msg, "Tipus Procediment", tpOriginal, tpModificat);
		appendDataSiModificat(msg, "Data Fi", original.getDataFi(), modificacio.getDataFi());
		Map<Long, String> descripcionsContactes = new HashMap<Long, String>();
		appendContacteSiModificat(msg, "Titular", original.getContacteTitularID(),
				modificacio.getContacteTitularID(), descripcionsContactes);
		appendContacteSiModificat(msg, "Sol·licitant", original.getContacteSolicitantID(),
				modificacio.getContacteSolicitantID(), descripcionsContactes);
		appendContacteSiModificat(msg, "Gestió i autorització", original.getContacteGestAutID(),
				modificacio.getContacteGestAutID(), descripcionsContactes);
		appendContacteSiModificat(msg, "Auditoria", original.getContacteAuditoriaID(),
				modificacio.getContacteAuditoriaID(), descripcionsContactes);
		appendContacteSiModificat(msg, "Tècnic", original.getContacteTecnicID(),
				modificacio.getContacteTecnicID(), descripcionsContactes);

//		appendSiModificat(msg, "Responsable procediment", original.getResponsableProcNom(),
//				modificacio.getResponsableProcNom());
//		appendSiModificat(msg, "Mail Responsable", original.getResponsableProcEmail(),
//				modificacio.getResponsableProceMail());
		appendSiModificat(msg, "Consentiment", original.getConsentiment(), modificacio.getConsentiment());

//		List<Long> listDocumentsSolicitud = documentSolicitudLogicaEjb.executeQuery(DocumentSolicitudFields.DOCUMENTID,
//				DocumentSolicitudFields.SOLICITUDID.equal(soliID));
//
//		List<Long> tipusDocuments = new ArrayList<Long>();
//		tipusDocuments.add(Constants.DOCUMENT_SOLICITUD_CONSENTIMENT_NOOP);
//		tipusDocuments.add(Constants.DOCUMENT_SOLICITUD_CONSENTIMENT_SI);
//
//		List<Document> documents = documentLogicaEjb.select(Where
//				.AND(DocumentFields.DOCUMENTID.in(listDocumentsSolicitud), DocumentFields.TIPUS.in(tipusDocuments)));
//
//		Long docConsentimentOriginalID = null;
//		Document consentimentOriginal = null;
//
//		log.info("Tenim " + documents.size() + " possibles documents de consentiment.");
//
//		// Obtenim el primer document de consentiment original
//		for (Document document : documents) {
//			docConsentimentOriginalID = document.getFitxerOriginalID();
//			consentimentOriginal = document;
//			break;
//		}
		
		Long docConsentimentOriginalID = original.getFitxerConsentimentID();
		FitxerJPA consentimentOriginal = original.getFitxerConsentiment();
		
		// Document nou de la modificació
		Long docConsentimentNouID = modificacio.getDoCconsentimentID();
		FitxerJPA docConsentimentNou = modificacio.getDoCconsentiment();

		// Comparació per ID
		if (!Objects.equals(docConsentimentOriginalID, docConsentimentNouID)) {
			msg.append("<li><strong>Document de Consentiment:</strong><br>").append("&nbsp;&nbsp;&nbsp;&nbsp;")
					.append(consentimentOriginal != null ? consentimentOriginal.getNom() : "(buit)").append(" &rarr; ")
					.append(docConsentimentNou != null ? docConsentimentNou.getNom() : "(buit)").append("</li>");
		}

		msg.append("</ul>");

		Where wSoli = SolicitudServeiFields.SOLICITUDID.equal(soliID);
		Long[] estats = { Constants.ESTAT_SOLICITUD_SERVEI_MODIFICACIO_NORMA,
				Constants.ESTAT_SOLICITUD_SERVEI_MODIFICACIO_SERVEI };
		Where wEstats = SolicitudServeiFields.ESTATSOLICITUDSERVEIID.in(estats);

		List<SolicitudServei> serveisPerModificar = solicitudServeiLogicaEjb.select(Where.AND(wSoli, wEstats));

		List<String> serveisModificats = new ArrayList<String>();
		List<String> serveisAfegits = new ArrayList<String>();

		for (SolicitudServei soliServ : serveisPerModificar) {
			Servei s = serveiLogicaEjb.findByPrimaryKey(soliServ.getServeiID());

			if (soliServ.getEstatSolicitudServeiID() == Constants.ESTAT_SOLICITUD_SERVEI_MODIFICACIO_NORMA) {
				serveisModificats.add(s.getCodi());
			} else {
				serveisAfegits.add(s.getCodi());
			}
		}

		// Servicios modificados
		if (!serveisModificats.isEmpty()) {
			msg.append("<p><strong>Serveis amb normes modificades (").append(serveisModificats.size())
					.append("):</strong></p><ul>");
			for (String codi : serveisModificats) {
				msg.append("<li>").append(codi).append("</li>");
			}
			msg.append("</ul>");
		}

		// Servicios añadidos
		if (!serveisAfegits.isEmpty()) {
			msg.append("<p><strong>Serveis afegits (").append(serveisAfegits.size()).append("):</strong></p><ul>");
			for (String codi : serveisAfegits) {
				msg.append("<li>").append(codi).append("</li>");
			}
			msg.append("</ul>");
		}

		msg.append("</div>");

		return msg.toString();
	}

	private void appendDataSiModificat(StringBuilder msg, String label, Timestamp original, Timestamp modificado) {
		//Aqui nomes volem comparar la DATA, no l'hora, per tant fem un truncat a DATE.
		
		if (!Objects.equals(original != null ? original.toLocalDateTime().toLocalDate() : null,
				modificado != null ? modificado.toLocalDateTime().toLocalDate() : null)) {
			msg.append("<li><strong>").append(label).append(":</strong><br>").append("&nbsp;&nbsp;&nbsp;&nbsp;")
					.append(original != null ? original.toLocalDateTime().toLocalDate() : "(buit)").append(" &rarr; ")
					.append(modificado != null ? modificado.toLocalDateTime().toLocalDate() : "(buit)").append("</li>");
		}
		
		
		
    }
	
	private void appendSiModificat(StringBuilder msg, String label, Object original, Object modificado) {
		if (!Objects.equals(original, modificado)) {
			msg.append("<li><strong>").append(label).append(":</strong><br>").append("&nbsp;&nbsp;&nbsp;&nbsp;")
					.append(original != null ? original : "(buit)").append(" &rarr; ")
					.append(modificado != null ? modificado : "(buit)").append("</li>");
		}
	}

	private void appendContacteSiModificat(StringBuilder msg, String label, Long originalID, Long modificatID,
			Map<Long, String> descripcionsContactes) throws I18NException {
		if (!Objects.equals(originalID, modificatID)) {
			appendSiModificat(msg, label, obtenirDescripcioContacte(originalID, descripcionsContactes),
					obtenirDescripcioContacte(modificatID, descripcionsContactes));
		}
	}

	private String obtenirDescripcioContacte(Long contacteID, Map<Long, String> descripcionsContactes)
			throws I18NException {
		if (contacteID == null) {
			return null;
		}
		if (!descripcionsContactes.containsKey(contacteID)) {
			Contacte contacte = contacteLogicaEjb.findByPrimaryKey(contacteID);
			String descripcio;
			if (contacte == null) {
				descripcio = "Contacte " + contacteID;
			} else {
				String nom = obtenerNombreCompleto(contacte);
				String email = contacte.getMail();
				StringBuilder sb = new StringBuilder();
				if (nom != null && !nom.trim().isEmpty()) {
					sb.append(nom.trim());
				}
				if (email != null && !email.trim().isEmpty()) {
					if (sb.length() > 0) {
						sb.append(" (");
					}
					sb.append(email.trim());
					if (nom != null && !nom.trim().isEmpty()) {
						sb.append(")");
					}
				}
				descripcio = sb.length() > 0 ? sb.toString() : "Contacte " + contacteID;
			}
			descripcionsContactes.put(contacteID,
					org.springframework.web.util.HtmlUtils.htmlEscape(descripcio));
		}
		return descripcionsContactes.get(contacteID);
	}

	private String getTipusDocFromID(String id) {
		log.info("getTipusDocFromID: " + id);
		
		if (id == null) {
			return null;
		}
		
		String lang = "ca";        
        List<TipusProcediment> tipus = TipusProcediments.getAllTipusProcediments();
		for (TipusProcediment tp : tipus) {
			if (tp.id == Long.valueOf(id)) {
				String text;
				if (lang.equals("es")) {
					text = tp.castella;
				} else {
					text = tp.catala;
				}
				return text;
			}
		}
        return null;
        
	}
	
	// Quien envia el mensaje
	private void crearEventModificacio(ModificacioSolicitudJPA modificacio, String msg)
			throws I18NException {
		final Timestamp data = new Timestamp(System.currentTimeMillis());
		final String caidIdentificadorConsulta = null;
		final String caidNumeroSeguiment = null;

		Long _fitxerID_ = null;
		boolean _noLlegit_ = true;

		EventJPA event = new EventJPA();
		event.setSolicitudID(modificacio.getSolicitudID());
		event.setIncidenciaTecnicaID(null);
		event.setDataEvent(data);
		event.setTipus(Constants.EVENT_TIPUS_COMENTARI_CONTACTE);
		event.setFitxerID(_fitxerID_);
		event.setNoLlegit(_noLlegit_);
		event.setCaidIdentificadorConsulta(caidIdentificadorConsulta);
		event.setCaidNumeroSeguiment(caidNumeroSeguiment);

		String asumpte = "Solicitud " + (isEsmena() ? "d'esmena" : "de modificació") + " del procediment " + modificacio.getProcedimentCodi();

		//Es un "mensaje" que nos envía la persona de contato que recibió el enlace de esmena/modificación, para que quede constancia en el log de eventos.
		event.setPersona(modificacio.getContactenom());
		event.setAsumpte(asumpte);
		event.setComentari(msg);

		// Es un comentari de contacte, no te destinatari.
		event.setDestinatari(null);
		event.setDestinatarimail(null);

		eventLogicaEjb.create(event);
	}

	// Quien envia el mensaje
	private void enviarMissatgeAlContacte(ModificacioSolicitudJPA modificacio) throws I18NException {
		final Timestamp data = new Timestamp(System.currentTimeMillis());
		final String caidIdentificadorConsulta = null;
		final String caidNumeroSeguiment = null;

		Long _fitxerID_ = null;
		boolean _noLlegit_ = false;

		EventJPA event = new EventJPA();
		event.setSolicitudID(modificacio.getSolicitudID());
		event.setIncidenciaTecnicaID(null);
		event.setDataEvent(data);
		event.setTipus(Constants.EVENT_TIPUS_COMENTARI_TRAMITADOR_PUBLIC);
		event.setFitxerID(_fitxerID_);
		event.setNoLlegit(_noLlegit_);
		event.setCaidIdentificadorConsulta(caidIdentificadorConsulta);
		event.setCaidNumeroSeguiment(caidNumeroSeguiment);
		
		String[] missatgeAsumpte = getMissatgePerSolicitant(modificacio);
		String missatge = missatgeAsumpte[0];
		String asumpte = missatgeAsumpte[1];
		
		event.setPersona("PinbalAdmin");
		event.setAsumpte(asumpte);
		event.setComentari(missatge);

		// Es un comentari que enviam a la persona de contacte que va rebre l'enllaç de modificació/esmena confirmant que hem l'rebut correctament
		event.setDestinatari(modificacio.getContactenom());
		event.setDestinatarimail(modificacio.getContactemail());

		eventLogicaEjb.create(event);
	}
	
	public String[] getMissatgePerSolicitant(ModificacioSolicitudJPA modificacio) {
		String missatge = "<div>Bon dia, <br> Hem rebut la seva sol·licitud, li respondrem al més aviat possible.</div>";
		String asumpte = "Sol·licitud de modificació rebuta. Procediment: " + modificacio.getProcedimentCodi();
		
		return new String[] { missatge, asumpte };
	}

	@Override
	public List<StringKeyValue> getReferenceListForOrganID(HttpServletRequest request, ModelAndView mav, Where where)
			throws I18NException {

		List<StringKeyValue> _tmp = new ArrayList<StringKeyValue>();

		List<Organ> organs = organLogicEjb.select(where);
		for (Organ organ : organs) {
			_tmp.add(new StringKeyValue(String.valueOf(organ.getOrganid()),
					"(" + organ.getDir3() + ") " + organ.getNom()));
		}

		return _tmp;
	}

	@Override
	public List<StringKeyValue> getReferenceListForConsentiment(HttpServletRequest request, ModelAndView mav,
			Where where) throws I18NException {
		List<StringKeyValue> __tmp = new java.util.ArrayList<StringKeyValue>();

		for (String consentimentTipus : Constants.CONSENTIMENTS_TIPUS) {
			String key = consentimentTipus;
			String value = I18NUtils.tradueix("consentiment.tipus." + key);

			__tmp.add(new StringKeyValue(key, value));
		}

		return __tmp;
	}

	@Override
	public List<StringKeyValue> getReferenceListForEstatID(HttpServletRequest request, ModelAndView mav, Where where)
			throws I18NException {
		List<StringKeyValue> __tmp = new java.util.ArrayList<StringKeyValue>();

		for (long estat : Constants.ESTATS_SOLI) {
			String key = String.valueOf(estat);
			__tmp.add(new StringKeyValue(key, I18NUtils.tradueix("solicitud.estat." + key)));
		}

		return __tmp;
	}

	@Override
	public List<StringKeyValue> getReferenceListForProcedimentTipus(HttpServletRequest request, ModelAndView mav,
			Where where) throws I18NException {

        List<StringKeyValue> __tmp = new java.util.ArrayList<StringKeyValue>();

//        for (String s : tp) {
//            String tipus = TipusProcediments.getTipusProcedimentByLabel(s);
//            __tmp.add(new StringKeyValue(s, tipus));
//        }
        String lang = "ca";        
        List<TipusProcediment> tipus = TipusProcediments.getAllTipusProcediments();
		for (TipusProcediment tp : tipus) {
			String text;
			if (lang.equals("es")) {
				text = tp.castella;
			} else {
				text = tp.catala;
			}
          __tmp.add(new StringKeyValue(String.valueOf(tp.id),text));
		}
        return __tmp;
        
        //return super.getReferenceListForProcedimentTipus(request, mav, where);
	}
	
	@Override
	public String getRedirectWhenCancel(HttpServletRequest request, Long modsoliID) {
		return "https://www.google.com/?hl=es" ;
//		return "redirect:" + ModificarSolicitudPublicController.CONTEXT_WEB + "/seleccionarProcediment";
//		return "redirect:" + ModificarSolicitudPublicController.CONTEXT_WEB + "/" + modsoliID + "/edit";
	}

	@Override
	public String getRedirectWhenModified(HttpServletRequest request, ModificacioSolicitudForm modificacioSolicitudForm,
			Throwable __e) {

		// Redirigir al llistat d'events de la Solicitut que es modifica.

		String url = getUrlEventsModificacio(modificacioSolicitudForm.getModificacioSolicitud());

		log.info("redirectToEventsPinfo: " + url);
		return "redirect:" + url;
	}

	public String getUrlEventsModificacio(ModificacioSolicitudJPA modificacio) {
		Long soliID = modificacio.getSolicitudID();
//		String destinatari = "Margarita Munar Florit";
		String destinatari = modificacio.getContactenom();

		log.info("getRedirectWhenModified: soliID: " + soliID + ", destinatari: " + destinatari);
		String cadenaDestinatari = "CONTACTE|" + destinatari;

		String id = HibernateFileUtil.encryptFileID(soliID);
		String dest = destinatari == null ? "" : ("/" + HibernateFileUtil.encryptString(cadenaDestinatari));

		String url = EventSolicitudPublicController.CONTEXT_PATH + "/veureevents/" + id + dest;
		return url;
	}

	@RequestMapping(value = "/afegirNorma", method = RequestMethod.POST)
	public String afegirNorma(HttpServletRequest request, @RequestParam("serveiId") Long ID,
			@RequestParam("norma") String norma, @RequestParam("articles") String articles,
			@RequestParam("fitxer") MultipartFile fitxer) throws I18NException {

		log.info("Bones. Afegim norma: " + norma + ", articles: " + articles);

		if (fitxer != null && !fitxer.isEmpty()) {
			String nombreFichero = fitxer.getOriginalFilename();
			log.info("nombreFichero: " + nombreFichero);

			// TODO: Guardar el fichero
			SolicitudServeiJPA ss = solicitudServeiLogicaEjb.findByPrimaryKey(ID);

			if (ss.getNormaLegal() == null) {
				log.info("Afegim norma 1");
				ss.setNormaLegal(norma);
				ss.setArticles(articles);
				ss.setFitxernormaID(fitxerIDFromMultipartFile(fitxer));
				ss.setEstatSolicitudServeiID(Constants.ESTAT_SOLICITUD_SERVEI_MODIFICACIO_NORMA);
			} else if (ss.getNorma2() == null) {
				log.info("Afegim norma 2");
				ss.setNorma2(norma);
				ss.setArticles2(articles);
				ss.setFitxernorma2ID(fitxerIDFromMultipartFile(fitxer));
				ss.setEstatSolicitudServeiID(Constants.ESTAT_SOLICITUD_SERVEI_MODIFICACIO_NORMA);
			} else if (ss.getNorma3() == null) {
				log.info("Afegim norma 3");
				ss.setNorma3(norma);
				ss.setArticles3(articles);
				ss.setFitxernorma3ID(fitxerIDFromMultipartFile(fitxer));
				ss.setEstatSolicitudServeiID(Constants.ESTAT_SOLICITUD_SERVEI_MODIFICACIO_NORMA);
			} else {
				HtmlUtils.saveMessageError(request, "Aquest servei ja te 3 normes. No es poden afegir mes");
			}

			solicitudServeiLogicaEjb.update(ss);

		} else {
			log.warn("No se ha subido ningún fichero.");
			// TODO: Manejar el error si es obligatorio
		}

		log.info("tardes");

		// Obtener ID de solicitud desde sesión
		Long modSoliID = (Long) request.getSession().getAttribute(ModificarSolicitudPublicController.MOD_SOLI_ID);

		// Redirigir a la edición de la solicitud correspondiente
		return "redirect:" + CONTEXT_WEB + "/" + modSoliID + "/edit";
	}

	private Long fitxerIDFromMultipartFile(MultipartFile fitxer) throws I18NException {
		// Crear fitxer Fisic, logic, i tornar ID.

		byte[] data;
		try {
			data = fitxer.getBytes();
		} catch (IOException e) {
			throw new I18NException("genapp.comodi",
					new I18NArgumentString("Error obtenint dades del fitxer. " + e.getMessage()));

		}
		String mime = fitxer.getContentType();
		String nom = fitxer.getOriginalFilename();

		Fitxer f = fitxerLogicEjb.create(nom, data.length, mime, null);
		FileSystemManager.crearFitxer(new ByteArrayInputStream(data), f.getFitxerID());

		return f.getFitxerID();

	}

	
	@Override
	public String editarModificacioSolicitudPost(ModificacioSolicitudForm modificacioSolicitudForm,
			BindingResult result, SessionStatus status, HttpServletRequest request, HttpServletResponse response)
			throws I18NException {
		// TODO Auto-generated method stub
		String ret = super.editarModificacioSolicitudPost(modificacioSolicitudForm, result, status, request, response);

		if (result.hasErrors()) {
			
			log.info("editarModificacioSolicitudPost:: amb errors");
			
			modificacioSolicitudForm.setAttachedAdditionalJspCode(true);
		}else {
			log.info("editarModificacioSolicitudPost:: tot correcte");

		}
		return ret;
	}
}
