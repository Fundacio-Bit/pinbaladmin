package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_tiquet */
public interface TiquetFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_tiquet";

    public static final String _TABLE_MODEL = "tiquet";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField TIQUETID = new LongField(_TABLE_MODEL, "tiquetID", "tiquetid", 19);  // PK
    public static final StringField TITOL = new StringField(_TABLE_MODEL, "titol", "titol", 256);
    public static final StringField DESCRIPCIO = new StringField(_TABLE_MODEL, "descripcio", "descripcio", 3000);
    public static final StringField INFORMADOR = new StringField(_TABLE_MODEL, "informador", "informador", 100);
    public static final TimestampField DATAALTA = new TimestampField(_TABLE_MODEL, "dataAlta", "dataalta", 29);
    public static final LongField ESTATTIQUETID = new LongField(_TABLE_MODEL, "estatTiquetID", "estattiquetid", 19);
    public static final LongField TIPUSTIQUETID = new LongField(_TABLE_MODEL, "tipusTiquetID", "tipustiquetid", 19);
    public static final StringField VERSIOPINBAL = new StringField(_TABLE_MODEL, "versioPinbal", "versiopinbal", 100);
    public static final TimestampField DATAINICI = new TimestampField(_TABLE_MODEL, "dataInici", "datainici", 29);
    public static final TimestampField DATAINCIDENCIA = new TimestampField(_TABLE_MODEL, "dataIncidencia", "dataincidencia", 29);
    public static final StringField SOLUCIONATPER = new StringField(_TABLE_MODEL, "solucionatPer", "solucionatper", 100);
    public static final TimestampField DATAFI = new TimestampField(_TABLE_MODEL, "datafi", "datafi", 29);
    public static final StringField NOTES = new StringField(_TABLE_MODEL, "notes", "notes", 1000);
    public static final IntegerField ENTORN = new IntegerField(_TABLE_MODEL, "entorn", "entorn", 10);
    public static final LongField ADJUNT1ID = new LongField(_TABLE_MODEL, "adjunt1ID", "adjunt1id", 19);
    public static final LongField ADJUNT2ID = new LongField(_TABLE_MODEL, "adjunt2ID", "adjunt2id", 19);

    public static final Field<?>[] ALL_TIQUET_FIELDS = {
        TIQUETID,
        TITOL,
        DESCRIPCIO,
        INFORMADOR,
        DATAALTA,
        ESTATTIQUETID,
        TIPUSTIQUETID,
        VERSIOPINBAL,
        DATAINICI,
        DATAINCIDENCIA,
        SOLUCIONATPER,
        DATAFI,
        NOTES,
        ENTORN,
        ADJUNT1ID,
        ADJUNT2ID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        TIQUETID
    };
}
