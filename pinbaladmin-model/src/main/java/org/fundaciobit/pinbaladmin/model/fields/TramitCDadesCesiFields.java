package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_tramit_c_dades_cesi */
public interface TramitCDadesCesiFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_tramit_c_dades_cesi";

    public static final String _TABLE_MODEL = "tramitCDadesCesi";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField DADESCESIID = new LongField(_TABLE_MODEL, "dadescesiid", "dadescesiid", 19);  // PK
    public static final LongField TRAMITID = new LongField(_TABLE_MODEL, "tramitid", "tramitid", 19);
    public static final LongField ORGANID = new LongField(_TABLE_MODEL, "organID", "organid", 19);
    public static final LongField ORGANARRELID = new LongField(_TABLE_MODEL, "organArrelID", "organresponsableid", 19);
    public static final StringField DENOMINACIO = new StringField(_TABLE_MODEL, "denominacio", "denominacio", 240);
    public static final StringField NIF = new StringField(_TABLE_MODEL, "nif", "nif", 30);
    public static final StringField RESPONSABLE = new StringField(_TABLE_MODEL, "responsable", "responsable", 240);
    public static final StringField DIR3RESPONSABLE = new StringField(_TABLE_MODEL, "dir3responsable", "dir3responsable", 30);
    public static final StringField DIR3ARREL = new StringField(_TABLE_MODEL, "dir3arrel", "dir3arrel", 30);
    public static final StringField DIRECCIO = new StringField(_TABLE_MODEL, "direccio", "direccio", 240);
    public static final StringField CODIPOSTAL = new StringField(_TABLE_MODEL, "codipostal", "codipostal", 10);
    public static final StringField MUNICIPI = new StringField(_TABLE_MODEL, "municipi", "municipi", 40);

    public static final Field<?>[] ALL_TRAMITCDADESCESI_FIELDS = {
        DADESCESIID,
        TRAMITID,
        ORGANID,
        ORGANARRELID,
        DENOMINACIO,
        NIF,
        RESPONSABLE,
        DIR3RESPONSABLE,
        DIR3ARREL,
        DIRECCIO,
        CODIPOSTAL,
        MUNICIPI
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        DADESCESIID
    };
}
