package org.fundaciobit.pinbaladmin.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD pad_event */
public interface EventFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "pad_event";

    public static final String _TABLE_MODEL = "event";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField EVENTID = new LongField(_TABLE_MODEL, "eventID", "eventid", 19);  // PK
    public static final LongField SOLICITUDID = new LongField(_TABLE_MODEL, "solicitudID", "solicitudid", 19);
    public static final LongField INCIDENCIATECNICAID = new LongField(_TABLE_MODEL, "incidenciaTecnicaID", "incidenciatecnicaid", 19);
    public static final TimestampField DATAEVENT = new TimestampField(_TABLE_MODEL, "dataEvent", "dataevent", 29);
    public static final IntegerField TIPUS = new IntegerField(_TABLE_MODEL, "tipus", "tipus", 10);
    public static final StringField PERSONA = new StringField(_TABLE_MODEL, "persona", "persona", 255);
    public static final StringField DESTINATARI = new StringField(_TABLE_MODEL, "destinatari", "destinatari", 255);
    public static final StringField DESTINATARIMAIL = new StringField(_TABLE_MODEL, "destinatarimail", "destinatarimail", 255);
    public static final StringField ASUMPTE = new StringField(_TABLE_MODEL, "asumpte", "asumpte", 255);
    public static final StringField COMENTARI = new StringField(_TABLE_MODEL, "comentari", "comentari", 2147483647);
    public static final LongField FITXERID = new LongField(_TABLE_MODEL, "fitxerID", "fitxerid", 19);
    public static final BooleanField NOLLEGIT = new BooleanField(_TABLE_MODEL, "noLlegit", "nollegit", 1);
    public static final StringField CAIDIDENTIFICADORCONSULTA = new StringField(_TABLE_MODEL, "caidIdentificadorConsulta", "caididentificadorconsulta", 100);
    public static final StringField CAIDNUMEROSEGUIMENT = new StringField(_TABLE_MODEL, "caidNumeroSeguiment", "caidnumeroseguiment", 100);

    public static final Field<?>[] ALL_EVENT_FIELDS = {
        EVENTID,
        SOLICITUDID,
        INCIDENCIATECNICAID,
        DATAEVENT,
        TIPUS,
        PERSONA,
        DESTINATARI,
        DESTINATARIMAIL,
        ASUMPTE,
        COMENTARI,
        FITXERID,
        NOLLEGIT,
        CAIDIDENTIFICADORCONSULTA,
        CAIDNUMEROSEGUIMENT
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        EVENTID
    };
}
