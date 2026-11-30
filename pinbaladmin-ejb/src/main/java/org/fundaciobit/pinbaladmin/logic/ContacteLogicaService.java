package org.fundaciobit.pinbaladmin.logic;

import java.util.List;

import javax.ejb.Local;

import org.fundaciobit.genapp.common.StringKeyValue;
import org.fundaciobit.genapp.common.i18n.I18NException;
import org.fundaciobit.genapp.common.query.Where;
import org.fundaciobit.pinbaladmin.ejb.ContacteService;
import org.fundaciobit.pinbaladmin.model.entity.Contacte;

/**
 * 
 * @author anadal
 *
 */
@Local
public interface ContacteLogicaService extends ContacteService {

    public static final String JNDI_NAME = "java:app/pinbaladmin-ejb/ContacteLogicaEJB!org.fundaciobit.pinbaladmin.logic.ContacteLogicaService";

	/**
	 * Busca un contacto exacto con todos los campos. Si no existe, lo crea.
	 * Todos los campos deben coincidir exactamente (incluyendo nulls).
	 * 
	 * @param nif NIF del contacto
	 * @param nom Nombre
	 * @param llinatge1 Primer apellido
	 * @param llinatge2 Segundo apellido
	 * @param carrec Cargo
	 * @param telefon Teléfono
	 * @param mail Email
	 * @param username Nombre de usuario
	 * @param fullName Nombre completo
	 * @return El contacto encontrado o creado
	 */
	Contacte buscarOCrearContacte(String nif, String nom, String llinatge1, String llinatge2, String carrec, String telefon, String mail, String username, String fullName);

	/**
	 * Obté els contactes que compleixen el filtre amb una etiqueta simple o detallada.
	 *
	 * @param where filtre dels contactes
	 * @param detallat si és false, només mostra NIF, nom i correu
	 * @param ofuscar si és true, ofusca el NIF de l'etiqueta
	 */
	List<StringKeyValue> getLlistaContactesWhere(Where where, boolean detallat, boolean ofuscar)
			throws I18NException;

	/**
	 * Cerca contactes per nom, cognoms, NIF o correu, amb límit i desplaçament.
	 */
	List<Contacte> cercarContactes(String terme, int primerResultat, int maxResultats) throws I18NException;

}
