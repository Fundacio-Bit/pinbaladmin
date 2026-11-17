package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_tramit_j_consent */
public interface TramitJConsentFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_tramit_j_consent";

    public static final String _TABLE_MODEL = "tramitJConsent";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField CONSENTID = new LongField(_TABLE_MODEL, "consentid", "consentid", 19);  // PK
    public static final LongField TRAMITID = new LongField(_TABLE_MODEL, "tramitid", "tramitid", 19);
    public static final StringField CONSENTIMENT = new StringField(_TABLE_MODEL, "consentiment", "consentiment", 80);
    public static final StringField CONSENTIMENTADJUNT = new StringField(_TABLE_MODEL, "consentimentadjunt", "consentimentadjunt", 200);
    public static final StringField URLCONSENTIMENT = new StringField(_TABLE_MODEL, "urlconsentiment", "urlconsentiment", 255);
    public static final LongField ADJUNTID = new LongField(_TABLE_MODEL, "adjuntID", "adjuntid", 19);

    public static final Field<?>[] ALL_TRAMITJCONSENT_FIELDS = {
        CONSENTID,
        TRAMITID,
        CONSENTIMENT,
        CONSENTIMENTADJUNT,
        URLCONSENTIMENT,
        ADJUNTID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        CONSENTID
    };
}
