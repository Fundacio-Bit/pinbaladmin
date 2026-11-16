package org.fundaciobit.pinbaladmin.logic.utils;

import java.io.File;
import java.io.FileOutputStream;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import org.apache.log4j.Logger;
import org.fundaciobit.apisib.apifirmaasyncsimple.v2.ApiFirmaAsyncSimple;
import org.fundaciobit.apisib.apifirmaasyncsimple.v2.beans.FirmaAsyncSimpleExternalSigner;
import org.fundaciobit.apisib.apifirmaasyncsimple.v2.beans.FirmaAsyncSimpleFile;
import org.fundaciobit.apisib.apifirmaasyncsimple.v2.beans.FirmaAsyncSimpleReviser;
import org.fundaciobit.apisib.apifirmaasyncsimple.v2.beans.FirmaAsyncSimpleSignature;
import org.fundaciobit.apisib.apifirmaasyncsimple.v2.beans.FirmaAsyncSimpleSignatureBlock;
import org.fundaciobit.apisib.apifirmaasyncsimple.v2.beans.FirmaAsyncSimpleSignatureRequestInfo;
import org.fundaciobit.apisib.apifirmaasyncsimple.v2.beans.FirmaAsyncSimpleSignedFile;
import org.fundaciobit.apisib.apifirmaasyncsimple.v2.beans.FirmaAsyncSimpleSigner;
import org.fundaciobit.apisib.apifirmaasyncsimple.v2.jersey.ApiFirmaAsyncSimpleJersey;
import org.fundaciobit.apisib.apiflowtemplatesimple.v1.ApiFlowTemplateSimple;
import org.fundaciobit.apisib.apiflowtemplatesimple.v1.jersey.ApiFlowTemplateSimpleJersey;
import org.fundaciobit.genapp.common.filesystem.FileSystemManager;
import org.fundaciobit.genapp.common.i18n.I18NException;
import org.fundaciobit.pinbaladmin.commons.utils.Configuracio;
import org.fundaciobit.pinbaladmin.commons.utils.Constants;
import org.fundaciobit.pinbaladmin.ejb.FitxerService;
import org.fundaciobit.pinbaladmin.logic.dto.ContactePortaFIB;
import org.fundaciobit.pinbaladmin.logic.utils.PinbalAdminPluginsManager.TipusPluginUserInfo;
import org.fundaciobit.pinbaladmin.model.entity.Contacte;
import org.fundaciobit.pinbaladmin.model.entity.Fitxer;
import org.fundaciobit.pluginsib.core.v3.utils.FileUtils;
import org.fundaciobit.pluginsib.userinformation.IUserInformationPlugin;
import org.fundaciobit.pluginsib.userinformation.RolesInfo;
import org.fundaciobit.pluginsib.userinformation.UserInfo;

public class PortafibUtils {
    
    
    public static final Logger log = Logger.getLogger(PortafibUtils.class); 
    

    public static final String ROL_USUARI_TIPUS_I = "usuari-tipus-I";
    
    public static final String ROL_USUARI_PORTAFIB = "PFI_USER";

    public static ApiFirmaAsyncSimple getApiFirmaAsyncSimple() throws I18NException {

        String host = Configuracio.getPortafibGatewayV2();
        String username = Configuracio.getPortafibUsername();
        String password = Configuracio.getPortafibPassword();

        ApiFirmaAsyncSimpleJersey api;

        try {
            new URL(host);
            api = new ApiFirmaAsyncSimpleJersey(host, username, password);

        } catch (MalformedURLException urle) {
            String errorMsg = "Error a la URL de conexió amb PortaFIB. Revisar la URL de la propietat "
                    + Constants.PINBALADMIN_PROPERTY_BASE + "portafib.apifirmaasync.url" + " de l'arxiu: "
                    + Constants.PINBALADMIN_PROPERTY_BASE + "system.properties.";

            throw new I18NException(errorMsg + "   -   " + urle.getMessage());
        } catch (Exception e) {
            throw new I18NException("error.portafib.conexio.api",
                    Constants.PINBALADMIN_PROPERTY_BASE + "system.properties.", e.getMessage());
        }

        // api.setConnectionTimeoutMs(20000); // 20 segons
        // api.setReadTimeoutMs(20000); // 20 segons

        return api;
    }

    public static ApiFlowTemplateSimple getApiFlowTemplateSimple() {

        String url = Configuracio.getPortaFIBApiFlowUrl();
        String username = Configuracio.getPortaFIBApiFlowUsername();
        String password = Configuracio.getPortaFIBApiFlowPassword();
        // log.info(" Connectant amb " + url + " emprant l'usuari " + username);

        return new ApiFlowTemplateSimpleJersey(url, username, password);

    }

    public static FirmaAsyncSimpleSignedFile getFitxerSignat(long portafibID) throws I18NException {
        String languageUI = "ca";

        FirmaAsyncSimpleSignatureRequestInfo rinfo = null;
        rinfo = new FirmaAsyncSimpleSignatureRequestInfo(portafibID, languageUI);

        ApiFirmaAsyncSimple api;
        FirmaAsyncSimpleSignedFile fitxerSignat = null;
        try {
            api = getApiFirmaAsyncSimple();
            fitxerSignat = api.getSignedFileOfSignatureRequest(rinfo);
        } catch (Throwable t) {
            throw new I18NException("error.portafib.fitxersignat", String.valueOf(portafibID), t.getMessage());
        }

        return fitxerSignat;
    }

    public static long guardarFitxer(FirmaAsyncSimpleSignedFile firma, FitxerService fitxerEjb) throws I18NException {

        // Guarda fitxer signat a FileSystemManager i a la BD. Retorna el ID del fitxer
        String nom = firma.getSignedFile().getNom();
        String mime = firma.getSignedFile().getMime();
        byte[] data = firma.getSignedFile().getData();

        Fitxer fdb = fitxerEjb.create(nom, data.length, mime, null);

        Long fitxerID = fdb.getFitxerID();

        try {
            File fitxersignat = FileSystemManager.getFile(fitxerID);
            FileOutputStream fos = new FileOutputStream(fitxersignat);
            fos.write(data);
            fos.flush();
            fos.close();

        } catch (Throwable t) {
            throw new I18NException("error.fitxer.guardar.fsm", String.valueOf(fitxerID), t.getMessage());
        }

        return fitxerID;
    }

//    public static FirmaAsyncSimpleSigner getPersonToSignFromNif(String nif) {
//
//        //Volem confirmar que l'usuari amb nif està a portafib, i que es el mateix email, sino ho es, crear-lo com a extern.
//        FirmaAsyncSimpleSigner personToSign;
//
//        personToSign = new FirmaAsyncSimpleSigner();
//
//        personToSign.setAdministrationID(nif);
//
//        return personToSign;
//
//    }

//    public static FirmaAsyncSimpleSigner getPersonToSignFromContacte(Contacte contacte) {
//
//        //Volem confirmar que l'usuari amb nif està a portafib, i que es el mateix email, sino ho es, crear-lo com a extern.
//        FirmaAsyncSimpleSigner personToSign;
//
//        personToSign = new FirmaAsyncSimpleSigner();
//
//        try {
//            IUserInformationPlugin pluginUserInfo = PinbalAdminPluginsManager.getUserInformationPluginInstance(false,
//                    TipusPluginUserInfo.LDAP);
//
//            UserInfo usuari = pluginUserInfo.getUserInfoByAdministrationID(contacte.getNif());
//
//            System.out.println("Usuari recuperat de PortaFIB: " + "\nNom: " + contacte.getNombrecompleto() + "\nNIF: " + contacte.getNif() + "\nEmail: " + contacte.getMail());
//            
//            if (usuari != null) {
//
//                String emailUI = usuari.getEmail();
//                if (emailUI != null && emailUI.equals(contacte.getMail())) {
//
//                    RolesInfo rols = pluginUserInfo.getRolesByUsername(usuari.getUsername());
//                    // rols.getRoles() array to list y comparar si te rol "PFI_USER";
//
//                    boolean isPortaFIBUser = false;
//                    for (String rol : rols.getRoles()) {
//                        System.out.println("ROL de l'usuari: " + rol);
//                        if (rol.equals(ROL_USUARI_PORTAFIB) || rol.equals(ROL_USUARI_TIPUS_I)) {
//                            isPortaFIBUser = true;
//                            break;
//                        }
//                    }
//
//                    if (isPortaFIBUser) {
//                        personToSign.setAdministrationID(contacte.getNif());
//                        return personToSign;
//                    } else {
//                        // L'usuari existeix pero no te rol de PortaFIB User.
//                    }
//                } else {
//                    // L'usuari existeix pero es un altre email.
//                }
//            } else {
//                //No existeix l'usuari, crear-lo com a extern.
//            }
//
//            //Si arriba aqui, cream usuari extern.
//            log.info("Creant usuari extern a PortaFIB: \n" + contacte.getNif() + ",\n " + contacte.getNom()
//                    + " " + contacte.getLlinatge1() + " " + contacte.getLlinatge2() + ",\n " + contacte.getMail());
//
//            String nif = contacte.getNif();
//            String name = contacte.getNom();
//            String surnames = contacte.getLlinatge1();
//            String email = contacte.getMail();
//            String lang = "ca";
//            int securityLevel = FirmaAsyncSimpleExternalSigner.SECURITY_LEVEL_TOKEN;
//
//            log.info("Dades per a l'extern: \nNIF: " + nif + "\nNom: " + name + "\nCognoms: " + surnames
//                    + "\nEmail: " + email + "\nLang: " + lang + "\nSecurityLevel: " + securityLevel);
//
//            FirmaAsyncSimpleExternalSigner externalSigner = new FirmaAsyncSimpleExternalSigner(nif, name, surnames,
//                    email, lang, securityLevel);
//
//            personToSign.setExternalSigner(externalSigner);
//            return personToSign;
//
//        } catch (I18NException e) {
//            // TODO Auto-generated catch block
//            e.printStackTrace();
//        } catch (Exception e) {
//            // TODO Auto-generated catch block
//            e.printStackTrace();
//        }
//
//        return null;
//
//    }

    public static FirmaAsyncSimpleSignatureBlock[] convertContacteToSignatureBlock(List<ContactePortaFIB> destinataris)
            throws I18NException {

        //De moment, nomes enviam firma a un contacte, per tant nomes hi ha un bloc amb un sol firmant.
        ContactePortaFIB[][] contactes = new ContactePortaFIB[][] { destinataris.toArray(new ContactePortaFIB[destinataris.size()]) };

        FirmaAsyncSimpleSignatureBlock[] signatureBlocks = new FirmaAsyncSimpleSignatureBlock[contactes.length];

        for (int i = 0; i < contactes.length; i++) {
            ContactePortaFIB[] contactesBloc = contactes[i];
            if (contactesBloc == null || contactesBloc.length == 0) {
                throw new I18NException("error.contactedestinatari.destinatarios", String.valueOf(i));
            }
            System.out.println("BLOC[" + i + "] => Contactes = " + Arrays.toString(contactesBloc));
            List<FirmaAsyncSimpleSignature> signers = new ArrayList<FirmaAsyncSimpleSignature>();
            for (int j = 0; j < contactesBloc.length; j++) {

                ContactePortaFIB contacteDestinatari = contactesBloc[j];
                
                //Si l'hem d'enviar com extern, cream l'usuari extern amb dades del contacte, sino, cercam l'usuari amb el nif del contacte.
                FirmaAsyncSimpleSigner personToSign;
                if (contacteDestinatari.isEnviarComUsuariExtern()) {
//                    personToSign =  getPersonToSignFromContacte(contacteDestinatari.getContacte());
                    personToSign = getExternalPersonToSign(contacteDestinatari.getContacte());
                    
                } else {
//                    personToSign = getPersonToSignFromNif(contacteDestinatari.getContacte().getNif());
					personToSign = getInternalPersonToSign(contacteDestinatari.getContacte().getNif());
                }
                
                boolean required = true;
                String reason = null; // Usar la de la Petició

                // Revisors
                int minNumOfRevisers = 0;
                List<FirmaAsyncSimpleReviser> revisers = null;

                signers.add(new FirmaAsyncSimpleSignature(personToSign, required, reason, minNumOfRevisers, revisers));

            }

            int minimumNumberOfSignaturesRequired = signers.size();
            signatureBlocks[i] = new FirmaAsyncSimpleSignatureBlock(minimumNumberOfSignaturesRequired, signers);
        }

        return signatureBlocks;
    }

    public static FirmaAsyncSimpleSignatureBlock[] convertNifToSignatureBlocks(String nifDestinatari)
            throws I18NException {
        FirmaAsyncSimpleSignatureBlock[] signatureBlocks = null;

        String[][] destinataris = new String[][] { { nifDestinatari } };

        if (destinataris == null || destinataris.length == 0) {
            throw new I18NException("error.nifdestinatari.undefined.property", "nifsDestinataris", "test.properties");
        }

        signatureBlocks = new FirmaAsyncSimpleSignatureBlock[destinataris.length];

        for (int i = 0; i < destinataris.length; i++) {
            String[] destinatarisBloc = destinataris[i];
            if (destinatarisBloc == null || destinatarisBloc.length == 0) {
                throw new I18NException("error.nifdestinatari.destinatarios", String.valueOf(i));
            }
            System.out.println("BLOC[" + i + "] => Destinataris = " + Arrays.toString(destinatarisBloc));
            List<FirmaAsyncSimpleSignature> signers = new ArrayList<FirmaAsyncSimpleSignature>();
            for (int j = 0; j < destinatarisBloc.length; j++) {

                String nif = destinatarisBloc[j].trim();

                if (nif.trim().length() == 0) {
                    throw new I18NException("error.nifdestinatari.destinatario", String.valueOf(i), String.valueOf(j));
                }

                FirmaAsyncSimpleSigner personToSign;

                personToSign = new FirmaAsyncSimpleSigner();
                personToSign.setAdministrationID(nif);

                boolean required = true;
                String reason = null; // Usar la de la Petició

                // Revisors
                int minimumNumberOfRevisers;
                List<FirmaAsyncSimpleReviser> revisers;

                minimumNumberOfRevisers = 0;
                revisers = null;

                signers.add(new FirmaAsyncSimpleSignature(personToSign, required, reason, minimumNumberOfRevisers,
                        revisers));

            }

            int minimumNumberOfSignaturesRequired = signers.size();
            signatureBlocks[i] = new FirmaAsyncSimpleSignatureBlock(minimumNumberOfSignaturesRequired, signers);

        }
        return signatureBlocks;
    }

    public static FirmaAsyncSimpleFile getPortaFIBFileFromFitxerID(Long fitxerID, FitxerService fitxerEjb)
            throws I18NException {
        File file = FileSystemManager.getFile(fitxerID);
        Fitxer fitxer = fitxerEjb.findByPrimaryKey(fitxerID);

        if (!file.exists()) {
            throw new I18NException("error.fitxer.noexist", file.getAbsolutePath());
        }

        byte[] data;
        try {
            data = FileUtils.readFromFile(file);
        } catch (Throwable t) {
            throw new I18NException("error.fitxer.cantread", file.getAbsolutePath(), t.getMessage());
        }

        FirmaAsyncSimpleFile portafibFile = new FirmaAsyncSimpleFile(fitxer.getNom(), fitxer.getMime(), data);
        return portafibFile;
    }
    
    
	public static FirmaAsyncSimpleSigner getExternalPersonToSign(Contacte contacte) throws I18NException {
		// Creem usuari extern amb dades del contacte.
		String nif = contacte.getNif();
		String name = contacte.getNom();
		String surnames = contacte.getLlinatge1() + " " + contacte.getLlinatge2();
		String email = contacte.getMail();
		String lang = "ca";
		int securityLevel = FirmaAsyncSimpleExternalSigner.SECURITY_LEVEL_TOKEN;

		log.info("Creant usuari extern a PortaFIB: \nNIF: " + nif + "\nNom: " + name + "\nCognoms: " + surnames
				+ "\nEmail: " + email + "\nLang: " + lang + "\nSecurityLevel: " + securityLevel);
		
		FirmaAsyncSimpleExternalSigner externalSigner = new FirmaAsyncSimpleExternalSigner(nif, name, surnames, email,
				lang, securityLevel);

		FirmaAsyncSimpleSigner personToSign = new FirmaAsyncSimpleSigner();
		personToSign.setExternalSigner(externalSigner);
		return personToSign;
    }
    
	public static FirmaAsyncSimpleSigner getInternalPersonToSign(String nif) throws I18NException {
		// Un usuari intern te usuari a portafib i rol correcte. Per tant, cercam
		// l'usuari i si trobam el rol, el retornam.

		// Si no el trobam, es un error, no enviam com extern si s'ha d'enviar com
		// intern.

		FirmaAsyncSimpleSigner personToSign;
		personToSign = new FirmaAsyncSimpleSigner();

		try {
			TipusPluginUserInfo tipusPlugin = TipusPluginUserInfo.SOFFID;
			
			log.info("Cercant usuari intern a PortaFIB amb NIF: " + nif + ". Plugin UserInfo: " + tipusPlugin);
			IUserInformationPlugin pluginUserInfo = PinbalAdminPluginsManager.getUserInformationPluginInstance(false,
					tipusPlugin);

			UserInfo usuari = pluginUserInfo.getUserInfoByAdministrationID(nif);

			if (usuari != null) {

				System.out.println("Usuari recuperat de PortaFIB: " + "\nNom: " + usuari.getFullName() + "\nNIF: "
						+ usuari.getAdministrationID() + "\nUsername: " + usuari.getUsername());

				RolesInfo rols = pluginUserInfo.getRolesByUsername(usuari.getUsername());

				boolean isPortaFIBUser = false;
				for (String rol : rols.getRoles()) {
					System.out.println("ROL de l'usuari: " + rol);
					if (rol.equals(ROL_USUARI_PORTAFIB) || rol.equals(ROL_USUARI_TIPUS_I)) {
						isPortaFIBUser = true;
						break;
					}
				}

				if (isPortaFIBUser) {
					personToSign.setAdministrationID(usuari.getAdministrationID());
					return personToSign;
				} else {
					// L'usuari existeix pero no te rol de PortaFIB User.
//					log.error("L'usuari amb NIF " + contacte.getNif() + " no té rol de PortaFIB User.");
//					throw new I18NException("error.portafib.usuariintern.norol", contacte.getNif(), contacte.getNombrecompleto());

					String errorMsg = "L'usuari amb NIF " + nif + " no té rol de PortaFIB User.";
					log.error(errorMsg);
					throw new I18NException(errorMsg);
				}
			} else {
				// No existeix l'usuari, crear-lo com a extern.
//				log.error("L'usuari amb NIF " + contacte.getNif() + " no existeix a PortaFIB.");
//				throw new I18NException("error.portafib.usuariintern.nouser", contacte.getNif(), contacte.getNombrecompleto());

				String errorMsg = "L'usuari amb NIF " + nif + " no existeix a PortaFIB.";
				log.error(errorMsg);
				throw new I18NException(errorMsg);
			}

		} catch (Exception e) {
			// TODO Auto-generated catch block
//			log.error("Error al cercar usuari intern a PortaFIB: " + contacte.getNif() + " - " + contacte.getNombrecompleto() + ". " + e.getMessage(), e);
//			throw new I18NException("error.portafib.usuariintern", contacte.getNif(), contacte.getNombrecompleto(), e.getMessage());

			String errorMsg = "Error al cercar usuari intern a PortaFIB amb NIF " + nif + ". " + e.getMessage();
			log.error(errorMsg, e);
			throw new I18NException(errorMsg);
		}
	}

}
