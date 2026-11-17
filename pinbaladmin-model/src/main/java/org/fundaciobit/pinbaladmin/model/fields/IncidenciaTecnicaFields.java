package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_incidenciatecnica */
public interface IncidenciaTecnicaFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_incidenciatecnica";

    public static final String _TABLE_MODEL = "incidenciaTecnica";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField INCIDENCIATECNICAID = new LongField(_TABLE_MODEL, "incidenciaTecnicaID", "incidenciatecnicaid", 19);  // PK
    public static final StringField TITOL = new StringField(_TABLE_MODEL, "titol", "titol", 255);
    public static final StringField DESCRIPCIO = new StringField(_TABLE_MODEL, "descripcio", "descripcio", 2147483647);
    public static final TimestampField DATAINICI = new TimestampField(_TABLE_MODEL, "dataInici", "datainici", 29);
    public static final TimestampField DATAFI = new TimestampField(_TABLE_MODEL, "dataFi", "datafi", 29);
    public static final IntegerField ESTAT = new IntegerField(_TABLE_MODEL, "estat", "estat", 10);
    public static final IntegerField TIPUS = new IntegerField(_TABLE_MODEL, "tipus", "tipus", 10);
    public static final StringField CONTACTENOM = new StringField(_TABLE_MODEL, "contacteNom", "contactenom", 255);
    public static final LongField ORGANID = new LongField(_TABLE_MODEL, "organid", "organid", 19);
    public static final StringField NOMENTITAT = new StringField(_TABLE_MODEL, "nomEntitat", "nomentitat", 255);
    public static final StringField CONTACTEEMAIL = new StringField(_TABLE_MODEL, "contacteEmail", "contacteemail", 100);
    public static final StringField CONTACTETELEFON = new StringField(_TABLE_MODEL, "contacteTelefon", "contactetelefon", 100);
    public static final StringField CAIDIDENTIFICADORCONSULTA = new StringField(_TABLE_MODEL, "caidIdentificadorConsulta", "caididentificadorconsulta", 100);
    public static final StringField CAIDNUMEROSEGUIMENT = new StringField(_TABLE_MODEL, "caidNumeroSeguiment", "caidnumeroseguiment", 100);
    public static final StringField CREADOR = new StringField(_TABLE_MODEL, "creador", "creador", 100);
    public static final StringField OPERADOR = new StringField(_TABLE_MODEL, "operador", "operador", 100);

    public static final Field<?>[] ALL_INCIDENCIATECNICA_FIELDS = {
        INCIDENCIATECNICAID,
        TITOL,
        DESCRIPCIO,
        DATAINICI,
        DATAFI,
        ESTAT,
        TIPUS,
        CONTACTENOM,
        ORGANID,
        NOMENTITAT,
        CONTACTEEMAIL,
        CONTACTETELEFON,
        CAIDIDENTIFICADORCONSULTA,
        CAIDNUMEROSEGUIMENT,
        CREADOR,
        OPERADOR
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        INCIDENCIATECNICAID
    };
}
