package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_pinfodata */
public interface PinfoDataFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_pinfodata";

    public static final String _TABLE_MODEL = "pinfoData";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField PINFODATAID = new LongField(_TABLE_MODEL, "pinfodataID", "pinfodataid", 19);  // PK
    public static final LongField PINFOID = new LongField(_TABLE_MODEL, "pinfoID", "pinfoid", 19);
    public static final LongField ESTAT = new LongField(_TABLE_MODEL, "estat", "estat", 19);
    public static final StringField USUARIID = new StringField(_TABLE_MODEL, "usuariid", "usuariid", 200);
    public static final LongField PROCEDIMENTID = new LongField(_TABLE_MODEL, "procedimentID", "procedimentid", 19);
    public static final LongField SERVEIID = new LongField(_TABLE_MODEL, "serveiID", "serveiid", 19);
    public static final LongField ALTA = new LongField(_TABLE_MODEL, "alta", "alta", 19);

    public static final Field<?>[] ALL_PINFODATA_FIELDS = {
        PINFODATAID,
        PINFOID,
        ESTAT,
        USUARIID,
        PROCEDIMENTID,
        SERVEIID,
        ALTA
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        PINFODATAID
    };
}
