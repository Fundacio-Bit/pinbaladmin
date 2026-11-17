<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="ModificacioSolicitudFields" className="org.fundaciobit.pinbaladmin.model.fields.ModificacioSolicitudFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.SOLICITUDID)}">
        <tr id="modificacioSolicitud_solicitudID_rowid">
          <td id="modificacioSolicitud_solicitudID_columnlabelid">
            <label for="modificacioSolicitud.solicitudID">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.SOLICITUDID])?'modificacioSolicitud.solicitudID':__theForm.labels[ModificacioSolicitudFields.SOLICITUDID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.SOLICITUDID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.SOLICITUDID]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_solicitudID_columnvalueid">
          <form:errors path="modificacioSolicitud.solicitudID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.SOLICITUDID)}" >
          <form:hidden path="modificacioSolicitud.solicitudID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.solicitudID,__theForm.listOfSolicitudForSolicitudID)}" aria-label="modificacioSolicitud.solicitudID"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.SOLICITUDID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.solicitudID" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeSolicitudID == 'function') {  onChangeSolicitudID(this); };">


            <c:forEach items="${__theForm.listOfSolicitudForSolicitudID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.PROCEDIMENTCODI)}">
        <tr id="modificacioSolicitud_procedimentCodi_rowid">
          <td id="modificacioSolicitud_procedimentCodi_columnlabelid">
            <label for="modificacioSolicitud.procedimentCodi">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.PROCEDIMENTCODI])?'modificacioSolicitud.procedimentCodi':__theForm.labels[ModificacioSolicitudFields.PROCEDIMENTCODI]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.PROCEDIMENTCODI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.PROCEDIMENTCODI]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_procedimentCodi_columnvalueid">
            <form:errors path="modificacioSolicitud.procedimentCodi" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.PROCEDIMENTCODI)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.PROCEDIMENTCODI)? ' uneditable-input' : ''}"  style="" maxlength="255" path="modificacioSolicitud.procedimentCodi"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.PROCEDIMENTNOM)}">
        <tr id="modificacioSolicitud_procedimentNom_rowid">
          <td id="modificacioSolicitud_procedimentNom_columnlabelid">
            <label for="modificacioSolicitud.procedimentNom">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.PROCEDIMENTNOM])?'modificacioSolicitud.procedimentNom':__theForm.labels[ModificacioSolicitudFields.PROCEDIMENTNOM]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.PROCEDIMENTNOM]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.PROCEDIMENTNOM]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_procedimentNom_columnvalueid">
            <form:errors path="modificacioSolicitud.procedimentNom" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.PROCEDIMENTNOM)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.PROCEDIMENTNOM)? ' uneditable-input' : ''}"  style="" maxlength="2000" path="modificacioSolicitud.procedimentNom"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.CODISIANOU)}">
        <tr id="modificacioSolicitud_codiSiaNou_rowid">
          <td id="modificacioSolicitud_codiSiaNou_columnlabelid">
            <label for="modificacioSolicitud.codiSiaNou">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.CODISIANOU])?'modificacioSolicitud.codiSiaNou':__theForm.labels[ModificacioSolicitudFields.CODISIANOU]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.CODISIANOU]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.CODISIANOU]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_codiSiaNou_columnvalueid">
            <form:errors path="modificacioSolicitud.codiSiaNou" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CODISIANOU)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CODISIANOU)? ' uneditable-input' : ''}"  style="" maxlength="255" path="modificacioSolicitud.codiSiaNou"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.ESTATID)}">
        <tr id="modificacioSolicitud_estatID_rowid">
          <td id="modificacioSolicitud_estatID_columnlabelid">
            <label for="modificacioSolicitud.estatID">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.ESTATID])?'modificacioSolicitud.estatID':__theForm.labels[ModificacioSolicitudFields.ESTATID]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.ESTATID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.ESTATID]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_estatID_columnvalueid">
          <form:errors path="modificacioSolicitud.estatID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.ESTATID)}" >
          <form:hidden path="modificacioSolicitud.estatID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.estatID,__theForm.listOfValuesForEstatID)}" aria-label="modificacioSolicitud.estatID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.ESTATID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.estatID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeEstatID == 'function') {  onChangeEstatID(this); };">


            <c:forEach items="${__theForm.listOfValuesForEstatID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.modificacioSolicitud.estatID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.modificacioSolicitud.estatID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.DATAINICI)}">
        <tr id="modificacioSolicitud_dataInici_rowid">
          <td id="modificacioSolicitud_dataInici_columnlabelid">
            <label for="modificacioSolicitud.dataInici">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.DATAINICI])?'modificacioSolicitud.dataInici':__theForm.labels[ModificacioSolicitudFields.DATAINICI]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.DATAINICI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.DATAINICI]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_dataInici_columnvalueid">
    <form:errors path="modificacioSolicitud.dataInici" cssClass="errorField alert alert-danger" />
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="modificacioSolicitud_dataIniciDiv" data-target-input="nearest">
                      <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.DATAINICI)? 'true' : 'false'}" cssClass="form-control datetimepicker-input"  data-target="#modificacioSolicitud_dataIniciDiv" path="modificacioSolicitud.dataInici"   />
                    <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.DATAINICI)}" >
                    <div class="input-group-append"  data-target="#modificacioSolicitud_dataIniciDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#modificacioSolicitud_dataIniciDiv').datetimepicker({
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
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.DATAFI)}">
        <tr id="modificacioSolicitud_dataFi_rowid">
          <td id="modificacioSolicitud_dataFi_columnlabelid">
            <label for="modificacioSolicitud.dataFi">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.DATAFI])?'modificacioSolicitud.dataFi':__theForm.labels[ModificacioSolicitudFields.DATAFI]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.DATAFI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.DATAFI]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_dataFi_columnvalueid">
    <form:errors path="modificacioSolicitud.dataFi" cssClass="errorField alert alert-danger" />
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="modificacioSolicitud_dataFiDiv" data-target-input="nearest">
                      <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.DATAFI)? 'true' : 'false'}" cssClass="form-control datetimepicker-input"  data-target="#modificacioSolicitud_dataFiDiv" path="modificacioSolicitud.dataFi"   />
                    <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.DATAFI)}" >
                    <div class="input-group-append"  data-target="#modificacioSolicitud_dataFiDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#modificacioSolicitud_dataFiDiv').datetimepicker({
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
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.PROCEDIMENTTIPUS)}">
        <tr id="modificacioSolicitud_procedimentTipus_rowid">
          <td id="modificacioSolicitud_procedimentTipus_columnlabelid">
            <label for="modificacioSolicitud.procedimentTipus">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.PROCEDIMENTTIPUS])?'modificacioSolicitud.procedimentTipus':__theForm.labels[ModificacioSolicitudFields.PROCEDIMENTTIPUS]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.PROCEDIMENTTIPUS]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.PROCEDIMENTTIPUS]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_procedimentTipus_columnvalueid">
          <form:errors path="modificacioSolicitud.procedimentTipus" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.PROCEDIMENTTIPUS)}" >
          <form:hidden path="modificacioSolicitud.procedimentTipus"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.procedimentTipus,__theForm.listOfValuesForProcedimentTipus)}" aria-label="modificacioSolicitud.procedimentTipus"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.PROCEDIMENTTIPUS)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.procedimentTipus" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeProcedimentTipus == 'function') {  onChangeProcedimentTipus(this); };">


            <c:forEach items="${__theForm.listOfValuesForProcedimentTipus}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.modificacioSolicitud.procedimentTipus }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.modificacioSolicitud.procedimentTipus }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.NOTES)}">
        <tr id="modificacioSolicitud_notes_rowid">
          <td id="modificacioSolicitud_notes_columnlabelid">
            <label for="modificacioSolicitud.notes">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.NOTES])?'modificacioSolicitud.notes':__theForm.labels[ModificacioSolicitudFields.NOTES]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.NOTES]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.NOTES]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_notes_columnvalueid">
              <form:errors path="modificacioSolicitud.notes" cssClass="errorField alert alert-danger" />
  <table style="width:100%">
  <tr>
  <td>
       <form:textarea rows="3" wrap="soft" style="overflow:auto;display: inline;resize:both;" cssClass="form-control col-md-9-optional" readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.NOTES)? 'true' : 'false'}" path="modificacioSolicitud.notes"  />
   </td>
   <td style="width:40px">
      <div id="dropdownMenuButton_notes" style="vertical-align:top;display:inline;position:relative;">
        <button  class="btn btn-secondary btn-sm dropdown-toggle" type="button" style="margin-left:0px;" aria-label="Opcions de format"><span class="caret"></span></button>
        <div id="dropdownMenuContainer_notes" class="dropdown-menu dropdown-menu-right">
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('modificacioSolicitud.notes'); ta.wrap='off';" >No Wrap</a>
          <a class="dropdown-item"  href="#" onclick="javascript:var ta=document.getElementById('modificacioSolicitud.notes'); ta.wrap='soft';">Soft Wrap</a>
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('modificacioSolicitud.notes'); ta.wrap='hard';">Hard Wrap</a>
        </div>
      </div>
      <script>
			$('#dropdownMenuButton_notes').on('click', function(){
					var valor = ($('#dropdownMenuContainer_notes').css('display') != 'none') ? 'none' : 'block';
                 $('#dropdownMenuContainer_notes').css('display', valor);
                 return false;
				});
      </script>   </td>
   </tr>
   </table>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.ORGANID)}">
        <tr id="modificacioSolicitud_organID_rowid">
          <td id="modificacioSolicitud_organID_columnlabelid">
            <label for="modificacioSolicitud.organID">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.ORGANID])?'modificacioSolicitud.organID':__theForm.labels[ModificacioSolicitudFields.ORGANID]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.ORGANID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.ORGANID]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_organID_columnvalueid">
          <form:errors path="modificacioSolicitud.organID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.ORGANID)}" >
          <form:hidden path="modificacioSolicitud.organID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.organID,__theForm.listOfOrganForOrganID)}" aria-label="modificacioSolicitud.organID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.ORGANID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.organID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeOrganID == 'function') {  onChangeOrganID(this); };">


            <c:forEach items="${__theForm.listOfOrganForOrganID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.modificacioSolicitud.organID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.modificacioSolicitud.organID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.RESPONSABLEPROCNOM)}">
        <tr id="modificacioSolicitud_responsableProcNom_rowid">
          <td id="modificacioSolicitud_responsableProcNom_columnlabelid">
            <label for="modificacioSolicitud.responsableProcNom">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.RESPONSABLEPROCNOM])?'modificacioSolicitud.responsableProcNom':__theForm.labels[ModificacioSolicitudFields.RESPONSABLEPROCNOM]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.RESPONSABLEPROCNOM]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.RESPONSABLEPROCNOM]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_responsableProcNom_columnvalueid">
            <form:errors path="modificacioSolicitud.responsableProcNom" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.RESPONSABLEPROCNOM)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.RESPONSABLEPROCNOM)? ' uneditable-input' : ''}"  style="" maxlength="255" path="modificacioSolicitud.responsableProcNom"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.RESPONSABLEPROCEMAIL)}">
        <tr id="modificacioSolicitud_responsableProceMail_rowid">
          <td id="modificacioSolicitud_responsableProceMail_columnlabelid">
            <label for="modificacioSolicitud.responsableProceMail">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.RESPONSABLEPROCEMAIL])?'modificacioSolicitud.responsableProceMail':__theForm.labels[ModificacioSolicitudFields.RESPONSABLEPROCEMAIL]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.RESPONSABLEPROCEMAIL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.RESPONSABLEPROCEMAIL]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_responsableProceMail_columnvalueid">
            <form:errors path="modificacioSolicitud.responsableProceMail" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.RESPONSABLEPROCEMAIL)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.RESPONSABLEPROCEMAIL)? ' uneditable-input' : ''}"  style="" maxlength="255" path="modificacioSolicitud.responsableProceMail"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.CONSENTIMENT)}">
        <tr id="modificacioSolicitud_consentiment_rowid">
          <td id="modificacioSolicitud_consentiment_columnlabelid">
            <label for="modificacioSolicitud.consentiment">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.CONSENTIMENT])?'modificacioSolicitud.consentiment':__theForm.labels[ModificacioSolicitudFields.CONSENTIMENT]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.CONSENTIMENT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.CONSENTIMENT]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_consentiment_columnvalueid">
          <form:errors path="modificacioSolicitud.consentiment" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONSENTIMENT)}" >
          <form:hidden path="modificacioSolicitud.consentiment"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.consentiment,__theForm.listOfValuesForConsentiment)}" aria-label="modificacioSolicitud.consentiment"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONSENTIMENT)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.consentiment" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeConsentiment == 'function') {  onChangeConsentiment(this); };">


            <c:forEach items="${__theForm.listOfValuesForConsentiment}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.modificacioSolicitud.consentiment }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.modificacioSolicitud.consentiment }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.DOCCONSENTIMENTID)}">
        <tr id="modificacioSolicitud_doCconsentimentID_rowid">
          <td id="modificacioSolicitud_doCconsentimentID_columnlabelid">
            <label for="modificacioSolicitud.doCconsentimentID">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.DOCCONSENTIMENTID])?'modificacioSolicitud.doCconsentimentID':__theForm.labels[ModificacioSolicitudFields.DOCCONSENTIMENTID]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.DOCCONSENTIMENTID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.DOCCONSENTIMENTID]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_doCconsentimentID_columnvalueid">
              <form:errors path="modificacioSolicitud.doCconsentimentID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.DOCCONSENTIMENTID)}" >
              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.modificacioSolicitud.doCconsentiment)}"/>">${__theForm.modificacioSolicitud.doCconsentiment.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.DOCCONSENTIMENTID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="modificacioSolicitud.doCconsentimentID" name="doCconsentimentID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.DOCCONSENTIMENTID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="doCconsentimentID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.modificacioSolicitud.doCconsentiment}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.modificacioSolicitud.doCconsentiment}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="doCconsentimentID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.modificacioSolicitud.doCconsentiment)}"/>">${__theForm.modificacioSolicitud.doCconsentiment.nom}</a>
</small>
                  </span>
                  <span class="input-group-text" >
                        <form:checkbox id="doCconsentimentIDDelete" path="doCconsentimentIDDelete"/>
                        <label style="margin-bottom:0px" for="doCconsentimentIDDelete">
                        <small style="color:#000">&nbsp;<fmt:message key="genapp.form.file.delete"/></small>
                        </label>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="doCconsentimentID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#modificacioSolicitud\\.doCconsentimentID').on('change', function(){
						var ruta = $('#modificacioSolicitud\\.doCconsentimentID').val(); 
						var rutaArray = ruta.split('\\');
						$('#doCconsentimentID-custom-file-label').css('display','block');
						$('#doCconsentimentID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#doCconsentimentID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.SOLICITANTNOM)}">
        <tr id="modificacioSolicitud_solicitantNom_rowid">
          <td id="modificacioSolicitud_solicitantNom_columnlabelid">
            <label for="modificacioSolicitud.solicitantNom">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.SOLICITANTNOM])?'modificacioSolicitud.solicitantNom':__theForm.labels[ModificacioSolicitudFields.SOLICITANTNOM]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.SOLICITANTNOM]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.SOLICITANTNOM]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_solicitantNom_columnvalueid">
            <form:errors path="modificacioSolicitud.solicitantNom" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.SOLICITANTNOM)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.SOLICITANTNOM)? ' uneditable-input' : ''}"  style="" maxlength="255" path="modificacioSolicitud.solicitantNom"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.SOLICITANTNIF)}">
        <tr id="modificacioSolicitud_solicitantNif_rowid">
          <td id="modificacioSolicitud_solicitantNif_columnlabelid">
            <label for="modificacioSolicitud.solicitantNif">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.SOLICITANTNIF])?'modificacioSolicitud.solicitantNif':__theForm.labels[ModificacioSolicitudFields.SOLICITANTNIF]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.SOLICITANTNIF]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.SOLICITANTNIF]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_solicitantNif_columnvalueid">
            <form:errors path="modificacioSolicitud.solicitantNif" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.SOLICITANTNIF)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.SOLICITANTNIF)? ' uneditable-input' : ''}"  style="" maxlength="255" path="modificacioSolicitud.solicitantNif"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.SOLICITANTMAIL)}">
        <tr id="modificacioSolicitud_solicitantMail_rowid">
          <td id="modificacioSolicitud_solicitantMail_columnlabelid">
            <label for="modificacioSolicitud.solicitantMail">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.SOLICITANTMAIL])?'modificacioSolicitud.solicitantMail':__theForm.labels[ModificacioSolicitudFields.SOLICITANTMAIL]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.SOLICITANTMAIL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.SOLICITANTMAIL]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_solicitantMail_columnvalueid">
            <form:errors path="modificacioSolicitud.solicitantMail" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.SOLICITANTMAIL)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.SOLICITANTMAIL)? ' uneditable-input' : ''}"  style="" maxlength="255" path="modificacioSolicitud.solicitantMail"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.SOLICITANTUSERNAME)}">
        <tr id="modificacioSolicitud_solicitantUsername_rowid">
          <td id="modificacioSolicitud_solicitantUsername_columnlabelid">
            <label for="modificacioSolicitud.solicitantUsername">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.SOLICITANTUSERNAME])?'modificacioSolicitud.solicitantUsername':__theForm.labels[ModificacioSolicitudFields.SOLICITANTUSERNAME]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.SOLICITANTUSERNAME]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.SOLICITANTUSERNAME]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_solicitantUsername_columnvalueid">
            <form:errors path="modificacioSolicitud.solicitantUsername" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.SOLICITANTUSERNAME)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.SOLICITANTUSERNAME)? ' uneditable-input' : ''}"  style="" maxlength="255" path="modificacioSolicitud.solicitantUsername"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.ESTATMODIFICACIO)}">
        <tr id="modificacioSolicitud_estatModificacio_rowid">
          <td id="modificacioSolicitud_estatModificacio_columnlabelid">
            <label for="modificacioSolicitud.estatModificacio">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.ESTATMODIFICACIO])?'modificacioSolicitud.estatModificacio':__theForm.labels[ModificacioSolicitudFields.ESTATMODIFICACIO]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.ESTATMODIFICACIO]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.ESTATMODIFICACIO]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_estatModificacio_columnvalueid">
          <form:errors path="modificacioSolicitud.estatModificacio" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.ESTATMODIFICACIO)}" >
          <form:hidden path="modificacioSolicitud.estatModificacio"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.estatModificacio,__theForm.listOfValuesForEstatModificacio)}" aria-label="modificacioSolicitud.estatModificacio"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.ESTATMODIFICACIO)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.estatModificacio" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeEstatModificacio == 'function') {  onChangeEstatModificacio(this); };">


            <c:forEach items="${__theForm.listOfValuesForEstatModificacio}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.modificacioSolicitud.estatModificacio }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.modificacioSolicitud.estatModificacio }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.CONTACTENOM)}">
        <tr id="modificacioSolicitud_contactenom_rowid">
          <td id="modificacioSolicitud_contactenom_columnlabelid">
            <label for="modificacioSolicitud.contactenom">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.CONTACTENOM])?'modificacioSolicitud.contactenom':__theForm.labels[ModificacioSolicitudFields.CONTACTENOM]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.CONTACTENOM]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.CONTACTENOM]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_contactenom_columnvalueid">
            <form:errors path="modificacioSolicitud.contactenom" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTENOM)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTENOM)? ' uneditable-input' : ''}"  style="" maxlength="255" path="modificacioSolicitud.contactenom"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.CONTACTEMAIL)}">
        <tr id="modificacioSolicitud_contactemail_rowid">
          <td id="modificacioSolicitud_contactemail_columnlabelid">
            <label for="modificacioSolicitud.contactemail">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.CONTACTEMAIL])?'modificacioSolicitud.contactemail':__theForm.labels[ModificacioSolicitudFields.CONTACTEMAIL]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.CONTACTEMAIL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.CONTACTEMAIL]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_contactemail_columnvalueid">
            <form:errors path="modificacioSolicitud.contactemail" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTEMAIL)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTEMAIL)? ' uneditable-input' : ''}"  style="" maxlength="255" path="modificacioSolicitud.contactemail"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.ESMENA)}">
        <tr id="modificacioSolicitud_esmena_rowid">
          <td id="modificacioSolicitud_esmena_columnlabelid">
            <label for="modificacioSolicitud.esmena">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.ESMENA])?'modificacioSolicitud.esmena':__theForm.labels[ModificacioSolicitudFields.ESMENA]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.ESMENA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.ESMENA]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_esmena_columnvalueid">
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.ESMENA)}" >
              <form:errors  path="modificacioSolicitud.esmena" cssClass="errorField alert alert-danger" />
<fieldset>
<legend class="sr-only">Evitar errors d'Accessibilitat</legend>
              <form:checkbox cssClass="" onclick="javascript:return ${ gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.ESMENA)? 'false' : 'true'}" id="modificacioSolicitud.esmena" path="modificacioSolicitud.esmena"   />
</fieldset>
          </c:if>
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.ESMENA)}" >
                <fmt:message key="genapp.checkbox.${__theForm.modificacioSolicitud.esmena}" />
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.CONTACTETITULARID)}">
        <tr id="modificacioSolicitud_contacteTitularID_rowid">
          <td id="modificacioSolicitud_contacteTitularID_columnlabelid">
            <label for="modificacioSolicitud.contacteTitularID">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.CONTACTETITULARID])?'modificacioSolicitud.contacteTitularID':__theForm.labels[ModificacioSolicitudFields.CONTACTETITULARID]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.CONTACTETITULARID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.CONTACTETITULARID]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_contacteTitularID_columnvalueid">
          <form:errors path="modificacioSolicitud.contacteTitularID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTETITULARID)}" >
          <form:hidden path="modificacioSolicitud.contacteTitularID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.contacteTitularID,__theForm.listOfContacteForContacteTitularID)}" aria-label="modificacioSolicitud.contacteTitularID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTETITULARID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.contacteTitularID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeContacteTitularID == 'function') {  onChangeContacteTitularID(this); };">


            <c:forEach items="${__theForm.listOfContacteForContacteTitularID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.modificacioSolicitud.contacteTitularID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.modificacioSolicitud.contacteTitularID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.CONTACTESOLICITANTID)}">
        <tr id="modificacioSolicitud_contacteSolicitantID_rowid">
          <td id="modificacioSolicitud_contacteSolicitantID_columnlabelid">
            <label for="modificacioSolicitud.contacteSolicitantID">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.CONTACTESOLICITANTID])?'modificacioSolicitud.contacteSolicitantID':__theForm.labels[ModificacioSolicitudFields.CONTACTESOLICITANTID]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.CONTACTESOLICITANTID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.CONTACTESOLICITANTID]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_contacteSolicitantID_columnvalueid">
          <form:errors path="modificacioSolicitud.contacteSolicitantID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTESOLICITANTID)}" >
          <form:hidden path="modificacioSolicitud.contacteSolicitantID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.contacteSolicitantID,__theForm.listOfContacteForContacteSolicitantID)}" aria-label="modificacioSolicitud.contacteSolicitantID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTESOLICITANTID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.contacteSolicitantID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeContacteSolicitantID == 'function') {  onChangeContacteSolicitantID(this); };">


            <c:forEach items="${__theForm.listOfContacteForContacteSolicitantID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.modificacioSolicitud.contacteSolicitantID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.modificacioSolicitud.contacteSolicitantID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.CONTACTEGESTAUTID)}">
        <tr id="modificacioSolicitud_contacteGestAutID_rowid">
          <td id="modificacioSolicitud_contacteGestAutID_columnlabelid">
            <label for="modificacioSolicitud.contacteGestAutID">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.CONTACTEGESTAUTID])?'modificacioSolicitud.contacteGestAutID':__theForm.labels[ModificacioSolicitudFields.CONTACTEGESTAUTID]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.CONTACTEGESTAUTID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.CONTACTEGESTAUTID]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_contacteGestAutID_columnvalueid">
          <form:errors path="modificacioSolicitud.contacteGestAutID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTEGESTAUTID)}" >
          <form:hidden path="modificacioSolicitud.contacteGestAutID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.contacteGestAutID,__theForm.listOfContacteForContacteGestAutID)}" aria-label="modificacioSolicitud.contacteGestAutID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTEGESTAUTID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.contacteGestAutID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeContacteGestAutID == 'function') {  onChangeContacteGestAutID(this); };">


            <c:forEach items="${__theForm.listOfContacteForContacteGestAutID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.modificacioSolicitud.contacteGestAutID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.modificacioSolicitud.contacteGestAutID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.CONTACTEAUDITORIAID)}">
        <tr id="modificacioSolicitud_contacteAuditoriaID_rowid">
          <td id="modificacioSolicitud_contacteAuditoriaID_columnlabelid">
            <label for="modificacioSolicitud.contacteAuditoriaID">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.CONTACTEAUDITORIAID])?'modificacioSolicitud.contacteAuditoriaID':__theForm.labels[ModificacioSolicitudFields.CONTACTEAUDITORIAID]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.CONTACTEAUDITORIAID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.CONTACTEAUDITORIAID]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_contacteAuditoriaID_columnvalueid">
          <form:errors path="modificacioSolicitud.contacteAuditoriaID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTEAUDITORIAID)}" >
          <form:hidden path="modificacioSolicitud.contacteAuditoriaID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.contacteAuditoriaID,__theForm.listOfContacteForContacteAuditoriaID)}" aria-label="modificacioSolicitud.contacteAuditoriaID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTEAUDITORIAID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.contacteAuditoriaID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeContacteAuditoriaID == 'function') {  onChangeContacteAuditoriaID(this); };">


            <c:forEach items="${__theForm.listOfContacteForContacteAuditoriaID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.modificacioSolicitud.contacteAuditoriaID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.modificacioSolicitud.contacteAuditoriaID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,ModificacioSolicitudFields.CONTACTETECNICID)}">
        <tr id="modificacioSolicitud_contacteTecnicID_rowid">
          <td id="modificacioSolicitud_contacteTecnicID_columnlabelid">
            <label for="modificacioSolicitud.contacteTecnicID">
              <fmt:message key="${(empty __theForm.labels[ModificacioSolicitudFields.CONTACTETECNICID])?'modificacioSolicitud.contacteTecnicID':__theForm.labels[ModificacioSolicitudFields.CONTACTETECNICID]}" />
             </label>
              <c:if test="${not empty __theForm.help[ModificacioSolicitudFields.CONTACTETECNICID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[ModificacioSolicitudFields.CONTACTETECNICID]}" ></i>
              </c:if>
            </td>
          <td id="modificacioSolicitud_contacteTecnicID_columnvalueid">
          <form:errors path="modificacioSolicitud.contacteTecnicID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTETECNICID)}" >
          <form:hidden path="modificacioSolicitud.contacteTecnicID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.modificacioSolicitud.contacteTecnicID,__theForm.listOfContacteForContacteTecnicID)}" aria-label="modificacioSolicitud.contacteTecnicID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,ModificacioSolicitudFields.CONTACTETECNICID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="modificacioSolicitud.contacteTecnicID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeContacteTecnicID == 'function') {  onChangeContacteTecnicID(this); };">


            <c:forEach items="${__theForm.listOfContacteForContacteTecnicID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.modificacioSolicitud.contacteTecnicID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.modificacioSolicitud.contacteTecnicID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
