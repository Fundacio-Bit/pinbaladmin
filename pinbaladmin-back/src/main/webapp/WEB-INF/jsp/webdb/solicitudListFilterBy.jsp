<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="SolicitudFields" className="org.fundaciobit.pinbaladmin.model.fields.SolicitudFields"/>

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


        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.SOLICITUDID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_solicitudID" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.solicitudID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="solicitudIDDesde"  aria-labelledby="solicitud_solicitudID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="solicitudIDFins"  aria-labelledby="solicitud_solicitudID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.PROCEDIMENTCODI)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="procedimentCodi" style="display: inline;">
              <fmt:message key="solicitud.procedimentCodi" var="procedimentCodi" />
              <fmt:message key="genapp.form.searchby" var="cercaperprocedimentCodi" >                
                 <fmt:param value="${procedimentCodi}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${procedimentCodi}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperprocedimentCodi}" path="procedimentCodi" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CODIDESCRIPTIU)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="codiDescriptiu" style="display: inline;">
              <fmt:message key="solicitud.codiDescriptiu" var="codiDescriptiu" />
              <fmt:message key="genapp.form.searchby" var="cercapercodiDescriptiu" >                
                 <fmt:param value="${codiDescriptiu}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${codiDescriptiu}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercodiDescriptiu}" path="codiDescriptiu" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.NOTES)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="notes" style="display: inline;">
              <fmt:message key="solicitud.notes" var="notes" />
              <fmt:message key="genapp.form.searchby" var="cercapernotes" >                
                 <fmt:param value="${notes}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${notes}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapernotes}" path="notes" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CODISIACONV)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="codiSiaConv" style="display: inline;">
              <fmt:message key="solicitud.codiSiaConv" var="codiSiaConv" />
              <fmt:message key="genapp.form.searchby" var="cercapercodiSiaConv" >                
                 <fmt:param value="${codiSiaConv}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${codiSiaConv}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercodiSiaConv}" path="codiSiaConv" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.PROCEDIMENTNOM)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="procedimentNom" style="display: inline;">
              <fmt:message key="solicitud.procedimentNom" var="procedimentNom" />
              <fmt:message key="genapp.form.searchby" var="cercaperprocedimentNom" >                
                 <fmt:param value="${procedimentNom}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${procedimentNom}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperprocedimentNom}" path="procedimentNom" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.PROCEDIMENTTIPUS)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="procedimentTipus" style="display: inline;">
              <fmt:message key="solicitud.procedimentTipus" var="procedimentTipus" />
              <fmt:message key="genapp.form.searchby" var="cercaperprocedimentTipus" >                
                 <fmt:param value="${procedimentTipus}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${procedimentTipus}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperprocedimentTipus}" path="procedimentTipus" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.ORGANID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_organid" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.organid" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="organidDesde"  aria-labelledby="solicitud_organid" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="organidFins"  aria-labelledby="solicitud_organid" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.ESTATSOLICITUD)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
              <%-- FILTRE NUMERO SELECT MULTIPLE --%>
              <div class="input-group-prepend" style="padding-top: 5px;padding-right: 24px;">
              <label for="solicitud_estatSolicitud_select" style="display: inline;">
                 <span class="add-on"><fmt:message key="solicitud.estatSolicitud" />:</span>
              </label>
              </div>

              <div class="input-group-prepend" style="min-width:200px">
              <form:select id="solicitud_estatSolicitud_select" path="estatSolicitudSelect"  cssClass="search-query input-medium form-control select2 select2-hidden-accessible" multiple="true" style="width:100%;" tabindex="-1" aria-hidden="true">
                    <c:forEach var="_entry" items="${__theFilterForm.mapOfValuesForEstatSolicitud}">
                      <option value="${_entry.key}" ${fn:contains(__theFilterForm.estatSolicitudSelect, _entry.key)?'selected':''} >${_entry.value}</option>
                    </c:forEach>
              </form:select>
              </div>
              <script>
                $(document).ready(function() {
                    var $select = $('#solicitud_estatSolicitud_select');
                    $select.select2({
                        closeOnSelect: false
                    });
                    $select.next('.select2-container')
                           .find('[role="combobox"]')
                           .attr('aria-label', "solicitud_estatSolicitud_select");
                    $select.next('.select2-container')
                           .find('.select2-search__field')
                           .attr('aria-label', "solicitud_estatSolicitud_select");

                    $('.select2-selection__rendered').css('padding-bottom','5px');
                });
              </script>
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.EXPEDIENTPID)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="expedientPid" style="display: inline;">
              <fmt:message key="solicitud.expedientPid" var="expedientPid" />
              <fmt:message key="genapp.form.searchby" var="cercaperexpedientPid" >                
                 <fmt:param value="${expedientPid}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${expedientPid}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperexpedientPid}" path="expedientPid" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.ENTITATESTATAL)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="entitatEstatal" style="display: inline;">
              <fmt:message key="solicitud.entitatEstatal" var="entitatEstatal" />
              <fmt:message key="genapp.form.searchby" var="cercaperentitatEstatal" >                
                 <fmt:param value="${entitatEstatal}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${entitatEstatal}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperentitatEstatal}" path="entitatEstatal" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.PINFO)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="pinfo" style="display: inline;">
              <fmt:message key="solicitud.pinfo" var="pinfo" />
              <fmt:message key="genapp.form.searchby" var="cercaperpinfo" >                
                 <fmt:param value="${pinfo}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${pinfo}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperpinfo}" path="pinfo" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.DATAINICI)}">
<%-- FILTRE DATE-TIME --%>
            <div class="input-group" style="padding-right:24px;padding-bottom:4px;align-items:center;">
              <label id="solicitud_dataInici_label" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.dataInici" />:</span>
              </label>
              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="dataIniciDesdeDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataIniciDesdeDiv" path="dataIniciDesde"  aria-labelledby="solicitud_dataInici_label"   />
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
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataIniciFinsDiv" path="dataIniciFins"  aria-labelledby="solicitud_dataInici_label"   />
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
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.DATAFI)}">
<%-- FILTRE DATE-TIME --%>
            <div class="input-group" style="padding-right:24px;padding-bottom:4px;align-items:center;">
              <label id="solicitud_dataFi_label" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.dataFi" />:</span>
              </label>
              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="dataFiDesdeDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataFiDesdeDiv" path="dataFiDesde"  aria-labelledby="solicitud_dataFi_label"   />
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
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataFiFinsDiv" path="dataFiFins"  aria-labelledby="solicitud_dataFi_label"   />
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
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.FIRMATDOCSOLICITUD)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_firmatDocSolicitud" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.firmatDocSolicitud" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="firmatDocSolicitudDesde"  aria-labelledby="solicitud_firmatDocSolicitud" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="firmatDocSolicitudFins"  aria-labelledby="solicitud_firmatDocSolicitud" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.PRODUCCIO)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_produccio" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.produccio" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="produccioDesde"  aria-labelledby="solicitud_produccio" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="produccioFins"  aria-labelledby="solicitud_produccio" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.DENOMINACIO)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="denominacio" style="display: inline;">
              <fmt:message key="solicitud.denominacio" var="denominacio" />
              <fmt:message key="genapp.form.searchby" var="cercaperdenominacio" >                
                 <fmt:param value="${denominacio}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${denominacio}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperdenominacio}" path="denominacio" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.DIR3)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="dir3" style="display: inline;">
              <fmt:message key="solicitud.dir3" var="dir3" />
              <fmt:message key="genapp.form.searchby" var="cercaperdir3" >                
                 <fmt:param value="${dir3}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${dir3}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperdir3}" path="dir3" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.NIF)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="nif" style="display: inline;">
              <fmt:message key="solicitud.nif" var="nif" />
              <fmt:message key="genapp.form.searchby" var="cercapernif" >                
                 <fmt:param value="${nif}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${nif}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapernif}" path="nif" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CREADOR)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="creador" style="display: inline;">
              <fmt:message key="solicitud.creador" var="creador" />
              <fmt:message key="genapp.form.searchby" var="cercapercreador" >                
                 <fmt:param value="${creador}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${creador}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercreador}" path="creador" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.OPERADOR)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="operador" style="display: inline;">
              <fmt:message key="solicitud.operador" var="operador" />
              <fmt:message key="genapp.form.searchby" var="cercaperoperador" >                
                 <fmt:param value="${operador}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${operador}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperoperador}" path="operador" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.ESTATPINBAL)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
              <%-- FILTRE NUMERO SELECT MULTIPLE --%>
              <div class="input-group-prepend" style="padding-top: 5px;padding-right: 24px;">
              <label for="solicitud_estatpinbal_select" style="display: inline;">
                 <span class="add-on"><fmt:message key="solicitud.estatpinbal" />:</span>
              </label>
              </div>

              <div class="input-group-prepend" style="min-width:200px">
              <form:select id="solicitud_estatpinbal_select" path="estatpinbalSelect"  cssClass="search-query input-medium form-control select2 select2-hidden-accessible" multiple="true" style="width:100%;" tabindex="-1" aria-hidden="true">
                    <c:forEach var="_entry" items="${__theFilterForm.mapOfValuesForEstatpinbal}">
                      <option value="${_entry.key}" ${fn:contains(__theFilterForm.estatpinbalSelect, _entry.key)?'selected':''} >${_entry.value}</option>
                    </c:forEach>
              </form:select>
              </div>
              <script>
                $(document).ready(function() {
                    var $select = $('#solicitud_estatpinbal_select');
                    $select.select2({
                        closeOnSelect: false
                    });
                    $select.next('.select2-container')
                           .find('[role="combobox"]')
                           .attr('aria-label', "solicitud_estatpinbal_select");
                    $select.next('.select2-container')
                           .find('.select2-search__field')
                           .attr('aria-label', "solicitud_estatpinbal_select");

                    $('.select2-selection__rendered').css('padding-bottom','5px');
                });
              </script>
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CONSENTIMENT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="consentiment" style="display: inline;">
              <fmt:message key="solicitud.consentiment" var="consentiment" />
              <fmt:message key="genapp.form.searchby" var="cercaperconsentiment" >                
                 <fmt:param value="${consentiment}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${consentiment}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperconsentiment}" path="consentiment" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.URLCONSENTIMENT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="urlconsentiment" style="display: inline;">
              <fmt:message key="solicitud.urlconsentiment" var="urlconsentiment" />
              <fmt:message key="genapp.form.searchby" var="cercaperurlconsentiment" >                
                 <fmt:param value="${urlconsentiment}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${urlconsentiment}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperurlconsentiment}" path="urlconsentiment" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CONSENTIMENTADJUNT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="consentimentadjunt" style="display: inline;">
              <fmt:message key="solicitud.consentimentadjunt" var="consentimentadjunt" />
              <fmt:message key="genapp.form.searchby" var="cercaperconsentimentadjunt" >                
                 <fmt:param value="${consentimentadjunt}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${consentimentadjunt}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperconsentimentadjunt}" path="consentimentadjunt" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.PORTAFIBID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_portafibID" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.portafibID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="portafibIDDesde"  aria-labelledby="solicitud_portafibID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="portafibIDFins"  aria-labelledby="solicitud_portafibID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.INFOMADRIDID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_infomadridid" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.infomadridid" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="infomadrididDesde"  aria-labelledby="solicitud_infomadridid" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="infomadrididFins"  aria-labelledby="solicitud_infomadridid" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.DATACADUCITAT)}">
<%-- FILTRE DATE-TIME --%>
            <div class="input-group" style="padding-right:24px;padding-bottom:4px;align-items:center;">
              <label id="solicitud_dataCaducitat_label" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.dataCaducitat" />:</span>
              </label>
              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="dataCaducitatDesdeDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataCaducitatDesdeDiv" path="dataCaducitatDesde"  aria-labelledby="solicitud_dataCaducitat_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataCaducitatDesdeDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataCaducitatDesdeDiv').datetimepicker({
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
                <div class="input-group date" id="dataCaducitatFinsDiv" data-target-input="nearest">
                      <form:input  cssClass="form-control datetimepicker-input"  data-target="#dataCaducitatFinsDiv" path="dataCaducitatFins"  aria-labelledby="solicitud_dataCaducitat_label"   />
                    <c:if test="${!false}" >
                    <div class="input-group-append"  data-target="#dataCaducitatFinsDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#dataCaducitatFinsDiv').datetimepicker({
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
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CONTACTETITULARID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_contacteTitularID" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.contacteTitularID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="contacteTitularIDDesde"  aria-labelledby="solicitud_contacteTitularID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="contacteTitularIDFins"  aria-labelledby="solicitud_contacteTitularID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.SOLICITUDFUSIONADAID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_solicitudFusionadaID" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.solicitudFusionadaID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="solicitudFusionadaIDDesde"  aria-labelledby="solicitud_solicitudFusionadaID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="solicitudFusionadaIDFins"  aria-labelledby="solicitud_solicitudFusionadaID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CONTACTEPERSONAID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_contactePersonaID" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.contactePersonaID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="contactePersonaIDDesde"  aria-labelledby="solicitud_contactePersonaID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="contactePersonaIDFins"  aria-labelledby="solicitud_contactePersonaID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CONTACTERESPONSABLEID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_contacteResponsableID" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.contacteResponsableID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="contacteResponsableIDDesde"  aria-labelledby="solicitud_contacteResponsableID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="contacteResponsableIDFins"  aria-labelledby="solicitud_contacteResponsableID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CONTACTESOLICITANTID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_contacteSolicitantID" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.contacteSolicitantID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="contacteSolicitantIDDesde"  aria-labelledby="solicitud_contacteSolicitantID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="contacteSolicitantIDFins"  aria-labelledby="solicitud_contacteSolicitantID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CONTACTEGESTAUTID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_contacteGestAutID" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.contacteGestAutID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="contacteGestAutIDDesde"  aria-labelledby="solicitud_contacteGestAutID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="contacteGestAutIDFins"  aria-labelledby="solicitud_contacteGestAutID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CONTACTEAUDITORIAID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_contacteAuditoriaID" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.contacteAuditoriaID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="contacteAuditoriaIDDesde"  aria-labelledby="solicitud_contacteAuditoriaID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="contacteAuditoriaIDFins"  aria-labelledby="solicitud_contacteAuditoriaID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.CONTACTETECNICID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="solicitud_contacteTecnicID" style="display: inline;">
              <span class="add-on"><fmt:message key="solicitud.contacteTecnicID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="contacteTecnicIDDesde"  aria-labelledby="solicitud_contacteTecnicID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="contacteTecnicIDFins"  aria-labelledby="solicitud_contacteTecnicID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.TITULARFIRMANIFOLD)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="titularFirmaNifOld" style="display: inline;">
              <fmt:message key="solicitud.titularFirmaNifOld" var="titularFirmaNifOld" />
              <fmt:message key="genapp.form.searchby" var="cercapertitularFirmaNifOld" >                
                 <fmt:param value="${titularFirmaNifOld}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${titularFirmaNifOld}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapertitularFirmaNifOld}" path="titularFirmaNifOld" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.PERSONACONTACTEOLD)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="personacontacteold" style="display: inline;">
              <fmt:message key="solicitud.personacontacteold" var="personacontacteold" />
              <fmt:message key="genapp.form.searchby" var="cercaperpersonacontacteold" >                
                 <fmt:param value="${personacontacteold}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${personacontacteold}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperpersonacontacteold}" path="personacontacteold" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.PERSONACONTACTEEMAILOLD)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="personacontacteemailold" style="display: inline;">
              <fmt:message key="solicitud.personacontacteemailold" var="personacontacteemailold" />
              <fmt:message key="genapp.form.searchby" var="cercaperpersonacontacteemailold" >                
                 <fmt:param value="${personacontacteemailold}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${personacontacteemailold}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperpersonacontacteemailold}" path="personacontacteemailold" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.RESPONSABLEPROCNOMOLD)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="responsableprocnomold" style="display: inline;">
              <fmt:message key="solicitud.responsableprocnomold" var="responsableprocnomold" />
              <fmt:message key="genapp.form.searchby" var="cercaperresponsableprocnomold" >                
                 <fmt:param value="${responsableprocnomold}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${responsableprocnomold}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperresponsableprocnomold}" path="responsableprocnomold" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.RESPONSABLEPROCEMAILOLD)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="responsableprocemailold" style="display: inline;">
              <fmt:message key="solicitud.responsableprocemailold" var="responsableprocemailold" />
              <fmt:message key="genapp.form.searchby" var="cercaperresponsableprocemailold" >                
                 <fmt:param value="${responsableprocemailold}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${responsableprocemailold}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperresponsableprocemailold}" path="responsableprocemailold" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.TITULARFIRMANOMOLD)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="titularfirmanomold" style="display: inline;">
              <fmt:message key="solicitud.titularfirmanomold" var="titularfirmanomold" />
              <fmt:message key="genapp.form.searchby" var="cercapertitularfirmanomold" >                
                 <fmt:param value="${titularfirmanomold}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${titularfirmanomold}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapertitularfirmanomold}" path="titularfirmanomold" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,SolicitudFields.TITULARFIRMAEMAILOLD)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="titularfirmaemailold" style="display: inline;">
              <fmt:message key="solicitud.titularfirmaemailold" var="titularfirmaemailold" />
              <fmt:message key="genapp.form.searchby" var="cercapertitularfirmaemailold" >                
                 <fmt:param value="${titularfirmaemailold}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${titularfirmaemailold}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapertitularfirmaemailold}" path="titularfirmaemailold" />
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
  
