<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="IncidenciaTecnicaFields" className="org.fundaciobit.pinbaladmin.model.fields.IncidenciaTecnicaFields"/>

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


        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.INCIDENCIATECNICAID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="incidenciaTecnica_incidenciaTecnicaID" style="display: inline;">
              <span class="add-on"><fmt:message key="incidenciaTecnica.incidenciaTecnicaID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="incidenciaTecnicaIDDesde"  aria-labelledby="incidenciaTecnica_incidenciaTecnicaID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="incidenciaTecnicaIDFins"  aria-labelledby="incidenciaTecnica_incidenciaTecnicaID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.TITOL)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="titol" style="display: inline;">
              <fmt:message key="incidenciaTecnica.titol" var="titol" />
              <fmt:message key="genapp.form.searchby" var="cercapertitol" >                
                 <fmt:param value="${titol}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${titol}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapertitol}" path="titol" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.DESCRIPCIO)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="descripcio" style="display: inline;">
              <fmt:message key="incidenciaTecnica.descripcio" var="descripcio" />
              <fmt:message key="genapp.form.searchby" var="cercaperdescripcio" >                
                 <fmt:param value="${descripcio}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${descripcio}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperdescripcio}" path="descripcio" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.DATAINICI)}">
<%-- FILTRE DATE-TIME --%>
            <div class="input-group" style="padding-right:24px;padding-bottom:4px;align-items:center;">
              <label id="incidenciaTecnica_dataInici_label" style="display: inline;">
              <span class="add-on"><fmt:message key="incidenciaTecnica.dataInici" />:</span>
              </label>
              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="dataIniciDesdeDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataIniciDesdeDiv" path="dataIniciDesde"  aria-labelledby="incidenciaTecnica_dataInici_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataIniciDesdeDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataIniciDesdeDiv').datetimepicker({
                    format: '${gen:getJSDateTimePattern()}',
                    locale: '${lang}',
                    icons: {
                       time: 'far fa-clock'
                    }
                });
            });
        </script>
                    </c:if>
                </div>
            </div>
              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="dataIniciFinsDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataIniciFinsDiv" path="dataIniciFins"  aria-labelledby="incidenciaTecnica_dataInici_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataIniciFinsDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataIniciFinsDiv').datetimepicker({
                    format: '${gen:getJSDateTimePattern()}',
                    locale: '${lang}',
                    icons: {
                       time: 'far fa-clock'
                    }
                });
            });
        </script>
                    </c:if>
                </div>
            </div>
            </div>

    
        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.DATAFI)}">
<%-- FILTRE DATE-TIME --%>
            <div class="input-group" style="padding-right:24px;padding-bottom:4px;align-items:center;">
              <label id="incidenciaTecnica_dataFi_label" style="display: inline;">
              <span class="add-on"><fmt:message key="incidenciaTecnica.dataFi" />:</span>
              </label>
              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="dataFiDesdeDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataFiDesdeDiv" path="dataFiDesde"  aria-labelledby="incidenciaTecnica_dataFi_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataFiDesdeDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataFiDesdeDiv').datetimepicker({
                    format: '${gen:getJSDateTimePattern()}',
                    locale: '${lang}',
                    icons: {
                       time: 'far fa-clock'
                    }
                });
            });
        </script>
                    </c:if>
                </div>
            </div>
              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="dataFiFinsDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataFiFinsDiv" path="dataFiFins"  aria-labelledby="incidenciaTecnica_dataFi_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataFiFinsDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataFiFinsDiv').datetimepicker({
                    format: '${gen:getJSDateTimePattern()}',
                    locale: '${lang}',
                    icons: {
                       time: 'far fa-clock'
                    }
                });
            });
        </script>
                    </c:if>
                </div>
            </div>
            </div>

    
        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.ESTAT)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
              <%-- FILTRE NUMERO SELECT MULTIPLE --%>
              <div class="input-group-prepend" style="padding-top: 5px;padding-right: 24px;">
              <label for="inctecnica_estat_select" style="display: inline;">
                 <span class="add-on"><fmt:message key="incidenciaTecnica.estat" />:</span>
              </label>
              </div>

              <div class="input-group-prepend" style="min-width:200px">
              <form:select id="inctecnica_estat_select" path="estatSelect"  cssClass="search-query input-medium form-control select2 select2-hidden-accessible" multiple="true" style="width:100%;" tabindex="-1" aria-hidden="true">
                    <c:forEach var="_entry" items="${__theFilterForm.mapOfValuesForEstat}">
                      <option value="${_entry.key}" ${fn:contains(__theFilterForm.estatSelect, _entry.key)?'selected':''} >${_entry.value}</option>
                    </c:forEach>
              </form:select>
              </div>
              <script>
                $(document).ready(function() {
                    var $select = $('#inctecnica_estat_select');
                    $select.select2({
                        closeOnSelect: false
                    });
                    $select.next('.select2-container')
                           .find('[role="combobox"]')
                           .attr('aria-label', "inctecnica_estat_select");
                    $select.next('.select2-container')
                           .find('.select2-search__field')
                           .attr('aria-label', "inctecnica_estat_select");

                    $('.select2-selection__rendered').css('padding-bottom','5px');
                });
              </script>
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.TIPUS)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
              <%-- FILTRE NUMERO SELECT MULTIPLE --%>
              <div class="input-group-prepend" style="padding-top: 5px;padding-right: 24px;">
              <label for="inctecnica_tipus_select" style="display: inline;">
                 <span class="add-on"><fmt:message key="incidenciaTecnica.tipus" />:</span>
              </label>
              </div>

              <div class="input-group-prepend" style="min-width:200px">
              <form:select id="inctecnica_tipus_select" path="tipusSelect"  cssClass="search-query input-medium form-control select2 select2-hidden-accessible" multiple="true" style="width:100%;" tabindex="-1" aria-hidden="true">
                    <c:forEach var="_entry" items="${__theFilterForm.mapOfValuesForTipus}">
                      <option value="${_entry.key}" ${fn:contains(__theFilterForm.tipusSelect, _entry.key)?'selected':''} >${_entry.value}</option>
                    </c:forEach>
              </form:select>
              </div>
              <script>
                $(document).ready(function() {
                    var $select = $('#inctecnica_tipus_select');
                    $select.select2({
                        closeOnSelect: false
                    });
                    $select.next('.select2-container')
                           .find('[role="combobox"]')
                           .attr('aria-label', "inctecnica_tipus_select");
                    $select.next('.select2-container')
                           .find('.select2-search__field')
                           .attr('aria-label', "inctecnica_tipus_select");

                    $('.select2-selection__rendered').css('padding-bottom','5px');
                });
              </script>
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.CONTACTENOM)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="contacteNom" style="display: inline;">
              <fmt:message key="incidenciaTecnica.contacteNom" var="contacteNom" />
              <fmt:message key="genapp.form.searchby" var="cercapercontacteNom" >                
                 <fmt:param value="${contacteNom}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${contacteNom}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercontacteNom}" path="contacteNom" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.ORGANID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="incidenciaTecnica_organid" style="display: inline;">
              <span class="add-on"><fmt:message key="incidenciaTecnica.organid" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="organidDesde"  aria-labelledby="incidenciaTecnica_organid" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="organidFins"  aria-labelledby="incidenciaTecnica_organid" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.NOMENTITAT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="nomEntitat" style="display: inline;">
              <fmt:message key="incidenciaTecnica.nomEntitat" var="nomEntitat" />
              <fmt:message key="genapp.form.searchby" var="cercapernomEntitat" >                
                 <fmt:param value="${nomEntitat}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${nomEntitat}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapernomEntitat}" path="nomEntitat" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.CONTACTEEMAIL)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="contacteEmail" style="display: inline;">
              <fmt:message key="incidenciaTecnica.contacteEmail" var="contacteEmail" />
              <fmt:message key="genapp.form.searchby" var="cercapercontacteEmail" >                
                 <fmt:param value="${contacteEmail}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${contacteEmail}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercontacteEmail}" path="contacteEmail" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.CONTACTETELEFON)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="contacteTelefon" style="display: inline;">
              <fmt:message key="incidenciaTecnica.contacteTelefon" var="contacteTelefon" />
              <fmt:message key="genapp.form.searchby" var="cercapercontacteTelefon" >                
                 <fmt:param value="${contacteTelefon}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${contacteTelefon}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercontacteTelefon}" path="contacteTelefon" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.CAIDIDENTIFICADORCONSULTA)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="caidIdentificadorConsulta" style="display: inline;">
              <fmt:message key="incidenciaTecnica.caidIdentificadorConsulta" var="caidIdentificadorConsulta" />
              <fmt:message key="genapp.form.searchby" var="cercapercaidIdentificadorConsulta" >                
                 <fmt:param value="${caidIdentificadorConsulta}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${caidIdentificadorConsulta}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercaidIdentificadorConsulta}" path="caidIdentificadorConsulta" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.CAIDNUMEROSEGUIMENT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="caidNumeroSeguiment" style="display: inline;">
              <fmt:message key="incidenciaTecnica.caidNumeroSeguiment" var="caidNumeroSeguiment" />
              <fmt:message key="genapp.form.searchby" var="cercapercaidNumeroSeguiment" >                
                 <fmt:param value="${caidNumeroSeguiment}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${caidNumeroSeguiment}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercaidNumeroSeguiment}" path="caidNumeroSeguiment" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.CREADOR)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="creador" style="display: inline;">
              <fmt:message key="incidenciaTecnica.creador" var="creador" />
              <fmt:message key="genapp.form.searchby" var="cercapercreador" >                
                 <fmt:param value="${creador}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${creador}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercreador}" path="creador" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,IncidenciaTecnicaFields.OPERADOR)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="operador" style="display: inline;">
              <fmt:message key="incidenciaTecnica.operador" var="operador" />
              <fmt:message key="genapp.form.searchby" var="cercaperoperador" >                
                 <fmt:param value="${operador}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${operador}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperoperador}" path="operador" />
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
  
