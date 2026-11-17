package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_solicitud */
public interface SolicitudFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_solicitud";

    public static final String _TABLE_MODEL = "solicitud";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField SOLICITUDID = new LongField(_TABLE_MODEL, "solicitudID", "solicitudid", 19);  // PK
    public static final StringField PROCEDIMENTCODI = new StringField(_TABLE_MODEL, "procedimentCodi", "procedimentcodi", 255);
    public static final StringField CODIDESCRIPTIU = new StringField(_TABLE_MODEL, "codiDescriptiu", "codidescriptiu", 256);
    public static final StringField NOTES = new StringField(_TABLE_MODEL, "notes", "notes", 2147483647);
    public static final StringField CODISIACONV = new StringField(_TABLE_MODEL, "codiSiaConv", "codisiaconv", 255);
    public static final StringField PROCEDIMENTNOM = new StringField(_TABLE_MODEL, "procedimentNom", "procedimentnom", 2000);
    public static final StringField PROCEDIMENTTIPUS = new StringField(_TABLE_MODEL, "procedimentTipus", "procedimenttipus", 255);
    public static final LongField ORGANID = new LongField(_TABLE_MODEL, "organid", "organid", 19);
    public static final LongField ESTATSOLICITUD = new LongField(_TABLE_MODEL, "estatSolicitud", "estatid", 19);
    public static final StringField EXPEDIENTPID = new StringField(_TABLE_MODEL, "expedientPid", "expedientpid", 2147483647);
    public static final StringField ENTITATESTATAL = new StringField(_TABLE_MODEL, "entitatEstatal", "entitatestatal", 255);
    public static final StringField PINFO = new StringField(_TABLE_MODEL, "pinfo", "pinfo", 255);
    public static final TimestampField DATAINICI = new TimestampField(_TABLE_MODEL, "dataInici", "datainici", 29);
    public static final TimestampField DATAFI = new TimestampField(_TABLE_MODEL, "dataFi", "datafi", 29);
    public static final LongField DOCUMENTSOLICITUDID = new LongField(_TABLE_MODEL, "documentSolicitudID", "documentsolicitudid", 19);
    public static final LongField SOLICITUDXMLID = new LongField(_TABLE_MODEL, "solicitudXmlID", "solicitudxmlid", 19);
    public static final BooleanField FIRMATDOCSOLICITUD = new BooleanField(_TABLE_MODEL, "firmatDocSolicitud", "firmatdocsolicitud", 1);
    public static final BooleanField PRODUCCIO = new BooleanField(_TABLE_MODEL, "produccio", "produccio", 1);
    public static final StringField DENOMINACIO = new StringField(_TABLE_MODEL, "denominacio", "denominacio", 255);
    public static final StringField DIR3 = new StringField(_TABLE_MODEL, "dir3", "dir3", 50);
    public static final StringField NIF = new StringField(_TABLE_MODEL, "nif", "nif", 40);
    public static final StringField CREADOR = new StringField(_TABLE_MODEL, "creador", "creador", 100);
    public static final StringField OPERADOR = new StringField(_TABLE_MODEL, "operador", "operador", 100);
    public static final LongField ESTATPINBAL = new LongField(_TABLE_MODEL, "estatpinbal", "estatpinbal", 19);
    public static final StringField CONSENTIMENT = new StringField(_TABLE_MODEL, "consentiment", "consentiment", 80);
    public static final StringField URLCONSENTIMENT = new StringField(_TABLE_MODEL, "urlconsentiment", "urlconsentiment", 255);
    public static final StringField CONSENTIMENTADJUNT = new StringField(_TABLE_MODEL, "consentimentadjunt", "consentimentadjunt", 200);
    public static final LongField PORTAFIBID = new LongField(_TABLE_MODEL, "portafibID", "portafibid", 19);
    public static final LongField INFOMADRIDID = new LongField(_TABLE_MODEL, "infomadridid", "infomadridid", 19);
    public static final TimestampField DATACADUCITAT = new TimestampField(_TABLE_MODEL, "dataCaducitat", "datacaducitat", 29);
    public static final LongField FITXERCONSENTIMENTID = new LongField(_TABLE_MODEL, "fitxerConsentimentID", "fitxerconsentimentid", 19);
    public static final LongField CONTACTETITULARID = new LongField(_TABLE_MODEL, "contacteTitularID", "contactetitularid", 19);
    public static final LongField SOLICITUDFUSIONADAID = new LongField(_TABLE_MODEL, "solicitudFusionadaID", "solicitudfusionadaid", 19);
    public static final LongField CONTACTEPERSONAID = new LongField(_TABLE_MODEL, "contactePersonaID", "contactepersonaid", 19);
    public static final LongField CONTACTERESPONSABLEID = new LongField(_TABLE_MODEL, "contacteResponsableID", "contacteresponsableid", 19);
    public static final LongField CONTACTESOLICITANTID = new LongField(_TABLE_MODEL, "contacteSolicitantID", "contactesolicitantid", 19);
    public static final LongField CONTACTEGESTAUTID = new LongField(_TABLE_MODEL, "contacteGestAutID", "contactegestautid", 19);
    public static final LongField CONTACTEAUDITORIAID = new LongField(_TABLE_MODEL, "contacteAuditoriaID", "contacteauditoriaid", 19);
    public static final LongField CONTACTETECNICID = new LongField(_TABLE_MODEL, "contacteTecnicID", "contactetecnicid", 19);
    public static final StringField TITULARFIRMANIFOLD = new StringField(_TABLE_MODEL, "titularFirmaNifOld", "titularfirmanifold", 255);
    public static final StringField PERSONACONTACTEOLD = new StringField(_TABLE_MODEL, "personacontacteold", "personacontacteold", 255);
    public static final StringField PERSONACONTACTEEMAILOLD = new StringField(_TABLE_MODEL, "personacontacteemailold", "personacontacteemailold", 100);
    public static final StringField RESPONSABLEPROCNOMOLD = new StringField(_TABLE_MODEL, "responsableprocnomold", "responsableprocnomold", 255);
    public static final StringField RESPONSABLEPROCEMAILOLD = new StringField(_TABLE_MODEL, "responsableprocemailold", "responsableprocemailold", 255);
    public static final StringField TITULARFIRMANOMOLD = new StringField(_TABLE_MODEL, "titularfirmanomold", "titularfirmanomold", 255);
    public static final StringField TITULARFIRMAEMAILOLD = new StringField(_TABLE_MODEL, "titularfirmaemailold", "titularfirmaemailold", 255);

    public static final Field<?>[] ALL_SOLICITUD_FIELDS = {
        SOLICITUDID,
        PROCEDIMENTCODI,
        CODIDESCRIPTIU,
        NOTES,
        CODISIACONV,
        PROCEDIMENTNOM,
        PROCEDIMENTTIPUS,
        ORGANID,
        ESTATSOLICITUD,
        EXPEDIENTPID,
        ENTITATESTATAL,
        PINFO,
        DATAINICI,
        DATAFI,
        DOCUMENTSOLICITUDID,
        SOLICITUDXMLID,
        FIRMATDOCSOLICITUD,
        PRODUCCIO,
        DENOMINACIO,
        DIR3,
        NIF,
        CREADOR,
        OPERADOR,
        ESTATPINBAL,
        CONSENTIMENT,
        URLCONSENTIMENT,
        CONSENTIMENTADJUNT,
        PORTAFIBID,
        INFOMADRIDID,
        DATACADUCITAT,
        FITXERCONSENTIMENTID,
        CONTACTETITULARID,
        SOLICITUDFUSIONADAID,
        CONTACTEPERSONAID,
        CONTACTERESPONSABLEID,
        CONTACTESOLICITANTID,
        CONTACTEGESTAUTID,
        CONTACTEAUDITORIAID,
        CONTACTETECNICID,
        TITULARFIRMANIFOLD,
        PERSONACONTACTEOLD,
        PERSONACONTACTEEMAILOLD,
        RESPONSABLEPROCNOMOLD,
        RESPONSABLEPROCEMAILOLD,
        TITULARFIRMANOMOLD,
        TITULARFIRMAEMAILOLD
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        SOLICITUDID
    };
}
