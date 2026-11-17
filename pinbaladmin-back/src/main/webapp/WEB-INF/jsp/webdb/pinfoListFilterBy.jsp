<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="PinfoFields" className="org.fundaciobit.pinbaladmin.model.fields.PinfoFields"/>

  <%-- HIDDEN PARAMS: FILTER BY --%> 
  <form:hidden path="visibleFilterBy"/>

  <%-- FILTRAR PER - INICI --%>
  
  <c:set var="displayFilterDiv" value="${__theFilterForm.visibleFilterBy?'':'display:none;'}" />  
  
  <div id="FilterDiv" class="wellgroupfilter formbox" style="${displayFilterDiv} margin-bottom:3px; margin-left: 1px; padding:3px;">

      <div class="page-header">
        <fmt:message key="genapp.form.filterby"/>
        
        <div class="float-right">

           <a class="float-right" style="margin-left:10px" href="#" title="<fmt:message key="genapp.form.hidefilter"/>" onclick="document.getElementById('FilterDiv').style.display='none'; document.getElementById('FilterButton').style.display='inline'; return false;"> <i aria-hidden="true" class="far fa-window-close"></i><span class="sr-only"><fmt:message key="genapp.form.hidefilter"/></span></a>
           <input style="margin-left: 3px" class="btn btn-sm btn-warning float-right" type="button" onclick="clear_form_elements(this.form)" value="<fmt:message key="genapp.form.clean"/>"/>
           <input style="margin-left: 3px" class="btn btn-sm btn-warning float-right" type="reset" value="<fmt:message key="genapp.form.reset"/>"/>
           <input style="margin-left: 3px" class="btn btn-sm btn-primary float-right" type="submit" value="<fmt:message key="genapp.form.search"/>"/>

        </div>
      </div>
      <div class="form-inline">
      
      <c:forEach var="__entry" items="${__theFilterForm.additionalFields}">
      <c:if test="${ __entry.key < 0 && not empty __entry.value.searchBy }">
      <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
        <c:choose>
          <c:when test="${gen:isFieldSearchInRange(__entry.value.searchBy)}">
          <label id="${__entry.value.searchBy.fullName}_label" style="display: inline;">
          </c:when>
          <c:otherwise>
          <label for="${__entry.value.searchBy.fullName}" style="display: inline;">
          </c:otherwise>
       </c:choose>
        <span class="add-on"><fmt:message key="${__entry.value.codeName}" />:</span>
        </label>
        <fmt:message key="genapp.form.searchby" var="cercaperAF" >
          <fmt:param>
            <fmt:message key="${__entry.value.codeName}" />
          </fmt:param>
        </fmt:message>
        <c:choose>
          <c:when test="${gen:isFieldSearchInRange(__entry.value.searchBy)}">
            <span class="add-on"><fmt:message key="genapp.from" /></span>
            <input aria-labelledby="${__entry.value.searchBy.fullName}_label" id="${__entry.value.searchBy.fullName}" name="${__entry.value.searchBy.fullName}" class="input-small input-medium" type="text" value="${__entry.value.searchByValue}"/>
            <span class="add-on"><fmt:message key="genapp.to" /></span>
            <input aria-labelledby="${__entry.value.searchBy.fullName}_label" id="${__entry.value.searchBy.fullName}Fins" name="${__entry.value.searchBy.fullName}Fins" class="input-small input-medium search-query" type="text" value="${__entry.value.searchByValueFins}"/>
          </c:when>
          <c:otherwise>
            <input id="${__entry.value.searchBy.fullName}" name="${__entry.value.searchBy.fullName}" class="search-query input-medium" placeholder="${cercaperAF}" type="text" value="${__entry.value.searchByValue}"/>
          </c:otherwise>
        </c:choose>
      </div>
      </c:if>
      </c:forEach>


        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.PINFOID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="pinfo_pinfoID" style="display: inline;">
              <span class="add-on"><fmt:message key="pinfo.pinfoID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="pinfoIDDesde"  aria-labelledby="pinfo_pinfoID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="pinfoIDFins"  aria-labelledby="pinfo_pinfoID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.INCIDENCIAID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="pinfo_incidenciaID" style="display: inline;">
              <span class="add-on"><fmt:message key="pinfo.incidenciaID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="incidenciaIDDesde"  aria-labelledby="pinfo_incidenciaID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="incidenciaIDFins"  aria-labelledby="pinfo_incidenciaID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.ENTITAT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="entitat" style="display: inline;">
              <fmt:message key="pinfo.entitat" var="entitat" />
              <fmt:message key="genapp.form.searchby" var="cercaperentitat" >                
                 <fmt:param value="${entitat}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${entitat}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperentitat}" path="entitat" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.SOLICITANTNIF)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="solicitantNIF" style="display: inline;">
              <fmt:message key="pinfo.solicitantNIF" var="solicitantNIF" />
              <fmt:message key="genapp.form.searchby" var="cercapersolicitantNIF" >                
                 <fmt:param value="${solicitantNIF}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${solicitantNIF}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapersolicitantNIF}" path="solicitantNIF" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.SOLICITANTNOM)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="solicitantNom" style="display: inline;">
              <fmt:message key="pinfo.solicitantNom" var="solicitantNom" />
              <fmt:message key="genapp.form.searchby" var="cercapersolicitantNom" >                
                 <fmt:param value="${solicitantNom}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${solicitantNom}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapersolicitantNom}" path="solicitantNom" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.ESTAT)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
              <%-- FILTRE NUMERO SELECT MULTIPLE --%>
              <div class="input-group-prepend" style="padding-top: 5px;padding-right: 24px;">
              <label for="pinfo_estat_select" style="display: inline;">
                 <span class="add-on"><fmt:message key="pinfo.estat" />:</span>
              </label>
              </div>

              <div class="input-group-prepend" style="min-width:200px">
              <form:select id="pinfo_estat_select" path="estatSelect"  cssClass="search-query input-medium form-control select2 select2-hidden-accessible" multiple="true" style="width:100%;" tabindex="-1" aria-hidden="true">
                    <c:forEach var="_entry" items="${__theFilterForm.mapOfValuesForEstat}">
                      <option value="${_entry.key}" ${fn:contains(__theFilterForm.estatSelect, _entry.key)?'selected':''} >${_entry.value}</option>
                    </c:forEach>
              </form:select>
              </div>
              <script>
                $(document).ready(function() {
                    var $select = $('#pinfo_estat_select');
                    $select.select2({
                        closeOnSelect: false
                    });
                    $select.next('.select2-container')
                           .find('[role="combobox"]')
                           .attr('aria-label', "pinfo_estat_select");
                    $select.next('.select2-container')
                           .find('.select2-search__field')
                           .attr('aria-label', "pinfo_estat_select");

                    $('.select2-selection__rendered').css('padding-bottom','5px');
                });
              </script>
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.PORTAFIBID)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="portafibid" style="display: inline;">
              <fmt:message key="pinfo.portafibid" var="portafibid" />
              <fmt:message key="genapp.form.searchby" var="cercaperportafibid" >                
                 <fmt:param value="${portafibid}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${portafibid}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperportafibid}" path="portafibid" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.DESTINATARINIF)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="destinatariNIF" style="display: inline;">
              <fmt:message key="pinfo.destinatariNIF" var="destinatariNIF" />
              <fmt:message key="genapp.form.searchby" var="cercaperdestinatariNIF" >                
                 <fmt:param value="${destinatariNIF}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${destinatariNIF}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperdestinatariNIF}" path="destinatariNIF" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.DESTINATARINOM)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="destinatariNom" style="display: inline;">
              <fmt:message key="pinfo.destinatariNom" var="destinatariNom" />
              <fmt:message key="genapp.form.searchby" var="cercaperdestinatariNom" >                
                 <fmt:param value="${destinatariNom}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${destinatariNom}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperdestinatariNom}" path="destinatariNom" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.MISSATGEPINBAL)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="missatgePinbal" style="display: inline;">
              <fmt:message key="pinfo.missatgePinbal" var="missatgePinbal" />
              <fmt:message key="genapp.form.searchby" var="cercapermissatgePinbal" >                
                 <fmt:param value="${missatgePinbal}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${missatgePinbal}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapermissatgePinbal}" path="missatgePinbal" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.LOGPPNBAL)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="logpPnbal" style="display: inline;">
              <fmt:message key="pinfo.logpPnbal" var="logpPnbal" />
              <fmt:message key="genapp.form.searchby" var="cercaperlogpPnbal" >                
                 <fmt:param value="${logpPnbal}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${logpPnbal}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperlogpPnbal}" path="logpPnbal" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,PinfoFields.MISSATGESOLICITANT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="missatgeSolicitant" style="display: inline;">
              <fmt:message key="pinfo.missatgeSolicitant" var="missatgeSolicitant" />
              <fmt:message key="genapp.form.searchby" var="cercapermissatgeSolicitant" >                
                 <fmt:param value="${missatgeSolicitant}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${missatgeSolicitant}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapermissatgeSolicitant}" path="missatgeSolicitant" />
            </div>


        </c:if>

      <c:forEach var="__entry" items="${__theFilterForm.additionalFields}">
      <c:if test="${ __entry.key >= 0 && not empty __entry.value.searchBy }">
      <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
        <c:choose>
          <c:when test="${gen:isFieldSearchInRange(__entry.value.searchBy)}">
          <label id="${__entry.value.searchBy.fullName}_label" style="display: inline;">
          </c:when>
          <c:otherwise>
          <label for="${__entry.value.searchBy.fullName}" style="display: inline;">
          </c:otherwise>
       </c:choose>
        <span class="add-on"><fmt:message key="${__entry.value.codeName}" />:</span>
        </label>
        <fmt:message key="genapp.form.searchby" var="cercaperAF" >
          <fmt:param>
            <fmt:message key="${__entry.value.codeName}" />
          </fmt:param>
        </fmt:message>
        <c:choose>
          <c:when test="${gen:isFieldSearchInRange(__entry.value.searchBy)}">
            <span class="add-on"><fmt:message key="genapp.from" /></span>
            <input aria-labelledby="${__entry.value.searchBy.fullName}_label" id="${__entry.value.searchBy.fullName}" name="${__entry.value.searchBy.fullName}" class="input-small input-medium" type="text" value="${__entry.value.searchByValue}"/>
            <span class="add-on"><fmt:message key="genapp.to" /></span>
            <input aria-labelledby="${__entry.value.searchBy.fullName}_label" id="${__entry.value.searchBy.fullName}Fins" name="${__entry.value.searchBy.fullName}Fins" class="input-small input-medium search-query" type="text" value="${__entry.value.searchByValueFins}"/>
          </c:when>
          <c:otherwise>
            <input id="${__entry.value.searchBy.fullName}" name="${__entry.value.searchBy.fullName}" class="search-query input-medium" placeholder="${cercaperAF}" type="text" value="${__entry.value.searchByValue}"/>
          </c:otherwise>
        </c:choose>
      </div>
      </c:if>
      </c:forEach>
      </div>
    </div>



    <%-- FILTRAR PER - FINAL --%>
  
