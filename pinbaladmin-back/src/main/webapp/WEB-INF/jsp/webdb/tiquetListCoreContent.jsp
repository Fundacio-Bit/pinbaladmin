<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="TiquetFields" className="org.fundaciobit.pinbaladmin.model.fields.TiquetFields"/>



        <!--  /** Additional Fields */  -->
        <c:forEach var="__entry" items="${__theFilterForm.additionalFields}" >
        <c:if test="${ __entry.key < 0  && ((empty __entry.value.searchBy)? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.searchBy)) && ((empty __entry.value.groupBy )? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.groupBy ))}">
          <td>
             <c:if test="${not empty __entry.value.valueMap }">
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__entry.value.valueMap[tiquet.tiquetID]}" />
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


        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.TIQUETID)}">
        <td>
          ${tiquet.tiquetID}
             <c:if test="${empty tiquet.tiquetID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.TITOL)}">
        <td>
          ${tiquet.titol}
             <c:if test="${empty tiquet.titol}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.DESCRIPCIO)}">
        <td>
          ${tiquet.descripcio}
             <c:if test="${empty tiquet.descripcio}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.INFORMADOR)}">
        <td>
          ${tiquet.informador}
             <c:if test="${empty tiquet.informador}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.DATAALTA)}">
        <td>
          <fmt:formatDate pattern="${gen:getDateTimePattern()}" value="${tiquet.dataAlta}" />
             <c:if test="${empty tiquet.dataAlta}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.ESTATTIQUETID)}">
        <td>
          <c:set var="tmp">${tiquet.estatTiquetID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfEstatTiquetForEstatTiquetID[tmp]}
          </c:if>
             <c:if test="${empty tiquet.estatTiquetID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.TIPUSTIQUETID)}">
        <td>
          <c:set var="tmp">${tiquet.tipusTiquetID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfTipusTiquetForTipusTiquetID[tmp]}
          </c:if>
             <c:if test="${empty tiquet.tipusTiquetID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.VERSIOPINBAL)}">
        <td>
          ${tiquet.versioPinbal}
             <c:if test="${empty tiquet.versioPinbal}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.DATAINICI)}">
        <td>
          <fmt:formatDate pattern="${gen:getDateTimePattern()}" value="${tiquet.dataInici}" />
             <c:if test="${empty tiquet.dataInici}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.DATAINCIDENCIA)}">
        <td>
          <fmt:formatDate pattern="${gen:getDateTimePattern()}" value="${tiquet.dataIncidencia}" />
             <c:if test="${empty tiquet.dataIncidencia}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.SOLUCIONATPER)}">
        <td>
          ${tiquet.solucionatPer}
             <c:if test="${empty tiquet.solucionatPer}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.DATAFI)}">
        <td>
          <fmt:formatDate pattern="${gen:getDateTimePattern()}" value="${tiquet.datafi}" />
             <c:if test="${empty tiquet.datafi}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.NOTES)}">
        <td>
          ${tiquet.notes}
             <c:if test="${empty tiquet.notes}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.ENTORN)}">
        <td>
          <c:set var="tmp">${tiquet.entorn}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfValuesForEntorn[tmp]}
          </c:if>
             <c:if test="${empty tiquet.entorn}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.ADJUNT1ID)}">
        <td>
            <c:if test="${not empty tiquet.adjunt1}">
              <a target="_blank" href="<c:url value="${pad:fileUrl(tiquet.adjunt1)}"/>">${tiquet.adjunt1.nom}</a>
            </c:if>
             <c:if test="${empty tiquet.adjunt1}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,TiquetFields.ADJUNT2ID)}">
        <td>
            <c:if test="${not empty tiquet.adjunt2}">
              <a target="_blank" href="<c:url value="${pad:fileUrl(tiquet.adjunt2)}"/>">${tiquet.adjunt2.nom}</a>
            </c:if>
             <c:if test="${empty tiquet.adjunt2}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>


        <!--  /** Additional Fields */  -->
        <c:forEach var="__entry" items="${__theFilterForm.additionalFields}" >
        <c:if test="${ __entry.key >= 0  && ((empty __entry.value.searchBy)? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.searchBy)) && ((empty __entry.value.groupBy )? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.groupBy ))}">
          <td>
             <c:if test="${not empty __entry.value.valueMap }">
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__entry.value.valueMap[tiquet.tiquetID]}" />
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


