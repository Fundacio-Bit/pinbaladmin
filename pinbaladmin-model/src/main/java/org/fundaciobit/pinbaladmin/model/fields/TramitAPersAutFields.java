package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_tramit_a_pers_aut */
public interface TramitAPersAutFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_tramit_a_pers_aut";

    public static final String _TABLE_MODEL = "tramitAPersAut";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField PERSAUTID = new LongField(_TABLE_MODEL, "persautid", "persautid", 19);  // PK
    public static final LongField TRAMITID = new LongField(_TABLE_MODEL, "tramitid", "tramitid", 19);
    public static final TimestampField DATATRAMIT = new TimestampField(_TABLE_MODEL, "datatramit", "datatramit", 29);
    public static final StringField NIF = new StringField(_TABLE_MODEL, "nif", "nif", 30);
    public static final StringField MAIL = new StringField(_TABLE_MODEL, "mail", "mail", 100);
    public static final StringField TELEFON = new StringField(_TABLE_MODEL, "telefon", "telefon", 10);
    public static final StringField NOM = new StringField(_TABLE_MODEL, "nom", "nom", 40);
    public static final StringField LLINATGE1 = new StringField(_TABLE_MODEL, "llinatge1", "llinatge1", 40);
    public static final StringField LLINATGE2 = new StringField(_TABLE_MODEL, "llinatge2", "llinatge2", 40);
    public static final StringField URLSISTRA = new StringField(_TABLE_MODEL, "urlsistra", "urlsistra", 2147483647);
    public static final StringField IDSESIONFORMULARIO = new StringField(_TABLE_MODEL, "idsesionformulario", "idsesionformulario", 100);
    public static final StringField IDSESIONTRAMITE = new StringField(_TABLE_MODEL, "idsesiontramite", "idsesiontramite", 255);

    public static final Field<?>[] ALL_TRAMITAPERSAUT_FIELDS = {
        PERSAUTID,
        TRAMITID,
        DATATRAMIT,
        NIF,
        MAIL,
        TELEFON,
        NOM,
        LLINATGE1,
        LLINATGE2,
        URLSISTRA,
        IDSESIONFORMULARIO,
        IDSESIONTRAMITE
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        PERSAUTID
    };
}
