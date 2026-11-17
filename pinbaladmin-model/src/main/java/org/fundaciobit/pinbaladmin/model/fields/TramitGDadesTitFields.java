package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_tramit_g_dades_tit */
public interface TramitGDadesTitFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_tramit_g_dades_tit";

    public static final String _TABLE_MODEL = "tramitGDadesTit";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField DADESTITID = new LongField(_TABLE_MODEL, "dadestitid", "dadestitid", 19);  // PK
    public static final LongField TRAMITID = new LongField(_TABLE_MODEL, "tramitid", "tramitid", 19);
    public static final StringField NIF = new StringField(_TABLE_MODEL, "nif", "nif", 30);
    public static final StringField NOM = new StringField(_TABLE_MODEL, "nom", "nom", 40);
    public static final StringField LLINATGE1 = new StringField(_TABLE_MODEL, "llinatge1", "llinatge1", 40);
    public static final StringField LLINATGE2 = new StringField(_TABLE_MODEL, "llinatge2", "llinatge2", 40);
    public static final StringField CARREC = new StringField(_TABLE_MODEL, "carrec", "carrec", 100);
    public static final StringField TELEFON = new StringField(_TABLE_MODEL, "telefon", "telefon", 10);
    public static final StringField MAIL = new StringField(_TABLE_MODEL, "mail", "mail", 100);

    public static final Field<?>[] ALL_TRAMITGDADESTIT_FIELDS = {
        DADESTITID,
        TRAMITID,
        NIF,
        NOM,
        LLINATGE1,
        LLINATGE2,
        CARREC,
        TELEFON,
        MAIL
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        DADESTITID
    };
}
