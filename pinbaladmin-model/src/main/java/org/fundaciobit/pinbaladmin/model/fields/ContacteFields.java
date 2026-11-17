package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_contacte */
public interface ContacteFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_contacte";

    public static final String _TABLE_MODEL = "contacte";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField CONTACTEID = new LongField(_TABLE_MODEL, "ContacteID", "contacteid", 19);  // PK
    public static final StringField NIF = new StringField(_TABLE_MODEL, "nif", "nif", 30);
    public static final StringField NOM = new StringField(_TABLE_MODEL, "nom", "nom", 60);
    public static final StringField LLINATGE1 = new StringField(_TABLE_MODEL, "llinatge1", "llinatge1", 60);
    public static final StringField LLINATGE2 = new StringField(_TABLE_MODEL, "llinatge2", "llinatge2", 60);
    public static final StringField CARREC = new StringField(_TABLE_MODEL, "carrec", "carrec", 120);
    public static final StringField TELEFON = new StringField(_TABLE_MODEL, "telefon", "telefon", 12);
    public static final StringField MAIL = new StringField(_TABLE_MODEL, "mail", "mail", 120);
    public static final StringField USERNAME = new StringField(_TABLE_MODEL, "username", "username", 200);
    public static final StringField NOMBRECOMPLETO = new StringField(_TABLE_MODEL, "nombrecompleto", "nombrecompleto", 500);

    public static final Field<?>[] ALL_CONTACTE_FIELDS = {
        CONTACTEID,
        NIF,
        NOM,
        LLINATGE1,
        LLINATGE2,
        CARREC,
        TELEFON,
        MAIL,
        USERNAME,
        NOMBRECOMPLETO
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        CONTACTEID
    };
}
