package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_solicitudservei */
public interface SolicitudServeiFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_solicitudservei";

    public static final String _TABLE_MODEL = "solicitudServei";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField ID = new LongField(_TABLE_MODEL, "id", "id", 19);  // PK
    public static final LongField SOLICITUDID = new LongField(_TABLE_MODEL, "solicitudID", "solicitudid", 19);
    public static final LongField SERVEIID = new LongField(_TABLE_MODEL, "serveiID", "serveiid", 19);
    public static final LongField ESTATSOLICITUDSERVEIID = new LongField(_TABLE_MODEL, "estatSolicitudServeiID", "estatsolicitudserveiid", 19);
    public static final StringField ENLLAZNORMALEGAL = new StringField(_TABLE_MODEL, "enllazNormaLegal", "enllaznormalegal", 255);
    public static final StringField TIPUSCONSENTIMENT = new StringField(_TABLE_MODEL, "tipusConsentiment", "tipusconsentiment", 255);
    public static final StringField CONSENTIMENT = new StringField(_TABLE_MODEL, "consentiment", "consentiment", 255);
    public static final StringField ENLLAZCONSENTIMENT = new StringField(_TABLE_MODEL, "enllazConsentiment", "enllazconsentiment", 255);
    public static final StringField NOTES = new StringField(_TABLE_MODEL, "notes", "notes", 2000);
    public static final StringField CADUCA = new StringField(_TABLE_MODEL, "caduca", "caduca", 255);
    public static final StringField FECHACADUCA = new StringField(_TABLE_MODEL, "fechaCaduca", "fechacaduca", 255);
    public static final StringField NORMALEGAL = new StringField(_TABLE_MODEL, "normaLegal", "normalegal", 3000);
    public static final LongField FITXERNORMAID = new LongField(_TABLE_MODEL, "fitxernormaID", "fitxernormaid", 19);
    public static final StringField ARTICLES = new StringField(_TABLE_MODEL, "articles", "articles", 255);
    public static final StringField NORMA2 = new StringField(_TABLE_MODEL, "norma2", "norma2", 240);
    public static final LongField FITXERNORMA2ID = new LongField(_TABLE_MODEL, "fitxernorma2ID", "fitxernorma2id", 19);
    public static final StringField ARTICLES2 = new StringField(_TABLE_MODEL, "articles2", "articles2", 60);
    public static final StringField NORMA3 = new StringField(_TABLE_MODEL, "norma3", "norma3", 240);
    public static final LongField FITXERNORMA3ID = new LongField(_TABLE_MODEL, "fitxernorma3ID", "fitxernorma3id", 19);
    public static final StringField ARTICLES3 = new StringField(_TABLE_MODEL, "articles3", "articles3", 60);

    public static final Field<?>[] ALL_SOLICITUDSERVEI_FIELDS = {
        ID,
        SOLICITUDID,
        SERVEIID,
        ESTATSOLICITUDSERVEIID,
        ENLLAZNORMALEGAL,
        TIPUSCONSENTIMENT,
        CONSENTIMENT,
        ENLLAZCONSENTIMENT,
        NOTES,
        CADUCA,
        FECHACADUCA,
        NORMALEGAL,
        FITXERNORMAID,
        ARTICLES,
        NORMA2,
        FITXERNORMA2ID,
        ARTICLES2,
        NORMA3,
        FITXERNORMA3ID,
        ARTICLES3
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        ID
    };
}
