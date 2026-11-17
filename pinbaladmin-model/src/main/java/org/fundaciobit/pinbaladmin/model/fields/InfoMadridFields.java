package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_infomadrid */
public interface InfoMadridFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_infomadrid";

    public static final String _TABLE_MODEL = "infoMadrid";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField INFOMADRIDID = new LongField(_TABLE_MODEL, "infoMadridID", "infomadridid", 19);  // PK
    public static final StringField CODI = new StringField(_TABLE_MODEL, "codi", "codi", 20);
    public static final LongField ESTATPROCEDIMENT = new LongField(_TABLE_MODEL, "estatProcediment", "estatprocediment", 19);
    public static final LongField ESTATAUTORITZACIO = new LongField(_TABLE_MODEL, "estatAutoritzacio", "estatautoritzacio", 19);
    public static final StringField MISSATGE = new StringField(_TABLE_MODEL, "missatge", "missatge", 2147483647);
    public static final StringField CONSULTA = new StringField(_TABLE_MODEL, "consulta", "consulta", 240);
    public static final StringField TITULARNOM = new StringField(_TABLE_MODEL, "titularNom", "titularnom", 240);
    public static final StringField TITULARNIF = new StringField(_TABLE_MODEL, "titularNif", "titularnif", 20);
    public static final TimestampField DATAAUTORITZACIO = new TimestampField(_TABLE_MODEL, "dataAutoritzacio", "dataautoritzacio", 29);
    public static final TimestampField DATAENVIAMENT = new TimestampField(_TABLE_MODEL, "dataEnviament", "dataenviament", 29);
    public static final LongField INTENTS = new LongField(_TABLE_MODEL, "intents", "intents", 19);
    public static final TimestampField DATACONSULTA = new TimestampField(_TABLE_MODEL, "dataConsulta", "dataconsulta", 29);

    public static final Field<?>[] ALL_INFOMADRID_FIELDS = {
        INFOMADRIDID,
        CODI,
        ESTATPROCEDIMENT,
        ESTATAUTORITZACIO,
        MISSATGE,
        CONSULTA,
        TITULARNOM,
        TITULARNIF,
        DATAAUTORITZACIO,
        DATAENVIAMENT,
        INTENTS,
        DATACONSULTA
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        INFOMADRIDID
    };
}
