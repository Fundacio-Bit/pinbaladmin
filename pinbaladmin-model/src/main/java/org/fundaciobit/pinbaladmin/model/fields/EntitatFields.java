package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_entitat */
public interface EntitatFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_entitat";

    public static final String _TABLE_MODEL = "entitat";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);  // PK
    public static final StringField NOM = new StringField(_TABLE_MODEL, "nom", "nom", 500);
    public static final StringField PERSONACONTACTE = new StringField(_TABLE_MODEL, "personaContacte", "personacontacte", 255);
    public static final StringField CIF = new StringField(_TABLE_MODEL, "CIF", "cif", 10);
    public static final LongField GRUPENTITATID = new LongField(_TABLE_MODEL, "grupEntitatID", "grupentitatid", 19);
    public static final BooleanField CONVENIPMSBAE = new BooleanField(_TABLE_MODEL, "convenipmsbae", "convenipmsbae", 1);
    public static final StringField DIR3 = new StringField(_TABLE_MODEL, "dir3", "dir3", 30);
    public static final StringField CODIPINBAL = new StringField(_TABLE_MODEL, "codiPinbal", "codipinbal", 50);
    public static final BooleanField GESTIONATPERGOVERNDIGITAL = new BooleanField(_TABLE_MODEL, "gestionatPerGovernDigital", "gestionatpergoverndigital", 1);

    public static final Field<?>[] ALL_ENTITAT_FIELDS = {
        ENTITATID,
        NOM,
        PERSONACONTACTE,
        CIF,
        GRUPENTITATID,
        CONVENIPMSBAE,
        DIR3,
        CODIPINBAL,
        GESTIONATPERGOVERNDIGITAL
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        ENTITATID
    };
}
