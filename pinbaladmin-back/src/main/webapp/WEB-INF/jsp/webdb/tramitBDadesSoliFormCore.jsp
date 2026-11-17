<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="TramitBDadesSoliFields" className="org.fundaciobit.pinbaladmin.model.fields.TramitBDadesSoliFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitBDadesSoliFields.TRAMITID)}">
        <tr id="tramitBDadesSoli_tramitid_rowid">
          <td id="tramitBDadesSoli_tramitid_columnlabelid">
            <label for="tramitBDadesSoli.tramitid">
              <fmt:message key="${(empty __theForm.labels[TramitBDadesSoliFields.TRAMITID])?'tramitBDadesSoli.tramitid':__theForm.labels[TramitBDadesSoliFields.TRAMITID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitBDadesSoliFields.TRAMITID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitBDadesSoliFields.TRAMITID]}" ></i>
              </c:if>
            </td>
          <td id="tramitBDadesSoli_tramitid_columnvalueid">
          <form:errors path="tramitBDadesSoli.tramitid" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,TramitBDadesSoliFields.TRAMITID)}" >
          <form:hidden path="tramitBDadesSoli.tramitid"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.tramitBDadesSoli.tramitid,__theForm.listOfTramitAPersAutForTramitid)}" aria-label="tramitBDadesSoli.tramitid"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,TramitBDadesSoliFields.TRAMITID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="tramitBDadesSoli.tramitid" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeTramitid == 'function') {  onChangeTramitid(this); };">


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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitBDadesSoliFields.TIPUSSOLICITUD)}">
        <tr id="tramitBDadesSoli_tipussolicitud_rowid">
          <td id="tramitBDadesSoli_tipussolicitud_columnlabelid">
            <label for="tramitBDadesSoli.tipussolicitud">
              <fmt:message key="${(empty __theForm.labels[TramitBDadesSoliFields.TIPUSSOLICITUD])?'tramitBDadesSoli.tipussolicitud':__theForm.labels[TramitBDadesSoliFields.TIPUSSOLICITUD]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitBDadesSoliFields.TIPUSSOLICITUD]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitBDadesSoliFields.TIPUSSOLICITUD]}" ></i>
              </c:if>
            </td>
          <td id="tramitBDadesSoli_tipussolicitud_columnvalueid">
          <form:errors path="tramitBDadesSoli.tipussolicitud" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,TramitBDadesSoliFields.TIPUSSOLICITUD)}" >
          <form:hidden path="tramitBDadesSoli.tipussolicitud"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.tramitBDadesSoli.tipussolicitud,__theForm.listOfValuesForTipussolicitud)}" aria-label="tramitBDadesSoli.tipussolicitud"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,TramitBDadesSoliFields.TIPUSSOLICITUD)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="tramitBDadesSoli.tipussolicitud" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeTipussolicitud == 'function') {  onChangeTipussolicitud(this); };">


            <c:forEach items="${__theForm.listOfValuesForTipussolicitud}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitBDadesSoliFields.ENTORN)}">
        <tr id="tramitBDadesSoli_entorn_rowid">
          <td id="tramitBDadesSoli_entorn_columnlabelid">
            <label for="tramitBDadesSoli.entorn">
              <fmt:message key="${(empty __theForm.labels[TramitBDadesSoliFields.ENTORN])?'tramitBDadesSoli.entorn':__theForm.labels[TramitBDadesSoliFields.ENTORN]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitBDadesSoliFields.ENTORN]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitBDadesSoliFields.ENTORN]}" ></i>
              </c:if>
            </td>
          <td id="tramitBDadesSoli_entorn_columnvalueid">
          <form:errors path="tramitBDadesSoli.entorn" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,TramitBDadesSoliFields.ENTORN)}" >
          <form:hidden path="tramitBDadesSoli.entorn"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.tramitBDadesSoli.entorn,__theForm.listOfValuesForEntorn)}" aria-label="tramitBDadesSoli.entorn"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,TramitBDadesSoliFields.ENTORN)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="tramitBDadesSoli.entorn" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeEntorn == 'function') {  onChangeEntorn(this); };">


            <c:forEach items="${__theForm.listOfValuesForEntorn}" var="tmp">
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
        
