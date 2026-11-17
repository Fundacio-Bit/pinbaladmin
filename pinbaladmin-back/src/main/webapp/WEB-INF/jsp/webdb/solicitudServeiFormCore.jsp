<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="SolicitudServeiFields" className="org.fundaciobit.pinbaladmin.model.fields.SolicitudServeiFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.SOLICITUDID)}">
        <tr id="solicitudServei_solicitudID_rowid">
          <td id="solicitudServei_solicitudID_columnlabelid">
            <label for="solicitudServei.solicitudID">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.SOLICITUDID])?'solicitudServei.solicitudID':__theForm.labels[SolicitudServeiFields.SOLICITUDID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.SOLICITUDID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.SOLICITUDID]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_solicitudID_columnvalueid">
          <form:errors path="solicitudServei.solicitudID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.SOLICITUDID)}" >
          <form:hidden path="solicitudServei.solicitudID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.solicitudServei.solicitudID,__theForm.listOfSolicitudForSolicitudID)}" aria-label="solicitudServei.solicitudID"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.SOLICITUDID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="solicitudServei.solicitudID" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeSolicitudID == 'function') {  onChangeSolicitudID(this); };">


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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.SERVEIID)}">
        <tr id="solicitudServei_serveiID_rowid">
          <td id="solicitudServei_serveiID_columnlabelid">
            <label for="solicitudServei.serveiID">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.SERVEIID])?'solicitudServei.serveiID':__theForm.labels[SolicitudServeiFields.SERVEIID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.SERVEIID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.SERVEIID]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_serveiID_columnvalueid">
          <form:errors path="solicitudServei.serveiID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.SERVEIID)}" >
          <form:hidden path="solicitudServei.serveiID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.solicitudServei.serveiID,__theForm.listOfServeiForServeiID)}" aria-label="solicitudServei.serveiID"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.SERVEIID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="solicitudServei.serveiID" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeServeiID == 'function') {  onChangeServeiID(this); };">


            <c:forEach items="${__theForm.listOfServeiForServeiID}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.ESTATSOLICITUDSERVEIID)}">
        <tr id="solicitudServei_estatSolicitudServeiID_rowid">
          <td id="solicitudServei_estatSolicitudServeiID_columnlabelid">
            <label for="solicitudServei.estatSolicitudServeiID">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.ESTATSOLICITUDSERVEIID])?'solicitudServei.estatSolicitudServeiID':__theForm.labels[SolicitudServeiFields.ESTATSOLICITUDSERVEIID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.ESTATSOLICITUDSERVEIID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.ESTATSOLICITUDSERVEIID]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_estatSolicitudServeiID_columnvalueid">
          <form:errors path="solicitudServei.estatSolicitudServeiID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ESTATSOLICITUDSERVEIID)}" >
          <form:hidden path="solicitudServei.estatSolicitudServeiID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.solicitudServei.estatSolicitudServeiID,__theForm.listOfValuesForEstatSolicitudServeiID)}" aria-label="solicitudServei.estatSolicitudServeiID"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ESTATSOLICITUDSERVEIID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="solicitudServei.estatSolicitudServeiID" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeEstatSolicitudServeiID == 'function') {  onChangeEstatSolicitudServeiID(this); };">


            <c:forEach items="${__theForm.listOfValuesForEstatSolicitudServeiID}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.ENLLAZNORMALEGAL)}">
        <tr id="solicitudServei_enllazNormaLegal_rowid">
          <td id="solicitudServei_enllazNormaLegal_columnlabelid">
            <label for="solicitudServei.enllazNormaLegal">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.ENLLAZNORMALEGAL])?'solicitudServei.enllazNormaLegal':__theForm.labels[SolicitudServeiFields.ENLLAZNORMALEGAL]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.ENLLAZNORMALEGAL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.ENLLAZNORMALEGAL]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_enllazNormaLegal_columnvalueid">
           <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ENLLAZNORMALEGAL)}">

             <c:if test="${ not empty __theForm.solicitudServei.enllazNormaLegal}">
               <a href="${__theForm.solicitudServei.enllazNormaLegal}" target="_blank">${__theForm.solicitudServei.enllazNormaLegal}</a>

             </c:if>
           </c:if>

           <c:if test="${not (gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ENLLAZNORMALEGAL))}">

            <form:errors path="solicitudServei.enllazNormaLegal" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ENLLAZNORMALEGAL)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ENLLAZNORMALEGAL)? ' uneditable-input' : ''}"  style="" maxlength="255" path="solicitudServei.enllazNormaLegal"   />

           </c:if>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.TIPUSCONSENTIMENT)}">
        <tr id="solicitudServei_tipusConsentiment_rowid">
          <td id="solicitudServei_tipusConsentiment_columnlabelid">
            <label for="solicitudServei.tipusConsentiment">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.TIPUSCONSENTIMENT])?'solicitudServei.tipusConsentiment':__theForm.labels[SolicitudServeiFields.TIPUSCONSENTIMENT]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.TIPUSCONSENTIMENT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.TIPUSCONSENTIMENT]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_tipusConsentiment_columnvalueid">
          <form:errors path="solicitudServei.tipusConsentiment" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.TIPUSCONSENTIMENT)}" >
          <form:hidden path="solicitudServei.tipusConsentiment"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.solicitudServei.tipusConsentiment,__theForm.listOfValuesForTipusConsentiment)}" aria-label="solicitudServei.tipusConsentiment"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.TIPUSCONSENTIMENT)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="solicitudServei.tipusConsentiment" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeTipusConsentiment == 'function') {  onChangeTipusConsentiment(this); };">


            <c:forEach items="${__theForm.listOfValuesForTipusConsentiment}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.solicitudServei.tipusConsentiment }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.solicitudServei.tipusConsentiment }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.CONSENTIMENT)}">
        <tr id="solicitudServei_consentiment_rowid">
          <td id="solicitudServei_consentiment_columnlabelid">
            <label for="solicitudServei.consentiment">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.CONSENTIMENT])?'solicitudServei.consentiment':__theForm.labels[SolicitudServeiFields.CONSENTIMENT]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.CONSENTIMENT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.CONSENTIMENT]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_consentiment_columnvalueid">
          <form:errors path="solicitudServei.consentiment" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.CONSENTIMENT)}" >
          <form:hidden path="solicitudServei.consentiment"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.solicitudServei.consentiment,__theForm.listOfValuesForConsentiment)}" aria-label="solicitudServei.consentiment"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.CONSENTIMENT)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="solicitudServei.consentiment" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeConsentiment == 'function') {  onChangeConsentiment(this); };">


            <c:forEach items="${__theForm.listOfValuesForConsentiment}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.ENLLAZCONSENTIMENT)}">
        <tr id="solicitudServei_enllazConsentiment_rowid">
          <td id="solicitudServei_enllazConsentiment_columnlabelid">
            <label for="solicitudServei.enllazConsentiment">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.ENLLAZCONSENTIMENT])?'solicitudServei.enllazConsentiment':__theForm.labels[SolicitudServeiFields.ENLLAZCONSENTIMENT]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.ENLLAZCONSENTIMENT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.ENLLAZCONSENTIMENT]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_enllazConsentiment_columnvalueid">
           <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ENLLAZCONSENTIMENT)}">

             <c:if test="${ not empty __theForm.solicitudServei.enllazConsentiment}">
               <a href="${__theForm.solicitudServei.enllazConsentiment}" target="_blank">${__theForm.solicitudServei.enllazConsentiment}</a>

             </c:if>
           </c:if>

           <c:if test="${not (gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ENLLAZCONSENTIMENT))}">

            <form:errors path="solicitudServei.enllazConsentiment" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ENLLAZCONSENTIMENT)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ENLLAZCONSENTIMENT)? ' uneditable-input' : ''}"  style="" maxlength="255" path="solicitudServei.enllazConsentiment"   />

           </c:if>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.NOTES)}">
        <tr id="solicitudServei_notes_rowid">
          <td id="solicitudServei_notes_columnlabelid">
            <label for="solicitudServei.notes">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.NOTES])?'solicitudServei.notes':__theForm.labels[SolicitudServeiFields.NOTES]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.NOTES]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.NOTES]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_notes_columnvalueid">
              <form:errors path="solicitudServei.notes" cssClass="errorField alert alert-danger" />
  <table style="width:100%">
  <tr>
  <td>
       <form:textarea rows="3" wrap="soft" style="overflow:auto;display: inline;resize:both;" cssClass="form-control col-md-9-optional" readonly="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.NOTES)? 'true' : 'false'}" path="solicitudServei.notes"  />
   </td>
   <td style="width:40px">
      <div id="dropdownMenuButton_notes" style="vertical-align:top;display:inline;position:relative;">
        <button  class="btn btn-secondary btn-sm dropdown-toggle" type="button" style="margin-left:0px;" aria-label="Opcions de format"><span class="caret"></span></button>
        <div id="dropdownMenuContainer_notes" class="dropdown-menu dropdown-menu-right">
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('solicitudServei.notes'); ta.wrap='off';" >No Wrap</a>
          <a class="dropdown-item"  href="#" onclick="javascript:var ta=document.getElementById('solicitudServei.notes'); ta.wrap='soft';">Soft Wrap</a>
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('solicitudServei.notes'); ta.wrap='hard';">Hard Wrap</a>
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.CADUCA)}">
        <tr id="solicitudServei_caduca_rowid">
          <td id="solicitudServei_caduca_columnlabelid">
            <label for="solicitudServei.caduca">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.CADUCA])?'solicitudServei.caduca':__theForm.labels[SolicitudServeiFields.CADUCA]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.CADUCA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.CADUCA]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_caduca_columnvalueid">
          <form:errors path="solicitudServei.caduca" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.CADUCA)}" >
          <form:hidden path="solicitudServei.caduca"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.solicitudServei.caduca,__theForm.listOfValuesForCaduca)}" aria-label="solicitudServei.caduca"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.CADUCA)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="solicitudServei.caduca" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeCaduca == 'function') {  onChangeCaduca(this); };">


            <c:forEach items="${__theForm.listOfValuesForCaduca}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.solicitudServei.caduca }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.solicitudServei.caduca }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.FECHACADUCA)}">
        <tr id="solicitudServei_fechaCaduca_rowid">
          <td id="solicitudServei_fechaCaduca_columnlabelid">
            <label for="solicitudServei.fechaCaduca">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.FECHACADUCA])?'solicitudServei.fechaCaduca':__theForm.labels[SolicitudServeiFields.FECHACADUCA]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.FECHACADUCA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.FECHACADUCA]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_fechaCaduca_columnvalueid">
            <form:errors path="solicitudServei.fechaCaduca" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FECHACADUCA)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FECHACADUCA)? ' uneditable-input' : ''}"  style="" maxlength="255" path="solicitudServei.fechaCaduca"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.NORMALEGAL)}">
        <tr id="solicitudServei_normaLegal_rowid">
          <td id="solicitudServei_normaLegal_columnlabelid">
            <label for="solicitudServei.normaLegal">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.NORMALEGAL])?'solicitudServei.normaLegal':__theForm.labels[SolicitudServeiFields.NORMALEGAL]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.NORMALEGAL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.NORMALEGAL]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_normaLegal_columnvalueid">
              <form:errors path="solicitudServei.normaLegal" cssClass="errorField alert alert-danger" />
  <table style="width:100%">
  <tr>
  <td>
       <form:textarea rows="3" wrap="soft" style="overflow:auto;display: inline;resize:both;" cssClass="form-control col-md-9-optional" readonly="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.NORMALEGAL)? 'true' : 'false'}" path="solicitudServei.normaLegal"  />
   </td>
   <td style="width:40px">
      <div id="dropdownMenuButton_normaLegal" style="vertical-align:top;display:inline;position:relative;">
        <button  class="btn btn-secondary btn-sm dropdown-toggle" type="button" style="margin-left:0px;" aria-label="Opcions de format"><span class="caret"></span></button>
        <div id="dropdownMenuContainer_normaLegal" class="dropdown-menu dropdown-menu-right">
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('solicitudServei.normaLegal'); ta.wrap='off';" >No Wrap</a>
          <a class="dropdown-item"  href="#" onclick="javascript:var ta=document.getElementById('solicitudServei.normaLegal'); ta.wrap='soft';">Soft Wrap</a>
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('solicitudServei.normaLegal'); ta.wrap='hard';">Hard Wrap</a>
        </div>
      </div>
      <script>
			$('#dropdownMenuButton_normaLegal').on('click', function(){
					var valor = ($('#dropdownMenuContainer_normaLegal').css('display') != 'none') ? 'none' : 'block';
                 $('#dropdownMenuContainer_normaLegal').css('display', valor);
                 return false;
				});
      </script>   </td>
   </tr>
   </table>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.FITXERNORMAID)}">
        <tr id="solicitudServei_fitxernormaID_rowid">
          <td id="solicitudServei_fitxernormaID_columnlabelid">
            <label for="solicitudServei.fitxernormaID">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.FITXERNORMAID])?'solicitudServei.fitxernormaID':__theForm.labels[SolicitudServeiFields.FITXERNORMAID]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.FITXERNORMAID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.FITXERNORMAID]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_fitxernormaID_columnvalueid">
              <form:errors path="solicitudServei.fitxernormaID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FITXERNORMAID)}" >
              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.solicitudServei.fitxernorma)}"/>">${__theForm.solicitudServei.fitxernorma.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FITXERNORMAID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="solicitudServei.fitxernormaID" name="fitxernormaID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FITXERNORMAID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="fitxernormaID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.solicitudServei.fitxernorma}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.solicitudServei.fitxernorma}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxernormaID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.solicitudServei.fitxernorma)}"/>">${__theForm.solicitudServei.fitxernorma.nom}</a>
</small>
                  </span>
                  <span class="input-group-text" >
                        <form:checkbox id="fitxernormaIDDelete" path="fitxernormaIDDelete"/>
                        <label style="margin-bottom:0px" for="fitxernormaIDDelete">
                        <small style="color:#000">&nbsp;<fmt:message key="genapp.form.file.delete"/></small>
                        </label>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxernormaID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#solicitudServei\\.fitxernormaID').on('change', function(){
						var ruta = $('#solicitudServei\\.fitxernormaID').val(); 
						var rutaArray = ruta.split('\\');
						$('#fitxernormaID-custom-file-label').css('display','block');
						$('#fitxernormaID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#fitxernormaID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.ARTICLES)}">
        <tr id="solicitudServei_articles_rowid">
          <td id="solicitudServei_articles_columnlabelid">
            <label for="solicitudServei.articles">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.ARTICLES])?'solicitudServei.articles':__theForm.labels[SolicitudServeiFields.ARTICLES]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.ARTICLES]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.ARTICLES]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_articles_columnvalueid">
            <form:errors path="solicitudServei.articles" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ARTICLES)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ARTICLES)? ' uneditable-input' : ''}"  style="" maxlength="255" path="solicitudServei.articles"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.NORMA2)}">
        <tr id="solicitudServei_norma2_rowid">
          <td id="solicitudServei_norma2_columnlabelid">
            <label for="solicitudServei.norma2">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.NORMA2])?'solicitudServei.norma2':__theForm.labels[SolicitudServeiFields.NORMA2]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.NORMA2]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.NORMA2]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_norma2_columnvalueid">
            <form:errors path="solicitudServei.norma2" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.NORMA2)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.NORMA2)? ' uneditable-input' : ''}"  style="" maxlength="240" path="solicitudServei.norma2"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.FITXERNORMA2ID)}">
        <tr id="solicitudServei_fitxernorma2ID_rowid">
          <td id="solicitudServei_fitxernorma2ID_columnlabelid">
            <label for="solicitudServei.fitxernorma2ID">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.FITXERNORMA2ID])?'solicitudServei.fitxernorma2ID':__theForm.labels[SolicitudServeiFields.FITXERNORMA2ID]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.FITXERNORMA2ID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.FITXERNORMA2ID]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_fitxernorma2ID_columnvalueid">
              <form:errors path="solicitudServei.fitxernorma2ID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FITXERNORMA2ID)}" >
              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.solicitudServei.fitxernorma2)}"/>">${__theForm.solicitudServei.fitxernorma2.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FITXERNORMA2ID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="solicitudServei.fitxernorma2ID" name="fitxernorma2ID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FITXERNORMA2ID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="fitxernorma2ID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.solicitudServei.fitxernorma2}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.solicitudServei.fitxernorma2}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxernorma2ID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.solicitudServei.fitxernorma2)}"/>">${__theForm.solicitudServei.fitxernorma2.nom}</a>
</small>
                  </span>
                  <span class="input-group-text" >
                        <form:checkbox id="fitxernorma2IDDelete" path="fitxernorma2IDDelete"/>
                        <label style="margin-bottom:0px" for="fitxernorma2IDDelete">
                        <small style="color:#000">&nbsp;<fmt:message key="genapp.form.file.delete"/></small>
                        </label>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxernorma2ID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#solicitudServei\\.fitxernorma2ID').on('change', function(){
						var ruta = $('#solicitudServei\\.fitxernorma2ID').val(); 
						var rutaArray = ruta.split('\\');
						$('#fitxernorma2ID-custom-file-label').css('display','block');
						$('#fitxernorma2ID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#fitxernorma2ID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.ARTICLES2)}">
        <tr id="solicitudServei_articles2_rowid">
          <td id="solicitudServei_articles2_columnlabelid">
            <label for="solicitudServei.articles2">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.ARTICLES2])?'solicitudServei.articles2':__theForm.labels[SolicitudServeiFields.ARTICLES2]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.ARTICLES2]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.ARTICLES2]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_articles2_columnvalueid">
            <form:errors path="solicitudServei.articles2" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ARTICLES2)? 'true' : 'false'}" cssClass="w-75 form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ARTICLES2)? ' uneditable-input' : ''}"  style="" maxlength="60" path="solicitudServei.articles2"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.NORMA3)}">
        <tr id="solicitudServei_norma3_rowid">
          <td id="solicitudServei_norma3_columnlabelid">
            <label for="solicitudServei.norma3">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.NORMA3])?'solicitudServei.norma3':__theForm.labels[SolicitudServeiFields.NORMA3]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.NORMA3]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.NORMA3]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_norma3_columnvalueid">
            <form:errors path="solicitudServei.norma3" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.NORMA3)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.NORMA3)? ' uneditable-input' : ''}"  style="" maxlength="240" path="solicitudServei.norma3"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.FITXERNORMA3ID)}">
        <tr id="solicitudServei_fitxernorma3ID_rowid">
          <td id="solicitudServei_fitxernorma3ID_columnlabelid">
            <label for="solicitudServei.fitxernorma3ID">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.FITXERNORMA3ID])?'solicitudServei.fitxernorma3ID':__theForm.labels[SolicitudServeiFields.FITXERNORMA3ID]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.FITXERNORMA3ID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.FITXERNORMA3ID]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_fitxernorma3ID_columnvalueid">
              <form:errors path="solicitudServei.fitxernorma3ID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FITXERNORMA3ID)}" >
              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.solicitudServei.fitxernorma3)}"/>">${__theForm.solicitudServei.fitxernorma3.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FITXERNORMA3ID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="solicitudServei.fitxernorma3ID" name="fitxernorma3ID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.FITXERNORMA3ID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="fitxernorma3ID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.solicitudServei.fitxernorma3}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.solicitudServei.fitxernorma3}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxernorma3ID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.solicitudServei.fitxernorma3)}"/>">${__theForm.solicitudServei.fitxernorma3.nom}</a>
</small>
                  </span>
                  <span class="input-group-text" >
                        <form:checkbox id="fitxernorma3IDDelete" path="fitxernorma3IDDelete"/>
                        <label style="margin-bottom:0px" for="fitxernorma3IDDelete">
                        <small style="color:#000">&nbsp;<fmt:message key="genapp.form.file.delete"/></small>
                        </label>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxernorma3ID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#solicitudServei\\.fitxernorma3ID').on('change', function(){
						var ruta = $('#solicitudServei\\.fitxernorma3ID').val(); 
						var rutaArray = ruta.split('\\');
						$('#fitxernorma3ID-custom-file-label').css('display','block');
						$('#fitxernorma3ID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#fitxernorma3ID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SolicitudServeiFields.ARTICLES3)}">
        <tr id="solicitudServei_articles3_rowid">
          <td id="solicitudServei_articles3_columnlabelid">
            <label for="solicitudServei.articles3">
              <fmt:message key="${(empty __theForm.labels[SolicitudServeiFields.ARTICLES3])?'solicitudServei.articles3':__theForm.labels[SolicitudServeiFields.ARTICLES3]}" />
             </label>
              <c:if test="${not empty __theForm.help[SolicitudServeiFields.ARTICLES3]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SolicitudServeiFields.ARTICLES3]}" ></i>
              </c:if>
            </td>
          <td id="solicitudServei_articles3_columnvalueid">
            <form:errors path="solicitudServei.articles3" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ARTICLES3)? 'true' : 'false'}" cssClass="w-75 form-control  ${gen:contains(__theForm.readOnlyFields ,SolicitudServeiFields.ARTICLES3)? ' uneditable-input' : ''}"  style="" maxlength="60" path="solicitudServei.articles3"   />

           </td>
        </tr>
        </c:if>
        
