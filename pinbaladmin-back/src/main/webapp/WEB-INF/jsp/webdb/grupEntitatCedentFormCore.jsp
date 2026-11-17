<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="GrupEntitatCedentFields" className="org.fundaciobit.pinbaladmin.model.fields.GrupEntitatCedentFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,GrupEntitatCedentFields.GRUPENTITATID)}">
        <tr id="grupEntitatCedent_grupEntitatID_rowid">
          <td id="grupEntitatCedent_grupEntitatID_columnlabelid">
            <label for="grupEntitatCedent.grupEntitatID">
              <fmt:message key="${(empty __theForm.labels[GrupEntitatCedentFields.GRUPENTITATID])?'grupEntitatCedent.grupEntitatID':__theForm.labels[GrupEntitatCedentFields.GRUPENTITATID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[GrupEntitatCedentFields.GRUPENTITATID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[GrupEntitatCedentFields.GRUPENTITATID]}" ></i>
              </c:if>
            </td>
          <td id="grupEntitatCedent_grupEntitatID_columnvalueid">
          <form:errors path="grupEntitatCedent.grupEntitatID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,GrupEntitatCedentFields.GRUPENTITATID)}" >
          <form:hidden path="grupEntitatCedent.grupEntitatID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.grupEntitatCedent.grupEntitatID,__theForm.listOfGrupEntitatForGrupEntitatID)}" aria-label="grupEntitatCedent.grupEntitatID"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,GrupEntitatCedentFields.GRUPENTITATID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="grupEntitatCedent.grupEntitatID" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeGrupEntitatID == 'function') {  onChangeGrupEntitatID(this); };">


            <c:forEach items="${__theForm.listOfGrupEntitatForGrupEntitatID}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,GrupEntitatCedentFields.CEDENTID)}">
        <tr id="grupEntitatCedent_cedentID_rowid">
          <td id="grupEntitatCedent_cedentID_columnlabelid">
            <label for="grupEntitatCedent.cedentID">
              <fmt:message key="${(empty __theForm.labels[GrupEntitatCedentFields.CEDENTID])?'grupEntitatCedent.cedentID':__theForm.labels[GrupEntitatCedentFields.CEDENTID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[GrupEntitatCedentFields.CEDENTID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[GrupEntitatCedentFields.CEDENTID]}" ></i>
              </c:if>
            </td>
          <td id="grupEntitatCedent_cedentID_columnvalueid">
          <form:errors path="grupEntitatCedent.cedentID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,GrupEntitatCedentFields.CEDENTID)}" >
          <form:hidden path="grupEntitatCedent.cedentID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.grupEntitatCedent.cedentID,__theForm.listOfEntitatServeiForCedentID)}" aria-label="grupEntitatCedent.cedentID"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,GrupEntitatCedentFields.CEDENTID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="grupEntitatCedent.cedentID" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeCedentID == 'function') {  onChangeCedentID(this); };">


            <c:forEach items="${__theForm.listOfEntitatServeiForCedentID}" var="tmp">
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
        
