<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="IncidenciaTecnicaFields" className="org.fundaciobit.pinbaladmin.model.fields.IncidenciaTecnicaFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.TITOL)}">
        <tr id="incidenciaTecnica_titol_rowid">
          <td id="incidenciaTecnica_titol_columnlabelid">
            <label for="incidenciaTecnica.titol">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.TITOL])?'incidenciaTecnica.titol':__theForm.labels[IncidenciaTecnicaFields.TITOL]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.TITOL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.TITOL]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_titol_columnvalueid">
            <form:errors path="incidenciaTecnica.titol" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.TITOL)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.TITOL)? ' uneditable-input' : ''}"  style="" maxlength="255" path="incidenciaTecnica.titol"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.DESCRIPCIO)}">
        <tr id="incidenciaTecnica_descripcio_rowid">
          <td id="incidenciaTecnica_descripcio_columnlabelid">
            <label for="incidenciaTecnica.descripcio">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.DESCRIPCIO])?'incidenciaTecnica.descripcio':__theForm.labels[IncidenciaTecnicaFields.DESCRIPCIO]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.DESCRIPCIO]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.DESCRIPCIO]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_descripcio_columnvalueid">
              <form:errors path="incidenciaTecnica.descripcio" cssClass="errorField alert alert-danger" />
  <table style="width:100%">
  <tr>
  <td>
       <form:textarea rows="3" wrap="soft" style="overflow:auto;display: inline;resize:both;" cssClass="form-control col-md-9-optional" readonly="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.DESCRIPCIO)? 'true' : 'false'}" path="incidenciaTecnica.descripcio"  required="required"  aria-required="true"  />
   </td>
   <td style="width:40px">
      <div id="dropdownMenuButton_descripcio" style="vertical-align:top;display:inline;position:relative;">
        <button  class="btn btn-secondary btn-sm dropdown-toggle" type="button" style="margin-left:0px;" aria-label="Opcions de format"><span class="caret"></span></button>
        <div id="dropdownMenuContainer_descripcio" class="dropdown-menu dropdown-menu-right">
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('incidenciaTecnica.descripcio'); ta.wrap='off';" >No Wrap</a>
          <a class="dropdown-item"  href="#" onclick="javascript:var ta=document.getElementById('incidenciaTecnica.descripcio'); ta.wrap='soft';">Soft Wrap</a>
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('incidenciaTecnica.descripcio'); ta.wrap='hard';">Hard Wrap</a>
        </div>
      </div>
      <script>
			$('#dropdownMenuButton_descripcio').on('click', function(){
					var valor = ($('#dropdownMenuContainer_descripcio').css('display') != 'none') ? 'none' : 'block';
                 $('#dropdownMenuContainer_descripcio').css('display', valor);
                 return false;
				});
      </script>   </td>
   </tr>
   </table>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.DATAINICI)}">
        <tr id="incidenciaTecnica_dataInici_rowid">
          <td id="incidenciaTecnica_dataInici_columnlabelid">
            <label for="incidenciaTecnica.dataInici">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.DATAINICI])?'incidenciaTecnica.dataInici':__theForm.labels[IncidenciaTecnicaFields.DATAINICI]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.DATAINICI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.DATAINICI]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_dataInici_columnvalueid">
    <form:errors path="incidenciaTecnica.dataInici" cssClass="errorField alert alert-danger" />
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="incidenciaTecnica_dataIniciDiv" data-target-input="nearest">
                      <form:input readonly="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.DATAINICI)? 'true' : 'false'}" cssClass="form-control datetimepicker-input"  data-target="#incidenciaTecnica_dataIniciDiv" path="incidenciaTecnica.dataInici"   required="required"  aria-required="true"  />
                    <c:if test="${!gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.DATAINICI)}" >
                    <div class="input-group-append"  data-target="#incidenciaTecnica_dataIniciDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#incidenciaTecnica_dataIniciDiv').datetimepicker({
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.DATAFI)}">
        <tr id="incidenciaTecnica_dataFi_rowid">
          <td id="incidenciaTecnica_dataFi_columnlabelid">
            <label for="incidenciaTecnica.dataFi">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.DATAFI])?'incidenciaTecnica.dataFi':__theForm.labels[IncidenciaTecnicaFields.DATAFI]}" />
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.DATAFI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.DATAFI]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_dataFi_columnvalueid">
    <form:errors path="incidenciaTecnica.dataFi" cssClass="errorField alert alert-danger" />
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="incidenciaTecnica_dataFiDiv" data-target-input="nearest">
                      <form:input readonly="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.DATAFI)? 'true' : 'false'}" cssClass="form-control datetimepicker-input"  data-target="#incidenciaTecnica_dataFiDiv" path="incidenciaTecnica.dataFi"   />
                    <c:if test="${!gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.DATAFI)}" >
                    <div class="input-group-append"  data-target="#incidenciaTecnica_dataFiDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#incidenciaTecnica_dataFiDiv').datetimepicker({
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.ESTAT)}">
        <tr id="incidenciaTecnica_estat_rowid">
          <td id="incidenciaTecnica_estat_columnlabelid">
            <label for="incidenciaTecnica.estat">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.ESTAT])?'incidenciaTecnica.estat':__theForm.labels[IncidenciaTecnicaFields.ESTAT]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.ESTAT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.ESTAT]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_estat_columnvalueid">
          <form:errors path="incidenciaTecnica.estat" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.ESTAT)}" >
          <form:hidden path="incidenciaTecnica.estat"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.incidenciaTecnica.estat,__theForm.listOfValuesForEstat)}" aria-label="incidenciaTecnica.estat"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.ESTAT)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="incidenciaTecnica.estat" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeEstat == 'function') {  onChangeEstat(this); };">


            <c:forEach items="${__theForm.listOfValuesForEstat}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.TIPUS)}">
        <tr id="incidenciaTecnica_tipus_rowid">
          <td id="incidenciaTecnica_tipus_columnlabelid">
            <label for="incidenciaTecnica.tipus">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.TIPUS])?'incidenciaTecnica.tipus':__theForm.labels[IncidenciaTecnicaFields.TIPUS]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.TIPUS]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.TIPUS]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_tipus_columnvalueid">
          <form:errors path="incidenciaTecnica.tipus" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.TIPUS)}" >
          <form:hidden path="incidenciaTecnica.tipus"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.incidenciaTecnica.tipus,__theForm.listOfValuesForTipus)}" aria-label="incidenciaTecnica.tipus"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.TIPUS)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="incidenciaTecnica.tipus" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeTipus == 'function') {  onChangeTipus(this); };">


            <c:forEach items="${__theForm.listOfValuesForTipus}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.CONTACTENOM)}">
        <tr id="incidenciaTecnica_contacteNom_rowid">
          <td id="incidenciaTecnica_contacteNom_columnlabelid">
            <label for="incidenciaTecnica.contacteNom">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.CONTACTENOM])?'incidenciaTecnica.contacteNom':__theForm.labels[IncidenciaTecnicaFields.CONTACTENOM]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.CONTACTENOM]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.CONTACTENOM]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_contacteNom_columnvalueid">
            <form:errors path="incidenciaTecnica.contacteNom" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CONTACTENOM)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CONTACTENOM)? ' uneditable-input' : ''}"  style="" maxlength="255" path="incidenciaTecnica.contacteNom"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.ORGANID)}">
        <tr id="incidenciaTecnica_organid_rowid">
          <td id="incidenciaTecnica_organid_columnlabelid">
            <label for="incidenciaTecnica.organid">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.ORGANID])?'incidenciaTecnica.organid':__theForm.labels[IncidenciaTecnicaFields.ORGANID]}" />
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.ORGANID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.ORGANID]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_organid_columnvalueid">
          <form:errors path="incidenciaTecnica.organid" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.ORGANID)}" >
          <form:hidden path="incidenciaTecnica.organid"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.incidenciaTecnica.organid,__theForm.listOfOrganForOrganid)}" aria-label="incidenciaTecnica.organid"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.ORGANID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="incidenciaTecnica.organid" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeOrganid == 'function') {  onChangeOrganid(this); };">


            <c:forEach items="${__theForm.listOfOrganForOrganid}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.incidenciaTecnica.organid }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.incidenciaTecnica.organid }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.NOMENTITAT)}">
        <tr id="incidenciaTecnica_nomEntitat_rowid">
          <td id="incidenciaTecnica_nomEntitat_columnlabelid">
            <label for="incidenciaTecnica.nomEntitat">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.NOMENTITAT])?'incidenciaTecnica.nomEntitat':__theForm.labels[IncidenciaTecnicaFields.NOMENTITAT]}" />
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.NOMENTITAT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.NOMENTITAT]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_nomEntitat_columnvalueid">
            <form:errors path="incidenciaTecnica.nomEntitat" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.NOMENTITAT)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.NOMENTITAT)? ' uneditable-input' : ''}"  style="" maxlength="255" path="incidenciaTecnica.nomEntitat"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.CONTACTEEMAIL)}">
        <tr id="incidenciaTecnica_contacteEmail_rowid">
          <td id="incidenciaTecnica_contacteEmail_columnlabelid">
            <label for="incidenciaTecnica.contacteEmail">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.CONTACTEEMAIL])?'incidenciaTecnica.contacteEmail':__theForm.labels[IncidenciaTecnicaFields.CONTACTEEMAIL]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.CONTACTEEMAIL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.CONTACTEEMAIL]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_contacteEmail_columnvalueid">
            <form:errors path="incidenciaTecnica.contacteEmail" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CONTACTEEMAIL)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CONTACTEEMAIL)? ' uneditable-input' : ''}"  style="" maxlength="100" path="incidenciaTecnica.contacteEmail"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.CONTACTETELEFON)}">
        <tr id="incidenciaTecnica_contacteTelefon_rowid">
          <td id="incidenciaTecnica_contacteTelefon_columnlabelid">
            <label for="incidenciaTecnica.contacteTelefon">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.CONTACTETELEFON])?'incidenciaTecnica.contacteTelefon':__theForm.labels[IncidenciaTecnicaFields.CONTACTETELEFON]}" />
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.CONTACTETELEFON]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.CONTACTETELEFON]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_contacteTelefon_columnvalueid">
            <form:errors path="incidenciaTecnica.contacteTelefon" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CONTACTETELEFON)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CONTACTETELEFON)? ' uneditable-input' : ''}"  style="" maxlength="100" path="incidenciaTecnica.contacteTelefon"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.CAIDIDENTIFICADORCONSULTA)}">
        <tr id="incidenciaTecnica_caidIdentificadorConsulta_rowid">
          <td id="incidenciaTecnica_caidIdentificadorConsulta_columnlabelid">
            <label for="incidenciaTecnica.caidIdentificadorConsulta">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.CAIDIDENTIFICADORCONSULTA])?'incidenciaTecnica.caidIdentificadorConsulta':__theForm.labels[IncidenciaTecnicaFields.CAIDIDENTIFICADORCONSULTA]}" />
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.CAIDIDENTIFICADORCONSULTA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.CAIDIDENTIFICADORCONSULTA]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_caidIdentificadorConsulta_columnvalueid">
            <form:errors path="incidenciaTecnica.caidIdentificadorConsulta" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CAIDIDENTIFICADORCONSULTA)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CAIDIDENTIFICADORCONSULTA)? ' uneditable-input' : ''}"  style="" maxlength="100" path="incidenciaTecnica.caidIdentificadorConsulta"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.CAIDNUMEROSEGUIMENT)}">
        <tr id="incidenciaTecnica_caidNumeroSeguiment_rowid">
          <td id="incidenciaTecnica_caidNumeroSeguiment_columnlabelid">
            <label for="incidenciaTecnica.caidNumeroSeguiment">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.CAIDNUMEROSEGUIMENT])?'incidenciaTecnica.caidNumeroSeguiment':__theForm.labels[IncidenciaTecnicaFields.CAIDNUMEROSEGUIMENT]}" />
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.CAIDNUMEROSEGUIMENT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.CAIDNUMEROSEGUIMENT]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_caidNumeroSeguiment_columnvalueid">
            <form:errors path="incidenciaTecnica.caidNumeroSeguiment" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CAIDNUMEROSEGUIMENT)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CAIDNUMEROSEGUIMENT)? ' uneditable-input' : ''}"  style="" maxlength="100" path="incidenciaTecnica.caidNumeroSeguiment"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.CREADOR)}">
        <tr id="incidenciaTecnica_creador_rowid">
          <td id="incidenciaTecnica_creador_columnlabelid">
            <label for="incidenciaTecnica.creador">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.CREADOR])?'incidenciaTecnica.creador':__theForm.labels[IncidenciaTecnicaFields.CREADOR]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.CREADOR]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.CREADOR]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_creador_columnvalueid">
          <form:errors path="incidenciaTecnica.creador" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CREADOR)}" >
          <form:hidden path="incidenciaTecnica.creador"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.incidenciaTecnica.creador,__theForm.listOfValuesForCreador)}" aria-label="incidenciaTecnica.creador"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.CREADOR)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="incidenciaTecnica.creador" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeCreador == 'function') {  onChangeCreador(this); };">


            <c:forEach items="${__theForm.listOfValuesForCreador}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,IncidenciaTecnicaFields.OPERADOR)}">
        <tr id="incidenciaTecnica_operador_rowid">
          <td id="incidenciaTecnica_operador_columnlabelid">
            <label for="incidenciaTecnica.operador">
              <fmt:message key="${(empty __theForm.labels[IncidenciaTecnicaFields.OPERADOR])?'incidenciaTecnica.operador':__theForm.labels[IncidenciaTecnicaFields.OPERADOR]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[IncidenciaTecnicaFields.OPERADOR]}">
              <i class="fas fa-info-circle" title="${__theForm.help[IncidenciaTecnicaFields.OPERADOR]}" ></i>
              </c:if>
            </td>
          <td id="incidenciaTecnica_operador_columnvalueid">
          <form:errors path="incidenciaTecnica.operador" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.OPERADOR)}" >
          <form:hidden path="incidenciaTecnica.operador"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.incidenciaTecnica.operador,__theForm.listOfValuesForOperador)}" aria-label="incidenciaTecnica.operador"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,IncidenciaTecnicaFields.OPERADOR)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="incidenciaTecnica.operador" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeOperador == 'function') {  onChangeOperador(this); };">


            <c:forEach items="${__theForm.listOfValuesForOperador}" var="tmp">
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
        
