<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="SolicitudServeiFields" className="org.fundaciobit.pinbaladmin.model.fields.SolicitudServeiFields"/>



        <!--  /** Additional Fields */  -->
        <c:forEach var="__entry" items="${__theFilterForm.additionalFields}" >
        <c:if test="${ __entry.key < 0  && ((empty __entry.value.searchBy)? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.searchBy)) && ((empty __entry.value.groupBy )? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.groupBy ))}">
          <td>
             <c:if test="${not empty __entry.value.valueMap }">
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__entry.value.valueMap[solicitudServei.id]}" />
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


        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.ID)}">
        <td>
          ${solicitudServei.id}
             <c:if test="${empty solicitudServei.id}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.SOLICITUDID)}">
        <td>
          <c:set var="tmp">${solicitudServei.solicitudID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfSolicitudForSolicitudID[tmp]}
          </c:if>
             <c:if test="${empty solicitudServei.solicitudID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.SERVEIID)}">
        <td>
          <c:set var="tmp">${solicitudServei.serveiID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfServeiForServeiID[tmp]}
          </c:if>
             <c:if test="${empty solicitudServei.serveiID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.ESTATSOLICITUDSERVEIID)}">
        <td>
          <c:set var="tmp">${solicitudServei.estatSolicitudServeiID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForEstatSolicitudServeiID[tmp]}
          </c:if>
             <c:if test="${empty solicitudServei.estatSolicitudServeiID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.ENLLAZNORMALEGAL)}">
        <td>
                       <c:if test="${ not empty solicitudServei.enllazNormaLegal}">
               <a href="${solicitudServei.enllazNormaLegal}" target="_blank">${solicitudServei.enllazNormaLegal}</a>
             </c:if>

             <c:if test="${empty solicitudServei.enllazNormaLegal}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.TIPUSCONSENTIMENT)}">
        <td>
          <c:set var="tmp">${solicitudServei.tipusConsentiment}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForTipusConsentiment[tmp]}
          </c:if>
             <c:if test="${empty solicitudServei.tipusConsentiment}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.CONSENTIMENT)}">
        <td>
          <c:set var="tmp">${solicitudServei.consentiment}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForConsentiment[tmp]}
          </c:if>
             <c:if test="${empty solicitudServei.consentiment}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.ENLLAZCONSENTIMENT)}">
        <td>
                       <c:if test="${ not empty solicitudServei.enllazConsentiment}">
               <a href="${solicitudServei.enllazConsentiment}" target="_blank">${solicitudServei.enllazConsentiment}</a>
             </c:if>

             <c:if test="${empty solicitudServei.enllazConsentiment}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.NOTES)}">
        <td>
          ${solicitudServei.notes}
             <c:if test="${empty solicitudServei.notes}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.CADUCA)}">
        <td>
          <c:set var="tmp">${solicitudServei.caduca}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForCaduca[tmp]}
          </c:if>
             <c:if test="${empty solicitudServei.caduca}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.FECHACADUCA)}">
        <td>
          ${solicitudServei.fechaCaduca}
             <c:if test="${empty solicitudServei.fechaCaduca}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.NORMALEGAL)}">
        <td>
          ${solicitudServei.normaLegal}
             <c:if test="${empty solicitudServei.normaLegal}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.FITXERNORMAID)}">
        <td>
            <c:if test="${not empty solicitudServei.fitxernorma}">
              <a target="_blank" href="<c:url value="${pad:fileUrl(solicitudServei.fitxernorma)}"/>">${solicitudServei.fitxernorma.nom}</a>
            </c:if>
             <c:if test="${empty solicitudServei.fitxernorma}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.ARTICLES)}">
        <td>
          ${solicitudServei.articles}
             <c:if test="${empty solicitudServei.articles}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.NORMA2)}">
        <td>
          ${solicitudServei.norma2}
             <c:if test="${empty solicitudServei.norma2}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.FITXERNORMA2ID)}">
        <td>
            <c:if test="${not empty solicitudServei.fitxernorma2}">
              <a target="_blank" href="<c:url value="${pad:fileUrl(solicitudServei.fitxernorma2)}"/>">${solicitudServei.fitxernorma2.nom}</a>
            </c:if>
             <c:if test="${empty solicitudServei.fitxernorma2}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.ARTICLES2)}">
        <td>
          ${solicitudServei.articles2}
             <c:if test="${empty solicitudServei.articles2}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.NORMA3)}">
        <td>
          ${solicitudServei.norma3}
             <c:if test="${empty solicitudServei.norma3}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.FITXERNORMA3ID)}">
        <td>
            <c:if test="${not empty solicitudServei.fitxernorma3}">
              <a target="_blank" href="<c:url value="${pad:fileUrl(solicitudServei.fitxernorma3)}"/>">${solicitudServei.fitxernorma3.nom}</a>
            </c:if>
             <c:if test="${empty solicitudServei.fitxernorma3}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,SolicitudServeiFields.ARTICLES3)}">
        <td>
          ${solicitudServei.articles3}
             <c:if test="${empty solicitudServei.articles3}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>


        <!--  /** Additional Fields */  -->
        <c:forEach var="__entry" items="${__theFilterForm.additionalFields}" >
        <c:if test="${ __entry.key >= 0  && ((empty __entry.value.searchBy)? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.searchBy)) && ((empty __entry.value.groupBy )? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.groupBy ))}">
          <td>
             <c:if test="${not empty __entry.value.valueMap }">
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__entry.value.valueMap[solicitudServei.id]}" />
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


