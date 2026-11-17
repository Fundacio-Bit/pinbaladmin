
package org.fundaciobit.pinbaladmin.persistence;
import org.fundaciobit.pinbaladmin.model.entity.*;
import javax.persistence.Table;
import javax.persistence.Column;
import java.util.HashSet;
import javax.persistence.Entity;
import javax.persistence.GenerationType;
import javax.persistence.Index;
import javax.persistence.GeneratedValue;
import javax.persistence.SequenceGenerator;
import javax.persistence.FetchType;
import javax.persistence.OneToMany;
import java.util.Set;
import javax.persistence.Id;


@Entity(name = "ContacteJPA")
@Table(name = "pad_contacte" , indexes = { 
        @Index(name="pad_contacte_pk_i", columnList = "contacteid")})
@SequenceGenerator(name="CONTACTE_SEQ", sequenceName="pad_contacte_seq", allocationSize=1, initialValue=1000)
@javax.xml.bind.annotation.XmlRootElement
public class ContacteJPA implements Contacte {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator="CONTACTE_SEQ")
    @Column(name="contacteid",nullable = false,length = 19)
    long ContacteID;

    @Column(name="nif",length = 30)
    java.lang.String nif;

    @Column(name="nom",length = 60)
    java.lang.String nom;

    @Column(name="llinatge1",length = 60)
    java.lang.String llinatge1;

    @Column(name="llinatge2",length = 60)
    java.lang.String llinatge2;

    @Column(name="carrec",length = 120)
    java.lang.String carrec;

    @Column(name="telefon",length = 12)
    java.lang.String telefon;

    @Column(name="mail",length = 120)
    java.lang.String mail;

    @Column(name="username",length = 200)
    java.lang.String username;

    @Column(name="nombrecompleto",length = 500)
    java.lang.String nombrecompleto;



  /** Constructor Buit */
  public ContacteJPA() {
  }

  /** Constructor amb tots els camps  */
  public ContacteJPA(long ContacteID , java.lang.String nif , java.lang.String nom , java.lang.String llinatge1 , java.lang.String llinatge2 , java.lang.String carrec , java.lang.String telefon , java.lang.String mail , java.lang.String username , java.lang.String nombrecompleto) {
    this.ContacteID=ContacteID;
    this.nif=nif;
    this.nom=nom;
    this.llinatge1=llinatge1;
    this.llinatge2=llinatge2;
    this.carrec=carrec;
    this.telefon=telefon;
    this.mail=mail;
    this.username=username;
    this.nombrecompleto=nombrecompleto;
}
  /** Constructor sense valors autoincrementals */
  public ContacteJPA(java.lang.String nif , java.lang.String nom , java.lang.String llinatge1 , java.lang.String llinatge2 , java.lang.String carrec , java.lang.String telefon , java.lang.String mail , java.lang.String username , java.lang.String nombrecompleto) {
    this.nif=nif;
    this.nom=nom;
    this.llinatge1=llinatge1;
    this.llinatge2=llinatge2;
    this.carrec=carrec;
    this.telefon=telefon;
    this.mail=mail;
    this.username=username;
    this.nombrecompleto=nombrecompleto;
}
  /** Constructor dels valors Not Null */
  public ContacteJPA(long ContacteID) {
    this.ContacteID=ContacteID;
}
  public ContacteJPA(Contacte __bean) {
    this.setContacteID(__bean.getContacteID());
    this.setNif(__bean.getNif());
    this.setNom(__bean.getNom());
    this.setLlinatge1(__bean.getLlinatge1());
    this.setLlinatge2(__bean.getLlinatge2());
    this.setCarrec(__bean.getCarrec());
    this.setTelefon(__bean.getTelefon());
    this.setMail(__bean.getMail());
    this.setUsername(__bean.getUsername());
    this.setNombrecompleto(__bean.getNombrecompleto());
	}

	public long getContacteID() {
		return(ContacteID);
	};
	public void setContacteID(long _ContacteID_) {
		this.ContacteID = _ContacteID_;
	};

	public java.lang.String getNif() {
		return(nif);
	};
	public void setNif(java.lang.String _nif_) {
		this.nif = _nif_;
	};

	public java.lang.String getNom() {
		return(nom);
	};
	public void setNom(java.lang.String _nom_) {
		this.nom = _nom_;
	};

	public java.lang.String getLlinatge1() {
		return(llinatge1);
	};
	public void setLlinatge1(java.lang.String _llinatge1_) {
		this.llinatge1 = _llinatge1_;
	};

	public java.lang.String getLlinatge2() {
		return(llinatge2);
	};
	public void setLlinatge2(java.lang.String _llinatge2_) {
		this.llinatge2 = _llinatge2_;
	};

	public java.lang.String getCarrec() {
		return(carrec);
	};
	public void setCarrec(java.lang.String _carrec_) {
		this.carrec = _carrec_;
	};

	public java.lang.String getTelefon() {
		return(telefon);
	};
	public void setTelefon(java.lang.String _telefon_) {
		this.telefon = _telefon_;
	};

	public java.lang.String getMail() {
		return(mail);
	};
	public void setMail(java.lang.String _mail_) {
		this.mail = _mail_;
	};

	public java.lang.String getUsername() {
		return(username);
	};
	public void setUsername(java.lang.String _username_) {
		this.username = _username_;
	};

	public java.lang.String getNombrecompleto() {
		return(nombrecompleto);
	};
	public void setNombrecompleto(java.lang.String _nombrecompleto_) {
		this.nombrecompleto = _nombrecompleto_;
	};



    @Override
    public boolean equals(Object __obj) {
        boolean __result;
        if (__obj != null && __obj instanceof Contacte) {
            Contacte __instance = (Contacte)__obj;
            __result = true;
            __result = __result && (this.getContacteID() == __instance.getContacteID()) ;
        } else {
            __result = false;
        }
        return __result;
    }

// EXP  Field:contacteauditoriaid | Table: pad_mod_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteAuditoriaID")
    private Set<ModificacioSolicitudJPA> modificacioSolicitud_contacteauditoriaids = new HashSet<ModificacioSolicitudJPA>(0);
    public  Set<ModificacioSolicitudJPA> getModificacioSolicitud_contacteauditoriaids() {
    return this.modificacioSolicitud_contacteauditoriaids;
  }

    public void setModificacioSolicitud_contacteauditoriaids(Set<ModificacioSolicitudJPA> modificacioSolicitud_contacteauditoriaids) {
      this.modificacioSolicitud_contacteauditoriaids = modificacioSolicitud_contacteauditoriaids;
    }


// EXP  Field:contactegestautid | Table: pad_mod_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteGestAutID")
    private Set<ModificacioSolicitudJPA> modificacioSolicitud_contactegestautids = new HashSet<ModificacioSolicitudJPA>(0);
    public  Set<ModificacioSolicitudJPA> getModificacioSolicitud_contactegestautids() {
    return this.modificacioSolicitud_contactegestautids;
  }

    public void setModificacioSolicitud_contactegestautids(Set<ModificacioSolicitudJPA> modificacioSolicitud_contactegestautids) {
      this.modificacioSolicitud_contactegestautids = modificacioSolicitud_contactegestautids;
    }


// EXP  Field:contactesolicitantid | Table: pad_mod_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteSolicitantID")
    private Set<ModificacioSolicitudJPA> modificacioSolicitud_contactesolicitantids = new HashSet<ModificacioSolicitudJPA>(0);
    public  Set<ModificacioSolicitudJPA> getModificacioSolicitud_contactesolicitantids() {
    return this.modificacioSolicitud_contactesolicitantids;
  }

    public void setModificacioSolicitud_contactesolicitantids(Set<ModificacioSolicitudJPA> modificacioSolicitud_contactesolicitantids) {
      this.modificacioSolicitud_contactesolicitantids = modificacioSolicitud_contactesolicitantids;
    }


// EXP  Field:contactetecnicid | Table: pad_mod_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteTecnicID")
    private Set<ModificacioSolicitudJPA> modificacioSolicitud_contactetecnicids = new HashSet<ModificacioSolicitudJPA>(0);
    public  Set<ModificacioSolicitudJPA> getModificacioSolicitud_contactetecnicids() {
    return this.modificacioSolicitud_contactetecnicids;
  }

    public void setModificacioSolicitud_contactetecnicids(Set<ModificacioSolicitudJPA> modificacioSolicitud_contactetecnicids) {
      this.modificacioSolicitud_contactetecnicids = modificacioSolicitud_contactetecnicids;
    }


// EXP  Field:contactetitularid | Table: pad_mod_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteTitularID")
    private Set<ModificacioSolicitudJPA> modificacioSolicitud_contactetitularids = new HashSet<ModificacioSolicitudJPA>(0);
    public  Set<ModificacioSolicitudJPA> getModificacioSolicitud_contactetitularids() {
    return this.modificacioSolicitud_contactetitularids;
  }

    public void setModificacioSolicitud_contactetitularids(Set<ModificacioSolicitudJPA> modificacioSolicitud_contactetitularids) {
      this.modificacioSolicitud_contactetitularids = modificacioSolicitud_contactetitularids;
    }


// EXP  Field:contacteauditoriaid | Table: pad_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteAuditoriaID")
    private Set<SolicitudJPA> solicitud_contacteauditoriaids = new HashSet<SolicitudJPA>(0);
    public  Set<SolicitudJPA> getSolicitud_contacteauditoriaids() {
    return this.solicitud_contacteauditoriaids;
  }

    public void setSolicitud_contacteauditoriaids(Set<SolicitudJPA> solicitud_contacteauditoriaids) {
      this.solicitud_contacteauditoriaids = solicitud_contacteauditoriaids;
    }


// EXP  Field:contactegestautid | Table: pad_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteGestAutID")
    private Set<SolicitudJPA> solicitud_contactegestautids = new HashSet<SolicitudJPA>(0);
    public  Set<SolicitudJPA> getSolicitud_contactegestautids() {
    return this.solicitud_contactegestautids;
  }

    public void setSolicitud_contactegestautids(Set<SolicitudJPA> solicitud_contactegestautids) {
      this.solicitud_contactegestautids = solicitud_contactegestautids;
    }


// EXP  Field:contactepersonaid | Table: pad_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contactePersonaID")
    private Set<SolicitudJPA> solicitud_contactepersonaids = new HashSet<SolicitudJPA>(0);
    public  Set<SolicitudJPA> getSolicitud_contactepersonaids() {
    return this.solicitud_contactepersonaids;
  }

    public void setSolicitud_contactepersonaids(Set<SolicitudJPA> solicitud_contactepersonaids) {
      this.solicitud_contactepersonaids = solicitud_contactepersonaids;
    }


// EXP  Field:contacteresponsableid | Table: pad_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteResponsableID")
    private Set<SolicitudJPA> solicitud_contacteresponsableids = new HashSet<SolicitudJPA>(0);
    public  Set<SolicitudJPA> getSolicitud_contacteresponsableids() {
    return this.solicitud_contacteresponsableids;
  }

    public void setSolicitud_contacteresponsableids(Set<SolicitudJPA> solicitud_contacteresponsableids) {
      this.solicitud_contacteresponsableids = solicitud_contacteresponsableids;
    }


// EXP  Field:contactesolicitantid | Table: pad_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteSolicitantID")
    private Set<SolicitudJPA> solicitud_contactesolicitantids = new HashSet<SolicitudJPA>(0);
    public  Set<SolicitudJPA> getSolicitud_contactesolicitantids() {
    return this.solicitud_contactesolicitantids;
  }

    public void setSolicitud_contactesolicitantids(Set<SolicitudJPA> solicitud_contactesolicitantids) {
      this.solicitud_contactesolicitantids = solicitud_contactesolicitantids;
    }


// EXP  Field:contactetecnicid | Table: pad_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteTecnicID")
    private Set<SolicitudJPA> solicitud_contactetecnicids = new HashSet<SolicitudJPA>(0);
    public  Set<SolicitudJPA> getSolicitud_contactetecnicids() {
    return this.solicitud_contactetecnicids;
  }

    public void setSolicitud_contactetecnicids(Set<SolicitudJPA> solicitud_contactetecnicids) {
      this.solicitud_contactetecnicids = solicitud_contactetecnicids;
    }


// EXP  Field:contactetitularid | Table: pad_solicitud | Type: 0  

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "contacteTitularID")
    private Set<SolicitudJPA> solicitud_contactetitularids = new HashSet<SolicitudJPA>(0);
    public  Set<SolicitudJPA> getSolicitud_contactetitularids() {
    return this.solicitud_contactetitularids;
  }

    public void setSolicitud_contactetitularids(Set<SolicitudJPA> solicitud_contactetitularids) {
      this.solicitud_contactetitularids = solicitud_contactetitularids;
    }



 // ---------------  STATIC METHODS ------------------
  public static ContacteJPA toJPA(Contacte __bean) {
    if (__bean == null) { return null;}
    ContacteJPA __tmp = new ContacteJPA();
    __tmp.setContacteID(__bean.getContacteID());
    __tmp.setNif(__bean.getNif());
    __tmp.setNom(__bean.getNom());
    __tmp.setLlinatge1(__bean.getLlinatge1());
    __tmp.setLlinatge2(__bean.getLlinatge2());
    __tmp.setCarrec(__bean.getCarrec());
    __tmp.setTelefon(__bean.getTelefon());
    __tmp.setMail(__bean.getMail());
    __tmp.setUsername(__bean.getUsername());
    __tmp.setNombrecompleto(__bean.getNombrecompleto());
		return __tmp;
	}


  public static ContacteJPA copyJPA(ContacteJPA __jpa) {
    return copyJPA(__jpa,new java.util.HashMap<Object,Object>(), null);
  }

  static java.util.Set<ContacteJPA> copyJPA(java.util.Set<ContacteJPA> __jpaSet,
    java.util.Map<Object,Object> __alreadyCopied, String origenJPA) {
    if (__jpaSet == null) { return null; }
    java.util.Set<ContacteJPA> __tmpSet = (java.util.Set<ContacteJPA>) __alreadyCopied.get(__jpaSet);
    if (__tmpSet != null) { return __tmpSet; };
    __tmpSet = new java.util.HashSet<ContacteJPA>(__jpaSet.size());
    __alreadyCopied.put(__jpaSet, __tmpSet);
    for (ContacteJPA __jpa : __jpaSet) {
      __tmpSet.add(copyJPA(__jpa, __alreadyCopied, origenJPA));
    }
    return __tmpSet;
  }

  static ContacteJPA copyJPA(ContacteJPA __jpa,
    java.util.Map<Object,Object> __alreadyCopied, String origenJPA) {
    if (__jpa == null) { return null; }
    ContacteJPA __tmp = (ContacteJPA) __alreadyCopied.get(__jpa);
    if (__tmp != null) { return __tmp; };
    __tmp = toJPA(__jpa);
    __alreadyCopied.put(__jpa, __tmp);
    // Copia de beans complexes (EXP)
    if(!"ModificacioSolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.modificacioSolicitud_contacteauditoriaids) || org.hibernate.Hibernate.isInitialized(__jpa.getModificacioSolicitud_contacteauditoriaids())) ) {
      __tmp.setModificacioSolicitud_contacteauditoriaids(ModificacioSolicitudJPA.copyJPA(__jpa.getModificacioSolicitud_contacteauditoriaids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"ModificacioSolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.modificacioSolicitud_contactegestautids) || org.hibernate.Hibernate.isInitialized(__jpa.getModificacioSolicitud_contactegestautids())) ) {
      __tmp.setModificacioSolicitud_contactegestautids(ModificacioSolicitudJPA.copyJPA(__jpa.getModificacioSolicitud_contactegestautids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"ModificacioSolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.modificacioSolicitud_contactetecnicids) || org.hibernate.Hibernate.isInitialized(__jpa.getModificacioSolicitud_contactetecnicids())) ) {
      __tmp.setModificacioSolicitud_contactetecnicids(ModificacioSolicitudJPA.copyJPA(__jpa.getModificacioSolicitud_contactetecnicids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"ModificacioSolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.modificacioSolicitud_contactesolicitantids) || org.hibernate.Hibernate.isInitialized(__jpa.getModificacioSolicitud_contactesolicitantids())) ) {
      __tmp.setModificacioSolicitud_contactesolicitantids(ModificacioSolicitudJPA.copyJPA(__jpa.getModificacioSolicitud_contactesolicitantids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"SolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.solicitud_contactesolicitantids) || org.hibernate.Hibernate.isInitialized(__jpa.getSolicitud_contactesolicitantids())) ) {
      __tmp.setSolicitud_contactesolicitantids(SolicitudJPA.copyJPA(__jpa.getSolicitud_contactesolicitantids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"SolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.solicitud_contacteauditoriaids) || org.hibernate.Hibernate.isInitialized(__jpa.getSolicitud_contacteauditoriaids())) ) {
      __tmp.setSolicitud_contacteauditoriaids(SolicitudJPA.copyJPA(__jpa.getSolicitud_contacteauditoriaids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"SolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.solicitud_contacteresponsableids) || org.hibernate.Hibernate.isInitialized(__jpa.getSolicitud_contacteresponsableids())) ) {
      __tmp.setSolicitud_contacteresponsableids(SolicitudJPA.copyJPA(__jpa.getSolicitud_contacteresponsableids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"ModificacioSolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.modificacioSolicitud_contactetitularids) || org.hibernate.Hibernate.isInitialized(__jpa.getModificacioSolicitud_contactetitularids())) ) {
      __tmp.setModificacioSolicitud_contactetitularids(ModificacioSolicitudJPA.copyJPA(__jpa.getModificacioSolicitud_contactetitularids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"SolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.solicitud_contactegestautids) || org.hibernate.Hibernate.isInitialized(__jpa.getSolicitud_contactegestautids())) ) {
      __tmp.setSolicitud_contactegestautids(SolicitudJPA.copyJPA(__jpa.getSolicitud_contactegestautids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"SolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.solicitud_contactetitularids) || org.hibernate.Hibernate.isInitialized(__jpa.getSolicitud_contactetitularids())) ) {
      __tmp.setSolicitud_contactetitularids(SolicitudJPA.copyJPA(__jpa.getSolicitud_contactetitularids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"SolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.solicitud_contactetecnicids) || org.hibernate.Hibernate.isInitialized(__jpa.getSolicitud_contactetecnicids())) ) {
      __tmp.setSolicitud_contactetecnicids(SolicitudJPA.copyJPA(__jpa.getSolicitud_contactetecnicids(), __alreadyCopied,"ContacteJPA"));
    }
    if(!"SolicitudJPA".equals(origenJPA) 
       && ( !org.fundaciobit.genapp.common.utils.Utils.isEmpty(__jpa.solicitud_contactepersonaids) || org.hibernate.Hibernate.isInitialized(__jpa.getSolicitud_contactepersonaids())) ) {
      __tmp.setSolicitud_contactepersonaids(SolicitudJPA.copyJPA(__jpa.getSolicitud_contactepersonaids(), __alreadyCopied,"ContacteJPA"));
    }
    // Copia de beans complexes (IMP)

    return __tmp;
  }




}
