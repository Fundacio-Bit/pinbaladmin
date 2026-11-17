package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_document */
public interface DocumentFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_document";

    public static final String _TABLE_MODEL = "document";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField DOCUMENTID = new LongField(_TABLE_MODEL, "documentID", "documentid", 19);  // PK
    public static final StringField NOM = new StringField(_TABLE_MODEL, "nom", "nom", 255);
    public static final LongField FITXERORIGINALID = new LongField(_TABLE_MODEL, "fitxerOriginalID", "fitxeroriginalid", 19);
    public static final LongField FITXERFIRMATID = new LongField(_TABLE_MODEL, "fitxerFirmatID", "fitxerfirmatid", 19);
    public static final StringField NOTES = new StringField(_TABLE_MODEL, "notes", "notes", 255);
    public static final LongField TIPUS = new LongField(_TABLE_MODEL, "tipus", "tipus", 10);

    public static final Field<?>[] ALL_DOCUMENT_FIELDS = {
        DOCUMENTID,
        NOM,
        FITXERORIGINALID,
        FITXERFIRMATID,
        NOTES,
        TIPUS
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        DOCUMENTID
    };
}
