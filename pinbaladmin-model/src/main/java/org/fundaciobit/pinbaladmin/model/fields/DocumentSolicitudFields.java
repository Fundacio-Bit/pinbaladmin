package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_documentsolicitud */
public interface DocumentSolicitudFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_documentsolicitud";

    public static final String _TABLE_MODEL = "documentSolicitud";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField DOCUMENTSOLICITUDID = new LongField(_TABLE_MODEL, "documentSolicitudID", "documentsolicitudid", 19);  // PK
    public static final LongField DOCUMENTID = new LongField(_TABLE_MODEL, "documentID", "documentid", 19);
    public static final LongField SOLICITUDID = new LongField(_TABLE_MODEL, "solicitudID", "solicitudid", 19);

    public static final Field<?>[] ALL_DOCUMENTSOLICITUD_FIELDS = {
        DOCUMENTSOLICITUDID,
        DOCUMENTID,
        SOLICITUDID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        DOCUMENTSOLICITUDID
    };
}
