package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_documententitat */
public interface DocumentEntitatFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_documententitat";

    public static final String _TABLE_MODEL = "documentEntitat";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField DOCUMENTENTITATID = new LongField(_TABLE_MODEL, "documentEntitatID", "documententitatid", 19);  // PK
    public static final StringField TITOL = new StringField(_TABLE_MODEL, "titol", "titol", 255);
    public static final StringField DESCRIPCIO = new StringField(_TABLE_MODEL, "descripcio", "descripcio", 2147483647);
    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);
    public static final LongField FITXERID = new LongField(_TABLE_MODEL, "fitxerID", "fitxerid", 19);
    public static final TimestampField DATAALTA = new TimestampField(_TABLE_MODEL, "dataAlta", "dataalta", 29);

    public static final Field<?>[] ALL_DOCUMENTENTITAT_FIELDS = {
        DOCUMENTENTITATID,
        TITOL,
        DESCRIPCIO,
        ENTITATID,
        FITXERID,
        DATAALTA
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        DOCUMENTENTITATID
    };
}
