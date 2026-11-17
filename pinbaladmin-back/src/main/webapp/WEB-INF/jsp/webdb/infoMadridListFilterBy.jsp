<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="InfoMadridFields" className="org.fundaciobit.pinbaladmin.model.fields.InfoMadridFields"/>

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


        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.INFOMADRIDID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="infoMadrid_infoMadridID" style="display: inline;">
              <span class="add-on"><fmt:message key="infoMadrid.infoMadridID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="infoMadridIDDesde"  aria-labelledby="infoMadrid_infoMadridID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="infoMadridIDFins"  aria-labelledby="infoMadrid_infoMadridID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.CODI)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="codi" style="display: inline;">
              <fmt:message key="infoMadrid.codi" var="codi" />
              <fmt:message key="genapp.form.searchby" var="cercapercodi" >                
                 <fmt:param value="${codi}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${codi}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercodi}" path="codi" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.ESTATPROCEDIMENT)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
              <%-- FILTRE NUMERO SELECT MULTIPLE --%>
              <div class="input-group-prepend" style="padding-top: 5px;padding-right: 24px;">
              <label for="infomad_estatProcediment_select" style="display: inline;">
                 <span class="add-on"><fmt:message key="infoMadrid.estatProcediment" />:</span>
              </label>
              </div>

              <div class="input-group-prepend" style="min-width:200px">
              <form:select id="infomad_estatProcediment_select" path="estatProcedimentSelect"  cssClass="search-query input-medium form-control select2 select2-hidden-accessible" multiple="true" style="width:100%;" tabindex="-1" aria-hidden="true">
                    <c:forEach var="_entry" items="${__theFilterForm.mapOfValuesForEstatProcediment}">
                      <option value="${_entry.key}" ${fn:contains(__theFilterForm.estatProcedimentSelect, _entry.key)?'selected':''} >${_entry.value}</option>
                    </c:forEach>
              </form:select>
              </div>
              <script>
                $(document).ready(function() {
                    var $select = $('#infomad_estatProcediment_select');
                    $select.select2({
                        closeOnSelect: false
                    });
                    $select.next('.select2-container')
                           .find('[role="combobox"]')
                           .attr('aria-label', "infomad_estatProcediment_select");
                    $select.next('.select2-container')
                           .find('.select2-search__field')
                           .attr('aria-label', "infomad_estatProcediment_select");

                    $('.select2-selection__rendered').css('padding-bottom','5px');
                });
              </script>
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.ESTATAUTORITZACIO)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
              <%-- FILTRE NUMERO SELECT MULTIPLE --%>
              <div class="input-group-prepend" style="padding-top: 5px;padding-right: 24px;">
              <label for="infomad_estatAutoritzacio_select" style="display: inline;">
                 <span class="add-on"><fmt:message key="infoMadrid.estatAutoritzacio" />:</span>
              </label>
              </div>

              <div class="input-group-prepend" style="min-width:200px">
              <form:select id="infomad_estatAutoritzacio_select" path="estatAutoritzacioSelect"  cssClass="search-query input-medium form-control select2 select2-hidden-accessible" multiple="true" style="width:100%;" tabindex="-1" aria-hidden="true">
                    <c:forEach var="_entry" items="${__theFilterForm.mapOfValuesForEstatAutoritzacio}">
                      <option value="${_entry.key}" ${fn:contains(__theFilterForm.estatAutoritzacioSelect, _entry.key)?'selected':''} >${_entry.value}</option>
                    </c:forEach>
              </form:select>
              </div>
              <script>
                $(document).ready(function() {
                    var $select = $('#infomad_estatAutoritzacio_select');
                    $select.select2({
                        closeOnSelect: false
                    });
                    $select.next('.select2-container')
                           .find('[role="combobox"]')
                           .attr('aria-label', "infomad_estatAutoritzacio_select");
                    $select.next('.select2-container')
                           .find('.select2-search__field')
                           .attr('aria-label', "infomad_estatAutoritzacio_select");

                    $('.select2-selection__rendered').css('padding-bottom','5px');
                });
              </script>
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.MISSATGE)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="missatge" style="display: inline;">
              <fmt:message key="infoMadrid.missatge" var="missatge" />
              <fmt:message key="genapp.form.searchby" var="cercapermissatge" >                
                 <fmt:param value="${missatge}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${missatge}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapermissatge}" path="missatge" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.CONSULTA)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="consulta" style="display: inline;">
              <fmt:message key="infoMadrid.consulta" var="consulta" />
              <fmt:message key="genapp.form.searchby" var="cercaperconsulta" >                
                 <fmt:param value="${consulta}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${consulta}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperconsulta}" path="consulta" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.TITULARNOM)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="titularNom" style="display: inline;">
              <fmt:message key="infoMadrid.titularNom" var="titularNom" />
              <fmt:message key="genapp.form.searchby" var="cercapertitularNom" >                
                 <fmt:param value="${titularNom}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${titularNom}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapertitularNom}" path="titularNom" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.TITULARNIF)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="titularNif" style="display: inline;">
              <fmt:message key="infoMadrid.titularNif" var="titularNif" />
              <fmt:message key="genapp.form.searchby" var="cercapertitularNif" >                
                 <fmt:param value="${titularNif}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${titularNif}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapertitularNif}" path="titularNif" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.DATAAUTORITZACIO)}">
<%-- FILTRE DATE-TIME --%>
            <div class="input-group" style="padding-right:24px;padding-bottom:4px;align-items:center;">
              <label id="infoMadrid_dataAutoritzacio_label" style="display: inline;">
              <span class="add-on"><fmt:message key="infoMadrid.dataAutoritzacio" />:</span>
              </label>
              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="dataAutoritzacioDesdeDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataAutoritzacioDesdeDiv" path="dataAutoritzacioDesde"  aria-labelledby="infoMadrid_dataAutoritzacio_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataAutoritzacioDesdeDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataAutoritzacioDesdeDiv').datetimepicker({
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
                <div class="input-group date" id="dataAutoritzacioFinsDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataAutoritzacioFinsDiv" path="dataAutoritzacioFins"  aria-labelledby="infoMadrid_dataAutoritzacio_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataAutoritzacioFinsDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataAutoritzacioFinsDiv').datetimepicker({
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
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.DATAENVIAMENT)}">
<%-- FILTRE DATE-TIME --%>
            <div class="input-group" style="padding-right:24px;padding-bottom:4px;align-items:center;">
              <label id="infoMadrid_dataEnviament_label" style="display: inline;">
              <span class="add-on"><fmt:message key="infoMadrid.dataEnviament" />:</span>
              </label>
              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="dataEnviamentDesdeDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataEnviamentDesdeDiv" path="dataEnviamentDesde"  aria-labelledby="infoMadrid_dataEnviament_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataEnviamentDesdeDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataEnviamentDesdeDiv').datetimepicker({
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
                <div class="input-group date" id="dataEnviamentFinsDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataEnviamentFinsDiv" path="dataEnviamentFins"  aria-labelledby="infoMadrid_dataEnviament_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataEnviamentFinsDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataEnviamentFinsDiv').datetimepicker({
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
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.INTENTS)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="infoMadrid_intents" style="display: inline;">
              <span class="add-on"><fmt:message key="infoMadrid.intents" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="intentsDesde"  aria-labelledby="infoMadrid_intents" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="intentsFins"  aria-labelledby="infoMadrid_intents" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,InfoMadridFields.DATACONSULTA)}">
<%-- FILTRE DATE-TIME --%>
            <div class="input-group" style="padding-right:24px;padding-bottom:4px;align-items:center;">
              <label id="infoMadrid_dataConsulta_label" style="display: inline;">
              <span class="add-on"><fmt:message key="infoMadrid.dataConsulta" />:</span>
              </label>
              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="dataConsultaDesdeDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataConsultaDesdeDiv" path="dataConsultaDesde"  aria-labelledby="infoMadrid_dataConsulta_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataConsultaDesdeDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataConsultaDesdeDiv').datetimepicker({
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
                <div class="input-group date" id="dataConsultaFinsDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataConsultaFinsDiv" path="dataConsultaFins"  aria-labelledby="infoMadrid_dataConsulta_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataConsultaFinsDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataConsultaFinsDiv').datetimepicker({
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
  
