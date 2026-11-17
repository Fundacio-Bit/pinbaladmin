
package org.fundaciobit.pinbaladmin.back.form.webdb;

import java.util.Arrays;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Component;

import org.fundaciobit.genapp.common.query.Field;
import org.fundaciobit.genapp.common.query.OrderBy;
import org.fundaciobit.pinbaladmin.back.form.PinbalAdminBaseFilterForm;

import org.fundaciobit.pinbaladmin.model.fields.ModificacioSolicitudFields;

/**
 *  ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! 
 * @author GenApp
 * 
 */
@Component
public class ModificacioSolicitudFilterForm extends PinbalAdminBaseFilterForm implements ModificacioSolicitudFields {

  private java.lang.Long modsoliIDDesde;

  public java.lang.Long getModsoliIDDesde() {
    return this.modsoliIDDesde;
  }

  public void setModsoliIDDesde(java.lang.Long modsoliIDDesde) {
    this.modsoliIDDesde = modsoliIDDesde;
  }


  private java.lang.Long modsoliIDFins;

  public java.lang.Long getModsoliIDFins() {
    return this.modsoliIDFins;
  }

  public void setModsoliIDFins(java.lang.Long modsoliIDFins) {
    this.modsoliIDFins = modsoliIDFins;
  }


  private java.lang.Long solicitudIDDesde;

  public java.lang.Long getSolicitudIDDesde() {
    return this.solicitudIDDesde;
  }

  public void setSolicitudIDDesde(java.lang.Long solicitudIDDesde) {
    this.solicitudIDDesde = solicitudIDDesde;
  }


  private java.lang.Long solicitudIDFins;

  public java.lang.Long getSolicitudIDFins() {
    return this.solicitudIDFins;
  }

  public void setSolicitudIDFins(java.lang.Long solicitudIDFins) {
    this.solicitudIDFins = solicitudIDFins;
  }


  private java.lang.String procedimentCodi;

  public java.lang.String getProcedimentCodi() {
    return this.procedimentCodi;
  }

  public void setProcedimentCodi(java.lang.String procedimentCodi) {
    this.procedimentCodi = procedimentCodi;
  }


  private java.lang.String procedimentNom;

  public java.lang.String getProcedimentNom() {
    return this.procedimentNom;
  }

  public void setProcedimentNom(java.lang.String procedimentNom) {
    this.procedimentNom = procedimentNom;
  }


  private java.lang.String codiSiaNou;

  public java.lang.String getCodiSiaNou() {
    return this.codiSiaNou;
  }

  public void setCodiSiaNou(java.lang.String codiSiaNou) {
    this.codiSiaNou = codiSiaNou;
  }


  private java.util.List<java.lang.Long> estatIDSelect;

  public java.util.List<java.lang.Long> getEstatIDSelect() {
    return this.estatIDSelect;
  }

  public void setEstatIDSelect(java.util.List<java.lang.Long> estatIDSelect) {
    this.estatIDSelect = estatIDSelect;
  }


  private java.sql.Timestamp dataIniciDesde;

  public java.sql.Timestamp getDataIniciDesde() {
    return this.dataIniciDesde;
  }

  public void setDataIniciDesde(java.sql.Timestamp dataIniciDesde) {
    this.dataIniciDesde = dataIniciDesde;
  }


  private java.sql.Timestamp dataIniciFins;

  public java.sql.Timestamp getDataIniciFins() {
    return this.dataIniciFins;
  }

  public void setDataIniciFins(java.sql.Timestamp dataIniciFins) {
    this.dataIniciFins = dataIniciFins;
  }


  private java.sql.Timestamp dataFiDesde;

  public java.sql.Timestamp getDataFiDesde() {
    return this.dataFiDesde;
  }

  public void setDataFiDesde(java.sql.Timestamp dataFiDesde) {
    this.dataFiDesde = dataFiDesde;
  }


  private java.sql.Timestamp dataFiFins;

  public java.sql.Timestamp getDataFiFins() {
    return this.dataFiFins;
  }

  public void setDataFiFins(java.sql.Timestamp dataFiFins) {
    this.dataFiFins = dataFiFins;
  }


  private java.lang.String procedimentTipus;

  public java.lang.String getProcedimentTipus() {
    return this.procedimentTipus;
  }

  public void setProcedimentTipus(java.lang.String procedimentTipus) {
    this.procedimentTipus = procedimentTipus;
  }


  private java.lang.String notes;

  public java.lang.String getNotes() {
    return this.notes;
  }

  public void setNotes(java.lang.String notes) {
    this.notes = notes;
  }


  private java.lang.Long organIDDesde;

  public java.lang.Long getOrganIDDesde() {
    return this.organIDDesde;
  }

  public void setOrganIDDesde(java.lang.Long organIDDesde) {
    this.organIDDesde = organIDDesde;
  }


  private java.lang.Long organIDFins;

  public java.lang.Long getOrganIDFins() {
    return this.organIDFins;
  }

  public void setOrganIDFins(java.lang.Long organIDFins) {
    this.organIDFins = organIDFins;
  }


  private java.lang.String responsableProcNom;

  public java.lang.String getResponsableProcNom() {
    return this.responsableProcNom;
  }

  public void setResponsableProcNom(java.lang.String responsableProcNom) {
    this.responsableProcNom = responsableProcNom;
  }


  private java.lang.String responsableProceMail;

  public java.lang.String getResponsableProceMail() {
    return this.responsableProceMail;
  }

  public void setResponsableProceMail(java.lang.String responsableProceMail) {
    this.responsableProceMail = responsableProceMail;
  }


  private java.lang.String consentiment;

  public java.lang.String getConsentiment() {
    return this.consentiment;
  }

  public void setConsentiment(java.lang.String consentiment) {
    this.consentiment = consentiment;
  }


  private java.lang.String solicitantNom;

  public java.lang.String getSolicitantNom() {
    return this.solicitantNom;
  }

  public void setSolicitantNom(java.lang.String solicitantNom) {
    this.solicitantNom = solicitantNom;
  }


  private java.lang.String solicitantNif;

  public java.lang.String getSolicitantNif() {
    return this.solicitantNif;
  }

  public void setSolicitantNif(java.lang.String solicitantNif) {
    this.solicitantNif = solicitantNif;
  }


  private java.lang.String solicitantMail;

  public java.lang.String getSolicitantMail() {
    return this.solicitantMail;
  }

  public void setSolicitantMail(java.lang.String solicitantMail) {
    this.solicitantMail = solicitantMail;
  }


  private java.lang.String solicitantUsername;

  public java.lang.String getSolicitantUsername() {
    return this.solicitantUsername;
  }

  public void setSolicitantUsername(java.lang.String solicitantUsername) {
    this.solicitantUsername = solicitantUsername;
  }


  private java.util.List<java.lang.Long> estatModificacioSelect;

  public java.util.List<java.lang.Long> getEstatModificacioSelect() {
    return this.estatModificacioSelect;
  }

  public void setEstatModificacioSelect(java.util.List<java.lang.Long> estatModificacioSelect) {
    this.estatModificacioSelect = estatModificacioSelect;
  }


  private java.lang.String contactenom;

  public java.lang.String getContactenom() {
    return this.contactenom;
  }

  public void setContactenom(java.lang.String contactenom) {
    this.contactenom = contactenom;
  }


  private java.lang.String contactemail;

  public java.lang.String getContactemail() {
    return this.contactemail;
  }

  public void setContactemail(java.lang.String contactemail) {
    this.contactemail = contactemail;
  }


  private java.lang.Long contacteTitularIDDesde;

  public java.lang.Long getContacteTitularIDDesde() {
    return this.contacteTitularIDDesde;
  }

  public void setContacteTitularIDDesde(java.lang.Long contacteTitularIDDesde) {
    this.contacteTitularIDDesde = contacteTitularIDDesde;
  }


  private java.lang.Long contacteTitularIDFins;

  public java.lang.Long getContacteTitularIDFins() {
    return this.contacteTitularIDFins;
  }

  public void setContacteTitularIDFins(java.lang.Long contacteTitularIDFins) {
    this.contacteTitularIDFins = contacteTitularIDFins;
  }


  private java.lang.Long contacteSolicitantIDDesde;

  public java.lang.Long getContacteSolicitantIDDesde() {
    return this.contacteSolicitantIDDesde;
  }

  public void setContacteSolicitantIDDesde(java.lang.Long contacteSolicitantIDDesde) {
    this.contacteSolicitantIDDesde = contacteSolicitantIDDesde;
  }


  private java.lang.Long contacteSolicitantIDFins;

  public java.lang.Long getContacteSolicitantIDFins() {
    return this.contacteSolicitantIDFins;
  }

  public void setContacteSolicitantIDFins(java.lang.Long contacteSolicitantIDFins) {
    this.contacteSolicitantIDFins = contacteSolicitantIDFins;
  }


  private java.lang.Long contacteGestAutIDDesde;

  public java.lang.Long getContacteGestAutIDDesde() {
    return this.contacteGestAutIDDesde;
  }

  public void setContacteGestAutIDDesde(java.lang.Long contacteGestAutIDDesde) {
    this.contacteGestAutIDDesde = contacteGestAutIDDesde;
  }


  private java.lang.Long contacteGestAutIDFins;

  public java.lang.Long getContacteGestAutIDFins() {
    return this.contacteGestAutIDFins;
  }

  public void setContacteGestAutIDFins(java.lang.Long contacteGestAutIDFins) {
    this.contacteGestAutIDFins = contacteGestAutIDFins;
  }


  private java.lang.Long contacteAuditoriaIDDesde;

  public java.lang.Long getContacteAuditoriaIDDesde() {
    return this.contacteAuditoriaIDDesde;
  }

  public void setContacteAuditoriaIDDesde(java.lang.Long contacteAuditoriaIDDesde) {
    this.contacteAuditoriaIDDesde = contacteAuditoriaIDDesde;
  }


  private java.lang.Long contacteAuditoriaIDFins;

  public java.lang.Long getContacteAuditoriaIDFins() {
    return this.contacteAuditoriaIDFins;
  }

  public void setContacteAuditoriaIDFins(java.lang.Long contacteAuditoriaIDFins) {
    this.contacteAuditoriaIDFins = contacteAuditoriaIDFins;
  }


  private java.lang.Long contacteTecnicIDDesde;

  public java.lang.Long getContacteTecnicIDDesde() {
    return this.contacteTecnicIDDesde;
  }

  public void setContacteTecnicIDDesde(java.lang.Long contacteTecnicIDDesde) {
    this.contacteTecnicIDDesde = contacteTecnicIDDesde;
  }


  private java.lang.Long contacteTecnicIDFins;

  public java.lang.Long getContacteTecnicIDFins() {
    return this.contacteTecnicIDFins;
  }

  public void setContacteTecnicIDFins(java.lang.Long contacteTecnicIDFins) {
    this.contacteTecnicIDFins = contacteTecnicIDFins;
  }


  public ModificacioSolicitudFilterForm() {
  }
  
  public ModificacioSolicitudFilterForm(ModificacioSolicitudFilterForm __toClone) {
    super(__toClone);
    this.modsoliIDDesde = __toClone.modsoliIDDesde;
    this.modsoliIDFins = __toClone.modsoliIDFins;
    this.solicitudIDDesde = __toClone.solicitudIDDesde;
    this.solicitudIDFins = __toClone.solicitudIDFins;
    this.procedimentCodi = __toClone.procedimentCodi;
    this.procedimentNom = __toClone.procedimentNom;
    this.codiSiaNou = __toClone.codiSiaNou;
    this.estatIDSelect = __toClone.estatIDSelect;
    this.dataIniciDesde = __toClone.dataIniciDesde;
    this.dataIniciFins = __toClone.dataIniciFins;
    this.dataFiDesde = __toClone.dataFiDesde;
    this.dataFiFins = __toClone.dataFiFins;
    this.procedimentTipus = __toClone.procedimentTipus;
    this.notes = __toClone.notes;
    this.organIDDesde = __toClone.organIDDesde;
    this.organIDFins = __toClone.organIDFins;
    this.responsableProcNom = __toClone.responsableProcNom;
    this.responsableProceMail = __toClone.responsableProceMail;
    this.consentiment = __toClone.consentiment;
    this.solicitantNom = __toClone.solicitantNom;
    this.solicitantNif = __toClone.solicitantNif;
    this.solicitantMail = __toClone.solicitantMail;
    this.solicitantUsername = __toClone.solicitantUsername;
    this.estatModificacioSelect = __toClone.estatModificacioSelect;
    this.contactenom = __toClone.contactenom;
    this.contactemail = __toClone.contactemail;
    this.contacteTitularIDDesde = __toClone.contacteTitularIDDesde;
    this.contacteTitularIDFins = __toClone.contacteTitularIDFins;
    this.contacteSolicitantIDDesde = __toClone.contacteSolicitantIDDesde;
    this.contacteSolicitantIDFins = __toClone.contacteSolicitantIDFins;
    this.contacteGestAutIDDesde = __toClone.contacteGestAutIDDesde;
    this.contacteGestAutIDFins = __toClone.contacteGestAutIDFins;
    this.contacteAuditoriaIDDesde = __toClone.contacteAuditoriaIDDesde;
    this.contacteAuditoriaIDFins = __toClone.contacteAuditoriaIDFins;
    this.contacteTecnicIDDesde = __toClone.contacteTecnicIDDesde;
    this.contacteTecnicIDFins = __toClone.contacteTecnicIDFins;
    this.mapOfSolicitudForSolicitudID = __toClone.mapOfSolicitudForSolicitudID;
    this.mapOfValuesForEstatID = __toClone.mapOfValuesForEstatID;
    this.mapOfValuesForProcedimentTipus = __toClone.mapOfValuesForProcedimentTipus;
    this.mapOfOrganForOrganID = __toClone.mapOfOrganForOrganID;
    this.mapOfValuesForConsentiment = __toClone.mapOfValuesForConsentiment;
    this.mapOfValuesForEstatModificacio = __toClone.mapOfValuesForEstatModificacio;
    this.mapOfContacteForContacteTitularID = __toClone.mapOfContacteForContacteTitularID;
    this.mapOfContacteForContacteSolicitantID = __toClone.mapOfContacteForContacteSolicitantID;
    this.mapOfContacteForContacteGestAutID = __toClone.mapOfContacteForContacteGestAutID;
    this.mapOfContacteForContacteAuditoriaID = __toClone.mapOfContacteForContacteAuditoriaID;
    this.mapOfContacteForContacteTecnicID = __toClone.mapOfContacteForContacteTecnicID;
  }
  
  /* ========= UTILS ========== */

  @Override
  public List<Field<?>> getDefaultFilterByFields() {
    return new java.util.ArrayList<Field<?>>(Arrays.asList(new Field<?>[] {  }));
  }

  @Override
  public List<Field<?>> getDefaultGroupByFields() {
    return new java.util.ArrayList<Field<?>>(Arrays.asList(new Field<?>[] {  }));
  }


  protected OrderBy[] defaultOrderBy = null;


  public OrderBy[] getDefaultOrderBy() {
    return this.defaultOrderBy;
  }

  public void setDefaultOrderBy(OrderBy[] defOrderBy) {
    this.defaultOrderBy = defOrderBy;
  }

  @Override
  public String getTableModelName() {
    return _TABLE_MODEL;
  }

   // -----------------------
   // Maps de referencies.
   // -----------------------
  private Map<String, String> mapOfSolicitudForSolicitudID;

  public Map<String, String> getMapOfSolicitudForSolicitudID() {
    return this.mapOfSolicitudForSolicitudID;
  }

  public void setMapOfSolicitudForSolicitudID(Map<String, String> mapOfSolicitudForSolicitudID) {
    this.mapOfSolicitudForSolicitudID = mapOfSolicitudForSolicitudID;
  }



  private Map<String, String> mapOfValuesForEstatID;

  public Map<String, String> getMapOfValuesForEstatID() {
    return this.mapOfValuesForEstatID;
  }

  public void setMapOfValuesForEstatID(Map<String, String> mapOfValuesForEstatID) {
    this.mapOfValuesForEstatID = mapOfValuesForEstatID;
  }



  private Map<String, String> mapOfValuesForProcedimentTipus;

  public Map<String, String> getMapOfValuesForProcedimentTipus() {
    return this.mapOfValuesForProcedimentTipus;
  }

  public void setMapOfValuesForProcedimentTipus(Map<String, String> mapOfValuesForProcedimentTipus) {
    this.mapOfValuesForProcedimentTipus = mapOfValuesForProcedimentTipus;
  }



  private Map<String, String> mapOfOrganForOrganID;

  public Map<String, String> getMapOfOrganForOrganID() {
    return this.mapOfOrganForOrganID;
  }

  public void setMapOfOrganForOrganID(Map<String, String> mapOfOrganForOrganID) {
    this.mapOfOrganForOrganID = mapOfOrganForOrganID;
  }



  private Map<String, String> mapOfValuesForConsentiment;

  public Map<String, String> getMapOfValuesForConsentiment() {
    return this.mapOfValuesForConsentiment;
  }

  public void setMapOfValuesForConsentiment(Map<String, String> mapOfValuesForConsentiment) {
    this.mapOfValuesForConsentiment = mapOfValuesForConsentiment;
  }



  private Map<String, String> mapOfValuesForEstatModificacio;

  public Map<String, String> getMapOfValuesForEstatModificacio() {
    return this.mapOfValuesForEstatModificacio;
  }

  public void setMapOfValuesForEstatModificacio(Map<String, String> mapOfValuesForEstatModificacio) {
    this.mapOfValuesForEstatModificacio = mapOfValuesForEstatModificacio;
  }



  private Map<String, String> mapOfContacteForContacteTitularID;

  public Map<String, String> getMapOfContacteForContacteTitularID() {
    return this.mapOfContacteForContacteTitularID;
  }

  public void setMapOfContacteForContacteTitularID(Map<String, String> mapOfContacteForContacteTitularID) {
    this.mapOfContacteForContacteTitularID = mapOfContacteForContacteTitularID;
  }



  private Map<String, String> mapOfContacteForContacteSolicitantID;

  public Map<String, String> getMapOfContacteForContacteSolicitantID() {
    return this.mapOfContacteForContacteSolicitantID;
  }

  public void setMapOfContacteForContacteSolicitantID(Map<String, String> mapOfContacteForContacteSolicitantID) {
    this.mapOfContacteForContacteSolicitantID = mapOfContacteForContacteSolicitantID;
  }



  private Map<String, String> mapOfContacteForContacteGestAutID;

  public Map<String, String> getMapOfContacteForContacteGestAutID() {
    return this.mapOfContacteForContacteGestAutID;
  }

  public void setMapOfContacteForContacteGestAutID(Map<String, String> mapOfContacteForContacteGestAutID) {
    this.mapOfContacteForContacteGestAutID = mapOfContacteForContacteGestAutID;
  }



  private Map<String, String> mapOfContacteForContacteAuditoriaID;

  public Map<String, String> getMapOfContacteForContacteAuditoriaID() {
    return this.mapOfContacteForContacteAuditoriaID;
  }

  public void setMapOfContacteForContacteAuditoriaID(Map<String, String> mapOfContacteForContacteAuditoriaID) {
    this.mapOfContacteForContacteAuditoriaID = mapOfContacteForContacteAuditoriaID;
  }



  private Map<String, String> mapOfContacteForContacteTecnicID;

  public Map<String, String> getMapOfContacteForContacteTecnicID() {
    return this.mapOfContacteForContacteTecnicID;
  }

  public void setMapOfContacteForContacteTecnicID(Map<String, String> mapOfContacteForContacteTecnicID) {
    this.mapOfContacteForContacteTecnicID = mapOfContacteForContacteTecnicID;
  }




   // --------------------------------
   // Camps traduibles de referencies.
   // ---------------------------------
   public static final List<String> traduibles;

   static {
     traduibles = new java.util.ArrayList<String>();
   };

}
