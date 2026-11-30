package org.fundaciobit.pinbaladmin.logic;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import javax.annotation.security.PermitAll;
import javax.ejb.Stateless;

import org.fundaciobit.genapp.common.StringKeyValue;
import org.fundaciobit.genapp.common.i18n.I18NException;
import org.fundaciobit.genapp.common.query.OrderBy;
import org.fundaciobit.genapp.common.query.Where;
import org.fundaciobit.pinbaladmin.ejb.ContacteEJB;
import org.fundaciobit.pinbaladmin.model.entity.Contacte;
import org.fundaciobit.pinbaladmin.model.fields.ContacteFields;
import org.fundaciobit.pinbaladmin.persistence.ContacteJPA;

/**
 * 
 * @author anadal
 *
 */
@Stateless(name = "ContacteLogicaEJB")
public class ContacteLogicaEJB extends ContacteEJB implements ContacteLogicaService {

    @Override
    @PermitAll
    public List<StringKeyValue> getLlistaContactesWhere(Where where, boolean detallat, boolean ofuscar)
            throws I18NException {
        List<StringKeyValue> referenceList = new ArrayList<>();
        List<Contacte> contactes = select(where);
        if (contactes.isEmpty()) {
            return referenceList;
        }

        List<String> identificadorsContactes = new ArrayList<>();
        for (Contacte contacte : contactes) {
            String identificador = crearIdentificadorNifMail(contacte);
            if (identificadorsContactes.contains(identificador)) {
                continue;
            }
            identificadorsContactes.add(identificador);
            referenceList.add(new StringKeyValue(
                    String.valueOf(contacte.getContacteID()),
                    getContacteLabel(contacte, detallat, ofuscar)));
        }
        return referenceList;
    }

    @Override
    @PermitAll
    public List<Contacte> cercarContactes(String terme, int primerResultat, int maxResultats)
            throws I18NException {
        if (terme == null || terme.trim().length() < 2) {
            return new ArrayList<>();
        }
        if (primerResultat < 0 || maxResultats < 1 || maxResultats > 50) {
            throw new IllegalArgumentException("Els límits de cerca de contactes no són vàlids.");
        }

        String like = "%" + terme.trim() + "%";
        Where nameWhere = null;
        for (String token : terme.trim().split("\\s+")) {
            String tokenLike = "%" + token + "%";
            Where tokenWhere = Where.OR(
                    ContacteFields.NOMBRECOMPLETO.like(tokenLike),
                    ContacteFields.NOM.like(tokenLike),
                    ContacteFields.LLINATGE1.like(tokenLike),
                    ContacteFields.LLINATGE2.like(tokenLike));
            nameWhere = nameWhere == null ? tokenWhere : Where.AND(nameWhere, tokenWhere);
        }
        Where where = Where.OR(
                ContacteFields.NIF.like(like),
                ContacteFields.MAIL.like(like),
                nameWhere);
        OrderBy[] orderBy = {
                new OrderBy(ContacteFields.NOMBRECOMPLETO),
                new OrderBy(ContacteFields.CONTACTEID)
        };
        return this.select(where, primerResultat, maxResultats, orderBy);
    }

    private String crearIdentificadorNifMail(Contacte contacte) {
        StringBuilder identificador = new StringBuilder();
        afegirCampIdentificador(identificador, contacte.getNif());
        afegirCampIdentificador(identificador, contacte.getMail());
        return identificador.toString();
    }

    private void afegirCampIdentificador(StringBuilder identificador, String valor) {
        if (valor == null) {
            identificador.append("-1:");
        } else {
            identificador.append(valor.length()).append(':').append(valor);
        }
    }

    private String getContacteLabel(Contacte contacte, boolean detallat, boolean ofuscar) {
        List<String> dades = new ArrayList<>();
        String nombreCompleto = limpiarDadaContacte(contacte.getNombrecompleto());
        if (nombreCompleto == null) {
            List<String> nomICognoms = new ArrayList<>();
            for (String part : Arrays.asList(contacte.getNom(), contacte.getLlinatge1(), contacte.getLlinatge2())) {
                String partNeta = limpiarDadaContacte(part);
                if (partNeta != null) {
                    nomICognoms.add(partNeta);
                }
            }
            if (!nomICognoms.isEmpty()) {
                nombreCompleto = String.join(" ", nomICognoms);
            }
        }

        String nif = limpiarDadaContacte(contacte.getNif());
        if (ofuscar && nif != null) {
            nif = ofuscarNif(nif);
        }

        if (detallat) {
            if (nombreCompleto != null) {
                dades.add(nombreCompleto + (nif == null ? "" : " (" + nif + ")"));
            } else if (nif != null) {
                dades.add(nif);
            }
        } else {
            afegirDadaContacte(dades, nif);
            afegirDadaContacte(dades, nombreCompleto);
        }
        afegirDadaContacte(dades, contacte.getMail());
        if (detallat) {
            afegirDadaContacte(dades, contacte.getTelefon());
            afegirDadaContacte(dades, contacte.getCarrec());
            afegirDadaContacte(dades, contacte.getUsername());
        }

        if (dades.isEmpty()) {
            return "Contacte " + contacte.getContacteID();
        }
        return String.join(" | ", dades);
    }

    private String ofuscarNif(String nif) {
        if (nif.length() <= 5) {
            return "*".repeat(nif.length());
        }
        return nif.substring(0, 2) + "*".repeat(nif.length() - 5) + nif.substring(nif.length() - 3);
    }

    private void afegirDadaContacte(List<String> dades, String valor) {
        String valorLimpio = limpiarDadaContacte(valor);
        if (valorLimpio != null) {
            dades.add(valorLimpio);
        }
    }

    private String limpiarDadaContacte(String valor) {
        if (valor == null) {
            return null;
        }
        String valorLimpio = valor.trim();
        return valorLimpio.isEmpty() || valorLimpio.matches("-+") ? null : valorLimpio;
    }

    @Override
    @PermitAll
    public Contacte create(Contacte instance) throws I18NException {
        return super.create(instance);
    }

    @Override
    @PermitAll
    public Contacte update(Contacte instance) throws I18NException {
        return super.update(instance);
    }

    @Override
    @PermitAll
    public ContacteJPA findByPrimaryKey(Long _ID_) {
        return (ContacteJPA) super.findByPrimaryKey(_ID_);
    }

    @Override
    @PermitAll
    public Contacte buscarOCrearContacte(String nif, String nom, String llinatge1, String llinatge2, String carrec, String telefon, String mail, String username, String fullName) {
        try {
            // Construir el WHERE manejando correctamente los campos null
            int campsNulls = 0;
            
            Where wNIF;
            if (nif != null) {
                wNIF = ContacteFields.NIF.equal(nif);
            } else {
                wNIF = ContacteFields.NIF.isNull();
                campsNulls++;
            }
            
            Where wNom;
            if (nom != null) {
                wNom = ContacteFields.NOM.equal(nom);
            } else {
                wNom = ContacteFields.NOM.isNull();
                campsNulls++;
            }
            
            Where wLlinatge1;
            if (llinatge1 != null) {
                wLlinatge1 = ContacteFields.LLINATGE1.equal(llinatge1);
            } else {
                wLlinatge1 = ContacteFields.LLINATGE1.isNull();
                campsNulls++;
            }
            
            Where wLlinatge2;
            if (llinatge2 != null) {
                wLlinatge2 = ContacteFields.LLINATGE2.equal(llinatge2);
            } else {
                wLlinatge2 = ContacteFields.LLINATGE2.isNull();
                campsNulls++;
            }
            
            Where wCarrec;
            if (carrec != null) {
                wCarrec = ContacteFields.CARREC.equal(carrec);
            } else {
                wCarrec = ContacteFields.CARREC.isNull();
                campsNulls++;
            }
            
            Where wTelefon;
            if (telefon != null) {
                wTelefon = ContacteFields.TELEFON.equal(telefon);
            } else {
                wTelefon = ContacteFields.TELEFON.isNull();
                campsNulls++;
            }
            
            Where wMail;
            if (mail != null) {
                wMail = ContacteFields.MAIL.equal(mail);
            } else {
                wMail = ContacteFields.MAIL.isNull();
                campsNulls++;
            }

            Where wUsername;
            if (username != null) {
                wUsername = ContacteFields.USERNAME.equal(username);
            } else {
                wUsername = ContacteFields.USERNAME.isNull();
                campsNulls++;
            }
            
            Where wFullName;
            if (fullName != null) {
                wFullName = ContacteFields.NOMBRECOMPLETO.equal(fullName);
            } else {
                wFullName = ContacteFields.NOMBRECOMPLETO.isNull();
                campsNulls++;
            }

            Where wContacte = Where.AND(wNIF, wNom, wLlinatge1, wLlinatge2, wCarrec, wTelefon, wMail, wUsername, wFullName);
            
            if(campsNulls == 9) {
                // Si todos los campos son null, no tiene sentido buscar un contacto con todos los campos null, así que devolvemos null directamente.
                log.warn("Se ha intentado buscar o crear un contacto con todos los campos null. No se realizará la búsqueda y se devolverá null.");
                return null;
            }

            // Buscar contactos con exactamente los mismos datos
            List<Contacte> contactesExistents = this.select(wContacte);
            
            // Este nos debería devolver el contacto exacto. Basta que no coincida un campo para que sea otro contacto diferente. 
            // Si hay más de uno, es que hay datos duplicados, pero en ese caso nos quedamos con el primero.
            if (contactesExistents != null && !contactesExistents.isEmpty()) {
                return contactesExistents.get(0);
            }
            
            // Si no existe, crear uno nuevo con exactamente los mismos datos (incluyendo nulls)
            ContacteJPA nouContacte = new ContacteJPA();
            nouContacte.setNif(nif);
            nouContacte.setNom(nom);
            nouContacte.setLlinatge1(llinatge1);
            nouContacte.setLlinatge2(llinatge2);
            nouContacte.setCarrec(carrec);
            nouContacte.setTelefon(telefon);
            nouContacte.setMail(mail);
            nouContacte.setUsername(username);
            nouContacte.setNombrecompleto(fullName);
            
            Contacte contacteCreado = this.create(nouContacte);
            return contacteCreado;
            
        } catch (I18NException e) {
            log.error("Error al buscar o crear contacto con estos datos: NIF=" + nif + ", Nom=" + nom + ", Llinatge1=" + llinatge1 + ", Llinatge2=" + llinatge2 + ", Carrec=" + carrec + ", Telefon=" + telefon + ", Mail=" + mail + ", FullName=" + fullName, e);
        }
        return null;
    }
}