<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="ModificacioSolicitudFields" className="org.fundaciobit.pinbaladmin.model.fields.ModificacioSolicitudFields"/>



        <!--  /** Additional Fields */  -->
        <c:forEach var="__entry" items="${__theFilterForm.additionalFields}" >
        <c:if test="${ __entry.key < 0  && ((empty __entry.value.searchBy)? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.searchBy)) && ((empty __entry.value.groupBy )? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.groupBy ))}">
          <td>
             <c:if test="${not empty __entry.value.valueMap }">
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__entry.value.valueMap[modificacioSolicitud.modsoliID]}" />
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


        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.MODSOLIID)}">
        <td>
          ${modificacioSolicitud.modsoliID}
             <c:if test="${empty modificacioSolicitud.modsoliID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.SOLICITUDID)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.solicitudID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfSolicitudForSolicitudID[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.solicitudID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.PROCEDIMENTCODI)}">
        <td>
          ${modificacioSolicitud.procedimentCodi}
             <c:if test="${empty modificacioSolicitud.procedimentCodi}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.PROCEDIMENTNOM)}">
        <td>
          ${modificacioSolicitud.procedimentNom}
             <c:if test="${empty modificacioSolicitud.procedimentNom}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.CODISIANOU)}">
        <td>
          ${modificacioSolicitud.codiSiaNou}
             <c:if test="${empty modificacioSolicitud.codiSiaNou}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.ESTATID)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.estatID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForEstatID[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.estatID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.DATAINICI)}">
        <td>
          <fmt:formatDate pattern="${gen:getDateTimePattern()}" value="${modificacioSolicitud.dataInici}" />
             <c:if test="${empty modificacioSolicitud.dataInici}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.DATAFI)}">
        <td>
          <fmt:formatDate pattern="${gen:getDateTimePattern()}" value="${modificacioSolicitud.dataFi}" />
             <c:if test="${empty modificacioSolicitud.dataFi}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.PROCEDIMENTTIPUS)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.procedimentTipus}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForProcedimentTipus[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.procedimentTipus}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.NOTES)}">
        <td>
          ${modificacioSolicitud.notes}
             <c:if test="${empty modificacioSolicitud.notes}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.ORGANID)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.organID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfOrganForOrganID[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.organID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.RESPONSABLEPROCNOM)}">
        <td>
          ${modificacioSolicitud.responsableProcNom}
             <c:if test="${empty modificacioSolicitud.responsableProcNom}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.RESPONSABLEPROCEMAIL)}">
        <td>
          ${modificacioSolicitud.responsableProceMail}
             <c:if test="${empty modificacioSolicitud.responsableProceMail}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.CONSENTIMENT)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.consentiment}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForConsentiment[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.consentiment}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.DOCCONSENTIMENTID)}">
        <td>
            <c:if test="${not empty modificacioSolicitud.doCconsentiment}">
              <a target="_blank" href="<c:url value="${pad:fileUrl(modificacioSolicitud.doCconsentiment)}"/>">${modificacioSolicitud.doCconsentiment.nom}</a>
            </c:if>
             <c:if test="${empty modificacioSolicitud.doCconsentiment}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.SOLICITANTNOM)}">
        <td>
          ${modificacioSolicitud.solicitantNom}
             <c:if test="${empty modificacioSolicitud.solicitantNom}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.SOLICITANTNIF)}">
        <td>
          ${modificacioSolicitud.solicitantNif}
             <c:if test="${empty modificacioSolicitud.solicitantNif}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.SOLICITANTMAIL)}">
        <td>
          ${modificacioSolicitud.solicitantMail}
             <c:if test="${empty modificacioSolicitud.solicitantMail}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.SOLICITANTUSERNAME)}">
        <td>
          ${modificacioSolicitud.solicitantUsername}
             <c:if test="${empty modificacioSolicitud.solicitantUsername}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.ESTATMODIFICACIO)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.estatModificacio}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForEstatModificacio[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.estatModificacio}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.CONTACTENOM)}">
        <td>
          ${modificacioSolicitud.contactenom}
             <c:if test="${empty modificacioSolicitud.contactenom}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.CONTACTEMAIL)}">
        <td>
          ${modificacioSolicitud.contactemail}
             <c:if test="${empty modificacioSolicitud.contactemail}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.ESMENA)}">
        <td>
            <img height="18" width="18" src="<c:url value="/img/icn_alert_${modificacioSolicitud.esmena?'success':'error'}.png"/>" alt="${modificacioSolicitud.esmena}" >
             <c:if test="${empty modificacioSolicitud.esmena}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.CONTACTETITULARID)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.contacteTitularID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteTitularID[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.contacteTitularID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.CONTACTESOLICITANTID)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.contacteSolicitantID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteSolicitantID[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.contacteSolicitantID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.CONTACTEGESTAUTID)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.contacteGestAutID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteGestAutID[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.contacteGestAutID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.CONTACTEAUDITORIAID)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.contacteAuditoriaID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteAuditoriaID[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.contacteAuditoriaID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,ModificacioSolicitudFields.CONTACTETECNICID)}">
        <td>
          <c:set var="tmp">${modificacioSolicitud.contacteTecnicID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfContacteForContacteTecnicID[tmp]}
          </c:if>
             <c:if test="${empty modificacioSolicitud.contacteTecnicID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>


        <!--  /** Additional Fields */  -->
        <c:forEach var="__entry" items="${__theFilterForm.additionalFields}" >
        <c:if test="${ __entry.key >= 0  && ((empty __entry.value.searchBy)? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.searchBy)) && ((empty __entry.value.groupBy )? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.groupBy ))}">
          <td>
             <c:if test="${not empty __entry.value.valueMap }">
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__entry.value.valueMap[modificacioSolicitud.modsoliID]}" />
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


