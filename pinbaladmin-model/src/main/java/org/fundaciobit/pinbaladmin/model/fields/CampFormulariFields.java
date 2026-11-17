package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_campformulari */
public interface CampFormulariFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_campformulari";

    public static final String _TABLE_MODEL = "campFormulari";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField CAMPFORMULARIID = new LongField(_TABLE_MODEL, "campFormulariID", "campformulariid", 19);  // PK
    public static final StringField NOM = new StringField(_TABLE_MODEL, "nom", "nom", 100);
    public static final StringField CAMPPDF = new StringField(_TABLE_MODEL, "campPDF", "camppdf", 100);
    public static final LongField FORMULARIID = new LongField(_TABLE_MODEL, "formulariID", "formulariid", 19);

    public static final Field<?>[] ALL_CAMPFORMULARI_FIELDS = {
        CAMPFORMULARIID,
        NOM,
        CAMPPDF,
        FORMULARIID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        CAMPFORMULARIID
    };
}
