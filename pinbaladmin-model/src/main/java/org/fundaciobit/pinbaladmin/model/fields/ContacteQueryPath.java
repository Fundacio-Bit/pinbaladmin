
package org.fundaciobit.pinbaladmin.model.fields;
import org.fundaciobit.genapp.common.query.*;

public class ContacteQueryPath extends org.fundaciobit.genapp.common.query.QueryPath {

  public ContacteQueryPath() {
  }

  protected ContacteQueryPath(QueryPath parentQueryPath) {
    super(parentQueryPath);
  }

  public LongField CONTACTEID() {
    return new LongField(getQueryPath(), ContacteFields.CONTACTEID);
  }

  public StringField NIF() {
    return new StringField(getQueryPath(), ContacteFields.NIF);
  }

  public StringField NOM() {
    return new StringField(getQueryPath(), ContacteFields.NOM);
  }

  public StringField LLINATGE1() {
    return new StringField(getQueryPath(), ContacteFields.LLINATGE1);
  }

  public StringField LLINATGE2() {
    return new StringField(getQueryPath(), ContacteFields.LLINATGE2);
  }

  public StringField CARREC() {
    return new StringField(getQueryPath(), ContacteFields.CARREC);
  }

  public StringField TELEFON() {
    return new StringField(getQueryPath(), ContacteFields.TELEFON);
  }

  public StringField MAIL() {
    return new StringField(getQueryPath(), ContacteFields.MAIL);
  }

  public StringField USERNAME() {
    return new StringField(getQueryPath(), ContacteFields.USERNAME);
  }

  public StringField NOMBRECOMPLETO() {
    return new StringField(getQueryPath(), ContacteFields.NOMBRECOMPLETO);
  }



  @Override
  public String getQueryPath() {
    return ((this.parentQueryPath == null) ? (ContacteFields._TABLE_MODEL + ".")
        : this.parentQueryPath.getQueryPath());
  }


/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public ModificacioSolicitudQueryPath MODIFICACIOSOLICITUD_CONTACTEAUDITORIAIDS() {
    return new ModificacioSolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "modificacioSolicitud_contacteauditoriaids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public ModificacioSolicitudQueryPath MODIFICACIOSOLICITUD_CONTACTEGESTAUTIDS() {
    return new ModificacioSolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "modificacioSolicitud_contactegestautids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public ModificacioSolicitudQueryPath MODIFICACIOSOLICITUD_CONTACTESOLICITANTIDS() {
    return new ModificacioSolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "modificacioSolicitud_contactesolicitantids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public ModificacioSolicitudQueryPath MODIFICACIOSOLICITUD_CONTACTETECNICIDS() {
    return new ModificacioSolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "modificacioSolicitud_contactetecnicids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public ModificacioSolicitudQueryPath MODIFICACIOSOLICITUD_CONTACTETITULARIDS() {
    return new ModificacioSolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "modificacioSolicitud_contactetitularids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public SolicitudQueryPath SOLICITUD_CONTACTEAUDITORIAIDS() {
    return new SolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "solicitud_contacteauditoriaids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public SolicitudQueryPath SOLICITUD_CONTACTEGESTAUTIDS() {
    return new SolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "solicitud_contactegestautids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public SolicitudQueryPath SOLICITUD_CONTACTEPERSONAIDS() {
    return new SolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "solicitud_contactepersonaids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public SolicitudQueryPath SOLICITUD_CONTACTERESPONSABLEIDS() {
    return new SolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "solicitud_contacteresponsableids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public SolicitudQueryPath SOLICITUD_CONTACTESOLICITANTIDS() {
    return new SolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "solicitud_contactesolicitantids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public SolicitudQueryPath SOLICITUD_CONTACTETECNICIDS() {
    return new SolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "solicitud_contactetecnicids" + ".";
      }
    });
  }
*/

/* L'ús d'aquest camp (OneToMany) llança una exception:
 [Illegal attempt to dereference a collection]

 // TODO Solució dins el mètode testOneByOneDirect de la classe TestJPA 

  public SolicitudQueryPath SOLICITUD_CONTACTETITULARIDS() {
    return new SolicitudQueryPath(new QueryPath() {
      public String getQueryPath() {
          return ContacteQueryPath.this.getQueryPath() + "solicitud_contactetitularids" + ".";
      }
    });
  }
*/

}
