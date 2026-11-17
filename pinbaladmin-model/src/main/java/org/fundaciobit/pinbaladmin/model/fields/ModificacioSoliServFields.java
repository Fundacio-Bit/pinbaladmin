package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_mod_soliserv */
public interface ModificacioSoliServFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_mod_soliserv";

    public static final String _TABLE_MODEL = "modificacioSoliServ";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField MODSOLISERVID = new LongField(_TABLE_MODEL, "modsoliservid", "modsoliservid", 19);  // PK
    public static final LongField SOLISERVID = new LongField(_TABLE_MODEL, "soliServID", "soliservid", 19);
    public static final LongField MODSOLIID = new LongField(_TABLE_MODEL, "modSoliID", "modsoliid", 19);
    public static final StringField ESTAT = new StringField(_TABLE_MODEL, "estat", "estat", 2550);
    public static final StringField NORMA1 = new StringField(_TABLE_MODEL, "norma1", "norma1", 240);
    public static final StringField ARTICLES1 = new StringField(_TABLE_MODEL, "articles1", "articles1", 255);
    public static final LongField FITXERNORMA1ID = new LongField(_TABLE_MODEL, "fitxerNorma1ID", "fitxernorma1id", 19);
    public static final StringField NORMA2 = new StringField(_TABLE_MODEL, "norma2", "norma2", 240);
    public static final StringField ARTICLES2 = new StringField(_TABLE_MODEL, "articles2", "articles2", 60);
    public static final LongField FITXERNORMA2ID = new LongField(_TABLE_MODEL, "fitxerNorma2ID", "fitxernorma2id", 19);
    public static final StringField NORMA3 = new StringField(_TABLE_MODEL, "norma3", "norma3", 240);
    public static final StringField ARTICLES3 = new StringField(_TABLE_MODEL, "articles3", "articles3", 60);
    public static final LongField FITXERNORMA3ID = new LongField(_TABLE_MODEL, "fitxerNorma3ID", "fitxernorma3id", 19);

    public static final Field<?>[] ALL_MODIFICACIOSOLISERV_FIELDS = {
        MODSOLISERVID,
        SOLISERVID,
        MODSOLIID,
        ESTAT,
        NORMA1,
        ARTICLES1,
        FITXERNORMA1ID,
        NORMA2,
        ARTICLES2,
        FITXERNORMA2ID,
        NORMA3,
        ARTICLES3,
        FITXERNORMA3ID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        MODSOLISERVID
    };
}
