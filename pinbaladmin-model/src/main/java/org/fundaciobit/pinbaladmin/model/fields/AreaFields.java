package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_area */
public interface AreaFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_area";

    public static final String _TABLE_MODEL = "area";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField AREAID = new LongField(_TABLE_MODEL, "areaID", "areaid", 19);  // PK
    public static final StringField NOM = new StringField(_TABLE_MODEL, "nom", "nom", 255);
    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);

    public static final Field<?>[] ALL_AREA_FIELDS = {
        AREAID,
        NOM,
        ENTITATID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        AREAID
    };
}
