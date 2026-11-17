<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="SolicitudFields" className="org.fundaciobit.pinbaladmin.model.fields.SolicitudFields"/>



        <!--  /** Additional Fields */  -->
        <c:forEach var="__entry" items="${__theFilterForm.additionalFields}" >
        <c:if test="${ __entry.key < 0  && ((empty __entry.value.searchBy)? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.searchBy)) && ((empty __entry.value.groupBy )? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.groupBy ))}">
          <td>
             <c:if test="${not empty __entry.value.valueMap }">
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__entry.value.valueMap[solicitud.solicitudID]}" />
             </c:if>
             <c:if test="${not empty __entry.value.valueField }">
               <c:set var="__tmp" value="${pageScope}" />
               <c:set var="__trosos" value="${fn:split(__entry.value.valueField.fullName,'.')}" />
               <c:forEach var="__tros" items="${__trosos}">
                  <c:set var="__tmp" value="${__tmp[__tros]}" />
               </c:forEach>
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__tmp}" />
             </c:if>
          </td>
          </c:if>
          </c:forEach>


        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.SOLICITUDID)}">
        <td>
          ${solicitud.solicitudID}
             <c:if test="${empty solicitud.solicitudID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.PROCEDIMENTCODI)}">
        <td>
          ${solicitud.procedimentCodi}
             <c:if test="${empty solicitud.procedimentCodi}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CODIDESCRIPTIU)}">
        <td>
          ${solicitud.codiDescriptiu}
             <c:if test="${empty solicitud.codiDescriptiu}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.NOTES)}">
        <td>
          ${solicitud.notes}
             <c:if test="${empty solicitud.notes}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CODISIACONV)}">
        <td>
          ${solicitud.codiSiaConv}
             <c:if test="${empty solicitud.codiSiaConv}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.PROCEDIMENTNOM)}">
        <td>
          ${solicitud.procedimentNom}
             <c:if test="${empty solicitud.procedimentNom}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.PROCEDIMENTTIPUS)}">
        <td>
          <c:set var="tmp">${solicitud.procedimentTipus}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForProcedimentTipus[tmp]}
          </c:if>
             <c:if test="${empty solicitud.procedimentTipus}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.ORGANID)}">
        <td>
          <c:set var="tmp">${solicitud.organid}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfOrganForOrganid[tmp]}
          </c:if>
             <c:if test="${empty solicitud.organid}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.ESTATSOLICITUD)}">
        <td>
          <c:set var="tmp">${solicitud.estatSolicitud}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForEstatSolicitud[tmp]}
          </c:if>
             <c:if test="${empty solicitud.estatSolicitud}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.EXPEDIENTPID)}">
        <td>
          ${solicitud.expedientPid}
             <c:if test="${empty solicitud.expedientPid}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.ENTITATESTATAL)}">
        <td>
          ${solicitud.entitatEstatal}
             <c:if test="${empty solicitud.entitatEstatal}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.PINFO)}">
        <td>
          ${solicitud.pinfo}
             <c:if test="${empty solicitud.pinfo}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.DATAINICI)}">
        <td>
          <fmt:formatDate pattern="${gen:getDateTimePattern()}" value="${solicitud.dataInici}" />
             <c:if test="${empty solicitud.dataInici}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.DATAFI)}">
        <td>
          <fmt:formatDate pattern="${gen:getDateTimePattern()}" value="${solicitud.dataFi}" />
             <c:if test="${empty solicitud.dataFi}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.DOCUMENTSOLICITUDID)}">
        <td>
            <c:if test="${not empty solicitud.documentSolicitud}">
              <a target="_blank" href="<c:url value="${pad:fileUrl(solicitud.documentSolicitud)}"/>">${solicitud.documentSolicitud.nom}</a>
            </c:if>
             <c:if test="${empty solicitud.documentSolicitud}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.SOLICITUDXMLID)}">
        <td>
            <c:if test="${not empty solicitud.solicitudXml}">
              <a target="_blank" href="<c:url value="${pad:fileUrl(solicitud.solicitudXml)}"/>">${solicitud.solicitudXml.nom}</a>
            </c:if>
             <c:if test="${empty solicitud.solicitudXml}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.FIRMATDOCSOLICITUD)}">
        <td>
            <fmt:message key="solicitud.firmatdocsolicitud.${solicitud.firmatDocSolicitud}" />             <c:if test="${empty solicitud.firmatDocSolicitud}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.PRODUCCIO)}">
        <td>
            <fmt:message key="solicitud.produccio.${solicitud.produccio}" />             <c:if test="${empty solicitud.produccio}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.DENOMINACIO)}">
        <td>
          ${solicitud.denominacio}
             <c:if test="${empty solicitud.denominacio}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.DIR3)}">
        <td>
          ${solicitud.dir3}
             <c:if test="${empty solicitud.dir3}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.NIF)}">
        <td>
          ${solicitud.nif}
             <c:if test="${empty solicitud.nif}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CREADOR)}">
        <td>
          <c:set var="tmp">${solicitud.creador}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForCreador[tmp]}
          </c:if>
             <c:if test="${empty solicitud.creador}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.OPERADOR)}">
        <td>
          <c:set var="tmp">${solicitud.operador}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForOperador[tmp]}
          </c:if>
             <c:if test="${empty solicitud.operador}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.ESTATPINBAL)}">
        <td>
          <c:set var="tmp">${solicitud.estatpinbal}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForEstatpinbal[tmp]}
          </c:if>
             <c:if test="${empty solicitud.estatpinbal}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CONSENTIMENT)}">
        <td>
          <c:set var="tmp">${solicitud.consentiment}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForConsentiment[tmp]}
          </c:if>
             <c:if test="${empty solicitud.consentiment}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.URLCONSENTIMENT)}">
        <td>
                       <c:if test="${ not empty solicitud.urlconsentiment}">
               <a href="${solicitud.urlconsentiment}" target="_blank">${solicitud.urlconsentiment}</a>
             </c:if>

             <c:if test="${empty solicitud.urlconsentiment}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CONSENTIMENTADJUNT)}">
        <td>
          <c:set var="tmp">${solicitud.consentimentadjunt}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForConsentimentadjunt[tmp]}
          </c:if>
             <c:if test="${empty solicitud.consentimentadjunt}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.PORTAFIBID)}">
        <td>
          ${solicitud.portafibID}
             <c:if test="${empty solicitud.portafibID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.INFOMADRIDID)}">
        <td>
          <c:set var="tmp">${solicitud.infomadridid}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfInfoMadridForInfomadridid[tmp]}
          </c:if>
             <c:if test="${empty solicitud.infomadridid}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.DATACADUCITAT)}">
        <td>
          <fmt:formatDate pattern="${gen:getDateTimePattern()}" value="${solicitud.dataCaducitat}" />
             <c:if test="${empty solicitud.dataCaducitat}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.FITXERCONSENTIMENTID)}">
        <td>
            <c:if test="${not empty solicitud.fitxerConsentiment}">
              <a target="_blank" href="<c:url value="${pad:fileUrl(solicitud.fitxerConsentiment)}"/>">${solicitud.fitxerConsentiment.nom}</a>
            </c:if>
             <c:if test="${empty solicitud.fitxerConsentiment}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CONTACTETITULARID)}">
        <td>
          <c:set var="tmp">${solicitud.contacteTitularID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteTitularID[tmp]}
          </c:if>
             <c:if test="${empty solicitud.contacteTitularID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.SOLICITUDFUSIONADAID)}">
        <td>
          ${solicitud.solicitudFusionadaID}
             <c:if test="${empty solicitud.solicitudFusionadaID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CONTACTEPERSONAID)}">
        <td>
          <c:set var="tmp">${solicitud.contactePersonaID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContactePersonaID[tmp]}
          </c:if>
             <c:if test="${empty solicitud.contactePersonaID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CONTACTERESPONSABLEID)}">
        <td>
          <c:set var="tmp">${solicitud.contacteResponsableID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteResponsableID[tmp]}
          </c:if>
             <c:if test="${empty solicitud.contacteResponsableID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CONTACTESOLICITANTID)}">
        <td>
          <c:set var="tmp">${solicitud.contacteSolicitantID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteSolicitantID[tmp]}
          </c:if>
             <c:if test="${empty solicitud.contacteSolicitantID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CONTACTEGESTAUTID)}">
        <td>
          <c:set var="tmp">${solicitud.contacteGestAutID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteGestAutID[tmp]}
          </c:if>
             <c:if test="${empty solicitud.contacteGestAutID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CONTACTEAUDITORIAID)}">
        <td>
          <c:set var="tmp">${solicitud.contacteAuditoriaID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteAuditoriaID[tmp]}
          </c:if>
             <c:if test="${empty solicitud.contacteAuditoriaID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.CONTACTETECNICID)}">
        <td>
          <c:set var="tmp">${solicitud.contacteTecnicID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteTecnicID[tmp]}
          </c:if>
             <c:if test="${empty solicitud.contacteTecnicID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.TITULARFIRMANIFOLD)}">
        <td>
          ${solicitud.titularFirmaNifOld}
             <c:if test="${empty solicitud.titularFirmaNifOld}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.PERSONACONTACTEOLD)}">
        <td>
          ${solicitud.personacontacteold}
             <c:if test="${empty solicitud.personacontacteold}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.PERSONACONTACTEEMAILOLD)}">
        <td>
          ${solicitud.personacontacteemailold}
             <c:if test="${empty solicitud.personacontacteemailold}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.RESPONSABLEPROCNOMOLD)}">
        <td>
          ${solicitud.responsableprocnomold}
             <c:if test="${empty solicitud.responsableprocnomold}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.RESPONSABLEPROCEMAILOLD)}">
        <td>
          ${solicitud.responsableprocemailold}
             <c:if test="${empty solicitud.responsableprocemailold}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.TITULARFIRMANOMOLD)}">
        <td>
          ${solicitud.titularfirmanomold}
             <c:if test="${empty solicitud.titularfirmanomold}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudFields.TITULARFIRMAEMAILOLD)}">
        <td>
          ${solicitud.titularfirmaemailold}
             <c:if test="${empty solicitud.titularfirmaemailold}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>


        <!--  /** Additional Fields */  -->
        <c:forEach var="__entry" items="${__theFilterForm.additionalFields}" >
        <c:if test="${ __entry.key >= 0  && ((empty __entry.value.searchBy)? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.searchBy)) && ((empty __entry.value.groupBy )? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.groupBy ))}">
          <td>
             <c:if test="${not empty __entry.value.valueMap }">
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__entry.value.valueMap[solicitud.solicitudID]}" />
             </c:if>
             <c:if test="${not empty __entry.value.valueField }">
               <c:set var="__tmp" value="${pageScope}" />
               <c:set var="__trosos" value="${fn:split(__entry.value.valueField.fullName,'.')}" />
               <c:forEach var="__tros" items="${__trosos}">
                  <c:set var="__tmp" value="${__tmp[__tros]}" />
               </c:forEach>
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__tmp}" />
             </c:if>
          </td>
          </c:if>
          </c:forEach>


