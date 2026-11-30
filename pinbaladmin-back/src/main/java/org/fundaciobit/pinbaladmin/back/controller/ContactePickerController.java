package org.fundaciobit.pinbaladmin.back.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Objects;
import java.util.Set;

import javax.ejb.EJB;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.fundaciobit.genapp.common.i18n.I18NException;
import org.fundaciobit.pinbaladmin.back.controller.all.ModificarSolicitudPublicController;
import org.fundaciobit.pinbaladmin.back.form.webdb.ContacteForm;
import org.fundaciobit.pinbaladmin.back.validator.webdb.ContacteWebValidator;
import org.fundaciobit.pinbaladmin.commons.utils.Constants;
import org.fundaciobit.pinbaladmin.logic.ContacteLogicaService;
import org.fundaciobit.pinbaladmin.logic.ModificacioSolicitudLogicaService;
import org.fundaciobit.pinbaladmin.logic.SolicitudLogicaService;
import org.fundaciobit.pinbaladmin.model.entity.Contacte;
import org.fundaciobit.pinbaladmin.model.entity.Solicitud;
import org.fundaciobit.pinbaladmin.persistence.ContacteJPA;
import org.fundaciobit.pinbaladmin.persistence.ModificacioSolicitudJPA;
import org.fundaciobit.pinbaladmin.persistence.SolicitudJPA;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BeanPropertyBindingResult;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.google.gson.Gson;

@Controller
public class ContactePickerController {

    private static final int PAGE_SIZE = 20;
    private static final String CREATED_CONTACTS_SESSION_KEY = "CONTACTE_PICKER_CREATED_IDS_";

    @EJB(mappedName = ContacteLogicaService.JNDI_NAME)
    private ContacteLogicaService contacteLogicaEjb;

    @EJB(mappedName = ModificacioSolicitudLogicaService.JNDI_NAME)
    private ModificacioSolicitudLogicaService modificacioSolicitudLogicaEjb;

    @EJB(mappedName = SolicitudLogicaService.JNDI_NAME)
    private SolicitudLogicaService solicitudLogicaEjb;

    @Autowired
    private ContacteWebValidator contacteWebValidator;

    @RequestMapping(value = {
            "/operador/contacte-picker/search",
            "/public/modificarsolicitud/contacte-picker/search",
            "/public/esmenarSolicitud/contacte-picker/search" }, method = RequestMethod.GET)
    public void search(HttpServletRequest request, HttpServletResponse response,
            @RequestParam(value = "term", required = false) String term,
            @RequestParam(value = "page", defaultValue = "0") int page)
            throws IOException, I18NException {
        PublicContext publicContext = validateAccess(request, response);
        if (publicContext == INVALID_PUBLIC_CONTEXT) {
            return;
        }
        if (page < 0 || page > 1000) {
            writeJsonError(response, HttpServletResponse.SC_BAD_REQUEST, "La página de búsqueda no es válida.");
            return;
        }
        if (term == null || term.trim().length() < 2) {
            SearchResponse result = new SearchResponse();
            Gson gson = new Gson();
            String json = gson.toJson(result);
            PrintWriter out = response.getWriter();
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            out.print(json);
            out.flush();
            return;
        }

        List<Contacte> matches = contacteLogicaEjb.cercarContactes(term, page * PAGE_SIZE, PAGE_SIZE + 1);
        SearchResponse result = new SearchResponse();
        result.hasMore = page < 1000 && matches.size() > PAGE_SIZE;
        int resultCount = Math.min(matches.size(), PAGE_SIZE);
        for (int i = 0; i < resultCount; i++) {
            result.items.add(ContacteSummary.from(matches.get(i), publicContext != null));
        }
        Gson gson = new Gson();
        String json = gson.toJson(result);
        PrintWriter out = response.getWriter();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        out.print(json);
        out.flush();
    }

    @RequestMapping(value = {
            "/operador/contacte-picker/{contacteID}",
            "/public/modificarsolicitud/contacte-picker/{contacteID}",
            "/public/esmenarSolicitud/contacte-picker/{contacteID}" }, method = RequestMethod.GET)
    public void detail(HttpServletRequest request, HttpServletResponse response,
            @PathVariable("contacteID") Long contacteID) throws IOException, I18NException {
        PublicContext publicContext = validateAccess(request, response);
        if (publicContext == INVALID_PUBLIC_CONTEXT) {
            return;
        }

        Contacte contacte = contacteLogicaEjb.findByPrimaryKey(contacteID);
        if (contacte == null) {
            writeJsonError(response, HttpServletResponse.SC_NOT_FOUND, "No se ha encontrado el contacto.");
            return;
        }

        boolean editable = publicContext == null || isEditableInPublicContext(publicContext, contacteID);
        Gson gson = new Gson();
        String json = gson.toJson(ContacteDetails.from(contacte, editable));
        PrintWriter out = response.getWriter();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        out.print(json);
        out.flush();
    }

    @RequestMapping(value = {
            "/operador/contacte-picker/create",
            "/public/modificarsolicitud/contacte-picker/create",
            "/public/esmenarSolicitud/contacte-picker/create" }, method = RequestMethod.POST)
    public void create(HttpServletRequest request, HttpServletResponse response) throws IOException, I18NException {
        PublicContext publicContext = validateAccess(request, response);
        if (publicContext == INVALID_PUBLIC_CONTEXT) {
            return;
        }

        ContacteJPA contacte = new ContacteJPA();
        updateContactFields(contacte, request);
        BindingResult validation = validateContact(contacte, true);
        if (validation.hasErrors()) {
            writeValidationError(response, validation);
            return;
        }

        Contacte created = contacteLogicaEjb.create(contacte);
        if (created == null) {
            writeJsonError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "No se ha podido crear el contacto.");
            return;
        }

        if (publicContext != null) {
            getCreatedContactIds(publicContext).add(created.getContacteID());
        }
        Gson gson = new Gson();
        String json = gson.toJson(ContacteDetails.from(created, true));
        PrintWriter out = response.getWriter();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        out.print(json);
        out.flush();
    }

    @RequestMapping(value = {
            "/operador/contacte-picker/{contacteID}/update",
            "/public/modificarsolicitud/contacte-picker/{contacteID}/update",
            "/public/esmenarSolicitud/contacte-picker/{contacteID}/update" }, method = RequestMethod.POST)
    public void update(HttpServletRequest request, HttpServletResponse response,
            @PathVariable("contacteID") Long contacteID) throws IOException, I18NException {
        PublicContext publicContext = validateAccess(request, response);
        if (publicContext == INVALID_PUBLIC_CONTEXT) {
            return;
        }
        if (publicContext != null && !isEditableInPublicContext(publicContext, contacteID)) {
            writeJsonError(response, HttpServletResponse.SC_FORBIDDEN,
                    "No se puede editar este contacto desde este trámite.");
            return;
        }

        ContacteJPA contacte = contacteLogicaEjb.findByPrimaryKey(contacteID);
        if (contacte == null) {
            writeJsonError(response, HttpServletResponse.SC_NOT_FOUND, "No se ha encontrado el contacto.");
            return;
        }

        updateContactFields(contacte, request);
        BindingResult validation = validateContact(contacte, false);
        if (validation.hasErrors()) {
            writeValidationError(response, validation);
            return;
        }

        Contacte updated = contacteLogicaEjb.update(contacte);
        if (updated == null) {
            writeJsonError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "No se ha podido actualizar el contacto.");
            return;
        }
        Gson gson = new Gson();
        String json = gson.toJson(ContacteDetails.from(updated, true));
        PrintWriter out = response.getWriter();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        out.print(json);
        out.flush();
    }

    private PublicContext validateAccess(HttpServletRequest request, HttpServletResponse response)
            throws IOException, I18NException {
        if (!isPublicRequest(request)) {
            String remoteUser = request.getRemoteUser();
            if (remoteUser == null || remoteUser.trim().isEmpty()) {
                writeJsonError(response, HttpServletResponse.SC_UNAUTHORIZED, "Es necesario iniciar sesión.");
                return INVALID_PUBLIC_CONTEXT;
            }
            return null;
        }

        Object modsoliID = request.getSession().getAttribute(ModificarSolicitudPublicController.MOD_SOLI_ID);
        Object solicitudID = request.getSession().getAttribute(ModificarSolicitudPublicController.SOLICITUD_ID);
        if (!(modsoliID instanceof Long) || !(solicitudID instanceof Long)) {
            writeJsonError(response, HttpServletResponse.SC_FORBIDDEN, "La sesión del trámite no es válida.");
            return INVALID_PUBLIC_CONTEXT;
        }

        ModificacioSolicitudJPA modificacio = modificacioSolicitudLogicaEjb
                .findByPrimaryKey((Long) modsoliID);
        String modsoliIDParam = request.getParameter("modsoliID");
        boolean esmenaPath = request.getRequestURI().contains("/public/esmenarSolicitud/");
        if (modificacio == null
                || !solicitudID.equals(modificacio.getSolicitudID())
                || !String.valueOf(modsoliID).equals(modsoliIDParam)
                || modificacio.isEsmena() != esmenaPath
                || !Constants.ESTAT_MODIFICACIO_SOLICITUD_CREACIO.equals(modificacio.getEstatModificacio())) {
            writeJsonError(response, HttpServletResponse.SC_FORBIDDEN,
                    "El trámite no está disponible para modificar contactos.");
            return INVALID_PUBLIC_CONTEXT;
        }

        SolicitudJPA solicitud = (SolicitudJPA) solicitudLogicaEjb.findByPrimaryKey((Long) solicitudID);
        if (solicitud == null) {
            writeJsonError(response, HttpServletResponse.SC_FORBIDDEN,
                    "No se ha encontrado la solicitud asociada al trámite.");
            return INVALID_PUBLIC_CONTEXT;
        }
        return new PublicContext(solicitud, request, (Long) modsoliID);
    }

    private boolean isPublicRequest(HttpServletRequest request) {
        return request.getRequestURI().contains("/public/");
    }

    private boolean isEditableInPublicContext(PublicContext context, Long contacteID) {
        if (isContacteInSolicitud(context.solicitud, contacteID)) {
            return true;
        }
        return getCreatedContactIds(context).contains(contacteID);
    }

    private boolean isContacteInSolicitud(Solicitud solicitud, Long contacteID) {
        return contacteID != null && (contacteID.equals(solicitud.getContacteTitularID())
                || contacteID.equals(solicitud.getContactePersonaID())
                || contacteID.equals(solicitud.getContacteResponsableID())
                || contacteID.equals(solicitud.getContacteSolicitantID())
                || contacteID.equals(solicitud.getContacteGestAutID())
                || contacteID.equals(solicitud.getContacteAuditoriaID())
                || contacteID.equals(solicitud.getContacteTecnicID()));
    }

    private Set<Long> getCreatedContactIds(PublicContext context) {
        String sessionKey = CREATED_CONTACTS_SESSION_KEY + context.modsoliID;
        @SuppressWarnings("unchecked")
        Set<Long> createdIds = (Set<Long>) context.request.getSession().getAttribute(sessionKey);
        if (createdIds == null) {
            createdIds = new HashSet<>();
            context.request.getSession().setAttribute(sessionKey, createdIds);
        }
        return createdIds;
    }

    private void updateContactFields(ContacteJPA contacte, HttpServletRequest request) {
        String nom = trimToNull(request.getParameter("nom"));
        String llinatge1 = trimToNull(request.getParameter("llinatge1"));
        String llinatge2 = trimToNull(request.getParameter("llinatge2"));
        boolean nomCanviat = !Objects.equals(contacte.getNom(), nom)
                || !Objects.equals(contacte.getLlinatge1(), llinatge1)
                || !Objects.equals(contacte.getLlinatge2(), llinatge2);

        contacte.setNif(trimToNull(request.getParameter("nif")));
        contacte.setNom(nom);
        contacte.setLlinatge1(llinatge1);
        contacte.setLlinatge2(llinatge2);
        contacte.setCarrec(trimToNull(request.getParameter("carrec")));
        contacte.setTelefon(trimToNull(request.getParameter("telefon")));
        contacte.setMail(trimToNull(request.getParameter("mail")));
        if (nomCanviat) {
            String nombreCompleto = buildNombreCompleto(contacte);
            if (nombreCompleto != null || isEmpty(contacte.getNombrecompleto())) {
                contacte.setNombrecompleto(nombreCompleto);
            }
        }
    }

    private BindingResult validateContact(ContacteJPA contacte, boolean nou) {
        ContacteForm form = new ContacteForm(contacte, nou);
        BindingResult result = new BeanPropertyBindingResult(form, "contacteForm");
        contacteWebValidator.validate(form, result);
        if ((contacte.getNom() == null || contacte.getNom().trim().isEmpty())
                && (contacte.getNombrecompleto() == null || contacte.getNombrecompleto().trim().isEmpty())) {
            result.rejectValue("contacte.nom", "contacte.nom.obligatori",
                    "Indica el nombre del contacto.");
        }
        return result;
    }

    private String buildNombreCompleto(Contacte contacte) {
        StringBuilder nombre = new StringBuilder();
        for (String parte : new String[] { contacte.getNom(), contacte.getLlinatge1(), contacte.getLlinatge2() }) {
            if (parte != null && !parte.trim().isEmpty()) {
                if (nombre.length() > 0) {
                    nombre.append(' ');
                }
                nombre.append(parte.trim());
            }
        }
        return nombre.length() == 0 ? null : nombre.toString();
    }

    private String trimToNull(String value) {
        if (value == null || value.trim().isEmpty()) {
            return null;
        }
        return value.trim();
    }

    private static boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }

    private void writeValidationError(HttpServletResponse response, BindingResult validation) throws IOException {
        String message = validation.getFieldErrors().isEmpty()
                ? "Los datos del contacto no son válidos."
                : validation.getFieldErrors().get(0).getDefaultMessage();
        if (message == null || message.trim().isEmpty()) {
            message = "Los datos del contacto no son válidos.";
        }
        writeJsonError(response, HttpServletResponse.SC_BAD_REQUEST, message);
    }

    private void writeJsonError(HttpServletResponse response, int status, String message) throws IOException {
        response.setStatus(status);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        Gson gson = new Gson();
        String json = gson.toJson(Collections.singletonMap("error", message));
        PrintWriter out = response.getWriter();
        out.print(json);
        out.flush();
    }

    private static final PublicContext INVALID_PUBLIC_CONTEXT = new PublicContext(null, null, null);

    private static final class PublicContext {
        private final SolicitudJPA solicitud;
        private final HttpServletRequest request;
        private final Long modsoliID;

        private PublicContext(SolicitudJPA solicitud, HttpServletRequest request, Long modsoliID) {
            this.solicitud = solicitud;
            this.request = request;
            this.modsoliID = modsoliID;
        }
    }

    private static final class SearchResponse {
        private final List<ContacteSummary> items = new ArrayList<>();
        private boolean hasMore;
    }

    private static final class ContacteSummary {
        private long id;
        private String nom;
        private String llinatge1;
        private String llinatge2;
        private String nombrecompleto;
        private String nif;
        private String mail;

        private static ContacteSummary from(Contacte contacte, boolean publicRequest) {
            ContacteSummary summary = new ContacteSummary();
            summary.id = contacte.getContacteID();
            summary.nom = contacte.getNom();
            summary.llinatge1 = contacte.getLlinatge1();
            summary.llinatge2 = contacte.getLlinatge2();
            summary.nombrecompleto = contacte.getNombrecompleto();
            summary.nif = publicRequest ? ofuscarNif(contacte.getNif()) : contacte.getNif();
            summary.mail = contacte.getMail();
            return summary;
        }
    }

    private static final class ContacteDetails {
        private long contacteID;
        private String nif;
        private String nom;
        private String llinatge1;
        private String llinatge2;
        private String carrec;
        private String telefon;
        private String mail;
        private String nombrecompleto;
        private boolean editable;

        private static ContacteDetails from(Contacte contacte, boolean editable) {
            ContacteDetails details = new ContacteDetails();
            details.contacteID = contacte.getContacteID();
            details.nif = contacte.getNif();
            details.nom = contacte.getNom();
            details.llinatge1 = contacte.getLlinatge1();
            details.llinatge2 = contacte.getLlinatge2();
            details.carrec = contacte.getCarrec();
            details.telefon = contacte.getTelefon();
            details.mail = contacte.getMail();
            details.nombrecompleto = obtenerNombreCompleto(contacte);
            if (isEmpty(details.nom) && isEmpty(details.llinatge1) && isEmpty(details.llinatge2)) {
                details.nom = details.nombrecompleto;
            }
            details.editable = editable;
            return details;
        }

    }

    private static String obtenerNombreCompleto(Contacte contacte) {
        String nombreCompleto = contacte.getNombrecompleto();
        if (nombreCompleto != null && !nombreCompleto.trim().isEmpty()) {
            return nombreCompleto.trim();
        }

        StringBuilder nombre = new StringBuilder();
        for (String parte : new String[] { contacte.getNom(), contacte.getLlinatge1(), contacte.getLlinatge2() }) {
            if (parte != null && !parte.trim().isEmpty()) {
                if (nombre.length() > 0) {
                    nombre.append(' ');
                }
                nombre.append(parte.trim());
            }
        }
        return nombre.toString();
    }

    private static String ofuscarNif(String nif) {
        if (nif == null || nif.isEmpty()) {
            return nif;
        }
        if (nif.length() <= 5) {
            return new String(new char[nif.length()]).replace('\0', '*');
        }
        StringBuilder nifOfuscado = new StringBuilder(nif.length());
        nifOfuscado.append(nif, 0, 2);
        for (int i = 2; i < nif.length() - 3; i++) {
            nifOfuscado.append('*');
        }
        nifOfuscado.append(nif, nif.length() - 3, nif.length());
        return nifOfuscado.toString();
    }

}
