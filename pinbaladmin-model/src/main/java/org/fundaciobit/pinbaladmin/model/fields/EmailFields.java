package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_email */
public interface EmailFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_email";

    public static final String _TABLE_MODEL = "email";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField EMAILID = new LongField(_TABLE_MODEL, "emailID", "emailid", 19);  // PK
    public static final TimestampField DATAENVIAMENT = new TimestampField(_TABLE_MODEL, "dataEnviament", "dataenviament", 29);
    public static final StringField ENVIADOR = new StringField(_TABLE_MODEL, "enviador", "enviador", 255);
    public static final StringField DESTINATARIS = new StringField(_TABLE_MODEL, "destinataris", "destinataris", 6000);
    public static final StringField SUBJECT = new StringField(_TABLE_MODEL, "subject", "subject", 255);
    public static final StringField MESSAGE = new StringField(_TABLE_MODEL, "message", "message", 6000);

    public static final Field<?>[] ALL_EMAIL_FIELDS = {
        EMAILID,
        DATAENVIAMENT,
        ENVIADOR,
        DESTINATARIS,
        SUBJECT,
        MESSAGE
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        EMAILID
    };
}
