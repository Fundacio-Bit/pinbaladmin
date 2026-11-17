<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="TramitCDadesCesiFields" className="org.fundaciobit.pinbaladmin.model.fields.TramitCDadesCesiFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.TRAMITID)}">
        <tr id="tramitCDadesCesi_tramitid_rowid">
          <td id="tramitCDadesCesi_tramitid_columnlabelid">
            <label for="tramitCDadesCesi.tramitid">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.TRAMITID])?'tramitCDadesCesi.tramitid':__theForm.labels[TramitCDadesCesiFields.TRAMITID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.TRAMITID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.TRAMITID]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_tramitid_columnvalueid">
          <form:errors path="tramitCDadesCesi.tramitid" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.TRAMITID)}" >
          <form:hidden path="tramitCDadesCesi.tramitid"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.tramitCDadesCesi.tramitid,__theForm.listOfTramitAPersAutForTramitid)}" aria-label="tramitCDadesCesi.tramitid"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.TRAMITID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="tramitCDadesCesi.tramitid" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeTramitid == 'function') {  onChangeTramitid(this); };">


            <c:forEach items="${__theForm.listOfTramitAPersAutForTramitid}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.ORGANID)}">
        <tr id="tramitCDadesCesi_organID_rowid">
          <td id="tramitCDadesCesi_organID_columnlabelid">
            <label for="tramitCDadesCesi.organID">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.ORGANID])?'tramitCDadesCesi.organID':__theForm.labels[TramitCDadesCesiFields.ORGANID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.ORGANID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.ORGANID]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_organID_columnvalueid">
            <form:errors path="tramitCDadesCesi.organID" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.ORGANID)? 'true' : 'false'}" cssClass="w-25 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.ORGANID)? ' uneditable-input' : ''}"  style=""  path="tramitCDadesCesi.organID"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.ORGANARRELID)}">
        <tr id="tramitCDadesCesi_organArrelID_rowid">
          <td id="tramitCDadesCesi_organArrelID_columnlabelid">
            <label for="tramitCDadesCesi.organArrelID">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.ORGANARRELID])?'tramitCDadesCesi.organArrelID':__theForm.labels[TramitCDadesCesiFields.ORGANARRELID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.ORGANARRELID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.ORGANARRELID]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_organArrelID_columnvalueid">
            <form:errors path="tramitCDadesCesi.organArrelID" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.ORGANARRELID)? 'true' : 'false'}" cssClass="w-25 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.ORGANARRELID)? ' uneditable-input' : ''}"  style=""  path="tramitCDadesCesi.organArrelID"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.DENOMINACIO)}">
        <tr id="tramitCDadesCesi_denominacio_rowid">
          <td id="tramitCDadesCesi_denominacio_columnlabelid">
            <label for="tramitCDadesCesi.denominacio">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.DENOMINACIO])?'tramitCDadesCesi.denominacio':__theForm.labels[TramitCDadesCesiFields.DENOMINACIO]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.DENOMINACIO]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.DENOMINACIO]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_denominacio_columnvalueid">
          <form:errors path="tramitCDadesCesi.denominacio" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.DENOMINACIO)}" >
          <form:hidden path="tramitCDadesCesi.denominacio"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.tramitCDadesCesi.denominacio,__theForm.listOfValuesForDenominacio)}" aria-label="tramitCDadesCesi.denominacio"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.DENOMINACIO)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="tramitCDadesCesi.denominacio" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeDenominacio == 'function') {  onChangeDenominacio(this); };">


            <c:forEach items="${__theForm.listOfValuesForDenominacio}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.tramitCDadesCesi.denominacio }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.tramitCDadesCesi.denominacio }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.NIF)}">
        <tr id="tramitCDadesCesi_nif_rowid">
          <td id="tramitCDadesCesi_nif_columnlabelid">
            <label for="tramitCDadesCesi.nif">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.NIF])?'tramitCDadesCesi.nif':__theForm.labels[TramitCDadesCesiFields.NIF]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.NIF]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.NIF]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_nif_columnvalueid">
            <form:errors path="tramitCDadesCesi.nif" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.NIF)? 'true' : 'false'}" cssClass="w-50 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.NIF)? ' uneditable-input' : ''}"  style="" maxlength="30" path="tramitCDadesCesi.nif"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.RESPONSABLE)}">
        <tr id="tramitCDadesCesi_responsable_rowid">
          <td id="tramitCDadesCesi_responsable_columnlabelid">
            <label for="tramitCDadesCesi.responsable">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.RESPONSABLE])?'tramitCDadesCesi.responsable':__theForm.labels[TramitCDadesCesiFields.RESPONSABLE]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.RESPONSABLE]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.RESPONSABLE]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_responsable_columnvalueid">
            <form:errors path="tramitCDadesCesi.responsable" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.RESPONSABLE)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.RESPONSABLE)? ' uneditable-input' : ''}"  style="" maxlength="240" path="tramitCDadesCesi.responsable"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.DIR3RESPONSABLE)}">
        <tr id="tramitCDadesCesi_dir3responsable_rowid">
          <td id="tramitCDadesCesi_dir3responsable_columnlabelid">
            <label for="tramitCDadesCesi.dir3responsable">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.DIR3RESPONSABLE])?'tramitCDadesCesi.dir3responsable':__theForm.labels[TramitCDadesCesiFields.DIR3RESPONSABLE]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.DIR3RESPONSABLE]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.DIR3RESPONSABLE]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_dir3responsable_columnvalueid">
            <form:errors path="tramitCDadesCesi.dir3responsable" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.DIR3RESPONSABLE)? 'true' : 'false'}" cssClass="w-50 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.DIR3RESPONSABLE)? ' uneditable-input' : ''}"  style="" maxlength="30" path="tramitCDadesCesi.dir3responsable"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.DIR3ARREL)}">
        <tr id="tramitCDadesCesi_dir3arrel_rowid">
          <td id="tramitCDadesCesi_dir3arrel_columnlabelid">
            <label for="tramitCDadesCesi.dir3arrel">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.DIR3ARREL])?'tramitCDadesCesi.dir3arrel':__theForm.labels[TramitCDadesCesiFields.DIR3ARREL]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.DIR3ARREL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.DIR3ARREL]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_dir3arrel_columnvalueid">
            <form:errors path="tramitCDadesCesi.dir3arrel" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.DIR3ARREL)? 'true' : 'false'}" cssClass="w-50 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.DIR3ARREL)? ' uneditable-input' : ''}"  style="" maxlength="30" path="tramitCDadesCesi.dir3arrel"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.DIRECCIO)}">
        <tr id="tramitCDadesCesi_direccio_rowid">
          <td id="tramitCDadesCesi_direccio_columnlabelid">
            <label for="tramitCDadesCesi.direccio">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.DIRECCIO])?'tramitCDadesCesi.direccio':__theForm.labels[TramitCDadesCesiFields.DIRECCIO]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.DIRECCIO]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.DIRECCIO]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_direccio_columnvalueid">
            <form:errors path="tramitCDadesCesi.direccio" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.DIRECCIO)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.DIRECCIO)? ' uneditable-input' : ''}"  style="" maxlength="240" path="tramitCDadesCesi.direccio"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.CODIPOSTAL)}">
        <tr id="tramitCDadesCesi_codipostal_rowid">
          <td id="tramitCDadesCesi_codipostal_columnlabelid">
            <label for="tramitCDadesCesi.codipostal">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.CODIPOSTAL])?'tramitCDadesCesi.codipostal':__theForm.labels[TramitCDadesCesiFields.CODIPOSTAL]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.CODIPOSTAL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.CODIPOSTAL]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_codipostal_columnvalueid">
            <form:errors path="tramitCDadesCesi.codipostal" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.CODIPOSTAL)? 'true' : 'false'}" cssClass="w-50 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.CODIPOSTAL)? ' uneditable-input' : ''}"  style="" maxlength="10" path="tramitCDadesCesi.codipostal"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitCDadesCesiFields.MUNICIPI)}">
        <tr id="tramitCDadesCesi_municipi_rowid">
          <td id="tramitCDadesCesi_municipi_columnlabelid">
            <label for="tramitCDadesCesi.municipi">
              <fmt:message key="${(empty __theForm.labels[TramitCDadesCesiFields.MUNICIPI])?'tramitCDadesCesi.municipi':__theForm.labels[TramitCDadesCesiFields.MUNICIPI]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitCDadesCesiFields.MUNICIPI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitCDadesCesiFields.MUNICIPI]}" ></i>
              </c:if>
            </td>
          <td id="tramitCDadesCesi_municipi_columnvalueid">
          <form:errors path="tramitCDadesCesi.municipi" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.MUNICIPI)}" >
          <form:hidden path="tramitCDadesCesi.municipi"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.tramitCDadesCesi.municipi,__theForm.listOfValuesForMunicipi)}" aria-label="tramitCDadesCesi.municipi"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,TramitCDadesCesiFields.MUNICIPI)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="tramitCDadesCesi.municipi" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeMunicipi == 'function') {  onChangeMunicipi(this); };">


            <c:forEach items="${__theForm.listOfValuesForMunicipi}" var="tmp">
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
        
