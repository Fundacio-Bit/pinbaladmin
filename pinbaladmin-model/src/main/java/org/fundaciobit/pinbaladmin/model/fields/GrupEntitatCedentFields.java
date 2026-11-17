package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_grupentitatcedent */
public interface GrupEntitatCedentFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_grupentitatcedent";

    public static final String _TABLE_MODEL = "grupEntitatCedent";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField GRUPENTITATCEDENTID = new LongField(_TABLE_MODEL, "grupEntitatCedentID", "grupentitatcedentid", 19);  // PK
    public static final LongField GRUPENTITATID = new LongField(_TABLE_MODEL, "grupEntitatID", "grupentitatid", 19);
    public static final LongField CEDENTID = new LongField(_TABLE_MODEL, "cedentID", "cedentid", 19);

    public static final Field<?>[] ALL_GRUPENTITATCEDENT_FIELDS = {
        GRUPENTITATCEDENTID,
        GRUPENTITATID,
        CEDENTID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        GRUPENTITATCEDENTID
    };
}
