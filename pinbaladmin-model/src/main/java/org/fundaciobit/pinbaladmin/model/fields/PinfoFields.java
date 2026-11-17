package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_pinfo */
public interface PinfoFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_pinfo";

    public static final String _TABLE_MODEL = "pinfo";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField PINFOID = new LongField(_TABLE_MODEL, "pinfoID", "pinfoid", 19);  // PK
    public static final LongField INCIDENCIAID = new LongField(_TABLE_MODEL, "incidenciaID", "incidenciaid", 19);
    public static final StringField ENTITAT = new StringField(_TABLE_MODEL, "entitat", "entitat", 50);
    public static final StringField SOLICITANTNIF = new StringField(_TABLE_MODEL, "solicitantNIF", "solicitantnif", 100);
    public static final StringField SOLICITANTNOM = new StringField(_TABLE_MODEL, "solicitantNom", "solicitantnom", 255);
    public static final LongField ESTAT = new LongField(_TABLE_MODEL, "estat", "estat", 19);
    public static final LongField FITXERID = new LongField(_TABLE_MODEL, "fitxerID", "fitxerid", 19);
    public static final LongField FITXERFIRMATID = new LongField(_TABLE_MODEL, "fitxerfirmatID", "fitxerfirmatid", 19);
    public static final StringField PORTAFIBID = new StringField(_TABLE_MODEL, "portafibid", "portafibid", 50);
    public static final StringField DESTINATARINIF = new StringField(_TABLE_MODEL, "destinatariNIF", "destinatarinif", 100);
    public static final StringField DESTINATARINOM = new StringField(_TABLE_MODEL, "destinatariNom", "destinatarinom", 255);
    public static final StringField MISSATGEPINBAL = new StringField(_TABLE_MODEL, "missatgePinbal", "missatgepinbal", 2147483647);
    public static final StringField LOGPPNBAL = new StringField(_TABLE_MODEL, "logpPnbal", "logpinbal", 2147483647);
    public static final StringField MISSATGESOLICITANT = new StringField(_TABLE_MODEL, "missatgeSolicitant", "missatgesolicitant", 2147483647);

    public static final Field<?>[] ALL_PINFO_FIELDS = {
        PINFOID,
        INCIDENCIAID,
        ENTITAT,
        SOLICITANTNIF,
        SOLICITANTNOM,
        ESTAT,
        FITXERID,
        FITXERFIRMATID,
        PORTAFIBID,
        DESTINATARINIF,
        DESTINATARINOM,
        MISSATGEPINBAL,
        LOGPPNBAL,
        MISSATGESOLICITANT
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        PINFOID
    };
}
