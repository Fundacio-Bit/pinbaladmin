package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_mod_solicitud */
public interface ModificacioSolicitudFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_mod_solicitud";

    public static final String _TABLE_MODEL = "modificacioSolicitud";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField MODSOLIID = new LongField(_TABLE_MODEL, "modsoliID", "modsoliid", 19);  // PK
    public static final LongField SOLICITUDID = new LongField(_TABLE_MODEL, "solicitudID", "solicitudid", 19);
    public static final StringField PROCEDIMENTCODI = new StringField(_TABLE_MODEL, "procedimentCodi", "procedimentcodi", 255);
    public static final StringField PROCEDIMENTNOM = new StringField(_TABLE_MODEL, "procedimentNom", "procedimentnom", 2000);
    public static final StringField CODISIANOU = new StringField(_TABLE_MODEL, "codiSiaNou", "codisianou", 255);
    public static final LongField ESTATID = new LongField(_TABLE_MODEL, "estatID", "estatid", 19);
    public static final TimestampField DATAINICI = new TimestampField(_TABLE_MODEL, "dataInici", "datainici", 29);
    public static final TimestampField DATAFI = new TimestampField(_TABLE_MODEL, "dataFi", "datafi", 29);
    public static final StringField PROCEDIMENTTIPUS = new StringField(_TABLE_MODEL, "procedimentTipus", "procedimenttipus", 255);
    public static final StringField NOTES = new StringField(_TABLE_MODEL, "notes", "notes", 2000);
    public static final LongField ORGANID = new LongField(_TABLE_MODEL, "organID", "organid", 19);
    public static final StringField RESPONSABLEPROCNOM = new StringField(_TABLE_MODEL, "responsableProcNom", "responsableprocnom", 255);
    public static final StringField RESPONSABLEPROCEMAIL = new StringField(_TABLE_MODEL, "responsableProceMail", "responsableprocemail", 255);
    public static final StringField CONSENTIMENT = new StringField(_TABLE_MODEL, "consentiment", "consentiment", 80);
    public static final LongField DOCCONSENTIMENTID = new LongField(_TABLE_MODEL, "doCconsentimentID", "docconsentiment", 19);
    public static final StringField SOLICITANTNOM = new StringField(_TABLE_MODEL, "solicitantNom", "solicitantnom", 255);
    public static final StringField SOLICITANTNIF = new StringField(_TABLE_MODEL, "solicitantNif", "solicitantnif", 255);
    public static final StringField SOLICITANTMAIL = new StringField(_TABLE_MODEL, "solicitantMail", "solicitantmail", 255);
    public static final StringField SOLICITANTUSERNAME = new StringField(_TABLE_MODEL, "solicitantUsername", "solicitantusername", 255);
    public static final LongField ESTATMODIFICACIO = new LongField(_TABLE_MODEL, "estatModificacio", "estatmodificacio", 19);
    public static final StringField CONTACTENOM = new StringField(_TABLE_MODEL, "contactenom", "contactenom", 255);
    public static final StringField CONTACTEMAIL = new StringField(_TABLE_MODEL, "contactemail", "contactemail", 255);
    public static final BooleanField ESMENA = new BooleanField(_TABLE_MODEL, "esmena", "esmena", 1);
    public static final LongField CONTACTETITULARID = new LongField(_TABLE_MODEL, "contacteTitularID", "contactetitularid", 19);
    public static final LongField CONTACTESOLICITANTID = new LongField(_TABLE_MODEL, "contacteSolicitantID", "contactesolicitantid", 19);
    public static final LongField CONTACTEGESTAUTID = new LongField(_TABLE_MODEL, "contacteGestAutID", "contactegestautid", 19);
    public static final LongField CONTACTEAUDITORIAID = new LongField(_TABLE_MODEL, "contacteAuditoriaID", "contacteauditoriaid", 19);
    public static final LongField CONTACTETECNICID = new LongField(_TABLE_MODEL, "contacteTecnicID", "contactetecnicid", 19);

    public static final Field<?>[] ALL_MODIFICACIOSOLICITUD_FIELDS = {
        MODSOLIID,
        SOLICITUDID,
        PROCEDIMENTCODI,
        PROCEDIMENTNOM,
        CODISIANOU,
        ESTATID,
        DATAINICI,
        DATAFI,
        PROCEDIMENTTIPUS,
        NOTES,
        ORGANID,
        RESPONSABLEPROCNOM,
        RESPONSABLEPROCEMAIL,
        CONSENTIMENT,
        DOCCONSENTIMENTID,
        SOLICITANTNOM,
        SOLICITANTNIF,
        SOLICITANTMAIL,
        SOLICITANTUSERNAME,
        ESTATMODIFICACIO,
        CONTACTENOM,
        CONTACTEMAIL,
        ESMENA,
        CONTACTETITULARID,
        CONTACTESOLICITANTID,
        CONTACTEGESTAUTID,
        CONTACTEAUDITORIAID,
        CONTACTETECNICID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        MODSOLIID
    };
}
