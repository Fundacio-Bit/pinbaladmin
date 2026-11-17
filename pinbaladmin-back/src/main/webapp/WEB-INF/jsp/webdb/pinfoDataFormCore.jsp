<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="PinfoDataFields" className="org.fundaciobit.pinbaladmin.model.fields.PinfoDataFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,PinfoDataFields.PINFOID)}">
        <tr id="pinfoData_pinfoID_rowid">
          <td id="pinfoData_pinfoID_columnlabelid">
            <label for="pinfoData.pinfoID">
              <fmt:message key="${(empty __theForm.labels[PinfoDataFields.PINFOID])?'pinfoData.pinfoID':__theForm.labels[PinfoDataFields.PINFOID]}" />
             </label>
              <c:if test="${not empty __theForm.help[PinfoDataFields.PINFOID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PinfoDataFields.PINFOID]}" ></i>
              </c:if>
            </td>
          <td id="pinfoData_pinfoID_columnvalueid">
          <form:errors path="pinfoData.pinfoID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,PinfoDataFields.PINFOID)}" >
          <form:hidden path="pinfoData.pinfoID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.pinfoData.pinfoID,__theForm.listOfPinfoForPinfoID)}" aria-label="pinfoData.pinfoID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,PinfoDataFields.PINFOID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="pinfoData.pinfoID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangePinfoID == 'function') {  onChangePinfoID(this); };">


            <c:forEach items="${__theForm.listOfPinfoForPinfoID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.pinfoData.pinfoID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.pinfoData.pinfoID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,PinfoDataFields.ESTAT)}">
        <tr id="pinfoData_estat_rowid">
          <td id="pinfoData_estat_columnlabelid">
            <label for="pinfoData.estat">
              <fmt:message key="${(empty __theForm.labels[PinfoDataFields.ESTAT])?'pinfoData.estat':__theForm.labels[PinfoDataFields.ESTAT]}" />
             </label>
              <c:if test="${not empty __theForm.help[PinfoDataFields.ESTAT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PinfoDataFields.ESTAT]}" ></i>
              </c:if>
            </td>
          <td id="pinfoData_estat_columnvalueid">
          <form:errors path="pinfoData.estat" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,PinfoDataFields.ESTAT)}" >
          <form:hidden path="pinfoData.estat"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.pinfoData.estat,__theForm.listOfValuesForEstat)}" aria-label="pinfoData.estat"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,PinfoDataFields.ESTAT)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="pinfoData.estat" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeEstat == 'function') {  onChangeEstat(this); };">


            <c:forEach items="${__theForm.listOfValuesForEstat}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.pinfoData.estat }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.pinfoData.estat }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,PinfoDataFields.USUARIID)}">
        <tr id="pinfoData_usuariid_rowid">
          <td id="pinfoData_usuariid_columnlabelid">
            <label for="pinfoData.usuariid">
              <fmt:message key="${(empty __theForm.labels[PinfoDataFields.USUARIID])?'pinfoData.usuariid':__theForm.labels[PinfoDataFields.USUARIID]}" />
             </label>
              <c:if test="${not empty __theForm.help[PinfoDataFields.USUARIID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PinfoDataFields.USUARIID]}" ></i>
              </c:if>
            </td>
          <td id="pinfoData_usuariid_columnvalueid">
            <form:errors path="pinfoData.usuariid" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,PinfoDataFields.USUARIID)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,PinfoDataFields.USUARIID)? ' uneditable-input' : ''}"  style="" maxlength="200" path="pinfoData.usuariid"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,PinfoDataFields.PROCEDIMENTID)}">
        <tr id="pinfoData_procedimentID_rowid">
          <td id="pinfoData_procedimentID_columnlabelid">
            <label for="pinfoData.procedimentID">
              <fmt:message key="${(empty __theForm.labels[PinfoDataFields.PROCEDIMENTID])?'pinfoData.procedimentID':__theForm.labels[PinfoDataFields.PROCEDIMENTID]}" />
             </label>
              <c:if test="${not empty __theForm.help[PinfoDataFields.PROCEDIMENTID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PinfoDataFields.PROCEDIMENTID]}" ></i>
              </c:if>
            </td>
          <td id="pinfoData_procedimentID_columnvalueid">
          <form:errors path="pinfoData.procedimentID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,PinfoDataFields.PROCEDIMENTID)}" >
          <form:hidden path="pinfoData.procedimentID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.pinfoData.procedimentID,__theForm.listOfSolicitudForProcedimentID)}" aria-label="pinfoData.procedimentID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,PinfoDataFields.PROCEDIMENTID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="pinfoData.procedimentID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeProcedimentID == 'function') {  onChangeProcedimentID(this); };">


            <c:forEach items="${__theForm.listOfSolicitudForProcedimentID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.pinfoData.procedimentID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.pinfoData.procedimentID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,PinfoDataFields.SERVEIID)}">
        <tr id="pinfoData_serveiID_rowid">
          <td id="pinfoData_serveiID_columnlabelid">
            <label for="pinfoData.serveiID">
              <fmt:message key="${(empty __theForm.labels[PinfoDataFields.SERVEIID])?'pinfoData.serveiID':__theForm.labels[PinfoDataFields.SERVEIID]}" />
             </label>
              <c:if test="${not empty __theForm.help[PinfoDataFields.SERVEIID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PinfoDataFields.SERVEIID]}" ></i>
              </c:if>
            </td>
          <td id="pinfoData_serveiID_columnvalueid">
          <form:errors path="pinfoData.serveiID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,PinfoDataFields.SERVEIID)}" >
          <form:hidden path="pinfoData.serveiID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.pinfoData.serveiID,__theForm.listOfServeiForServeiID)}" aria-label="pinfoData.serveiID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,PinfoDataFields.SERVEIID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="pinfoData.serveiID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeServeiID == 'function') {  onChangeServeiID(this); };">


            <c:forEach items="${__theForm.listOfServeiForServeiID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.pinfoData.serveiID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.pinfoData.serveiID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,PinfoDataFields.ALTA)}">
        <tr id="pinfoData_alta_rowid">
          <td id="pinfoData_alta_columnlabelid">
            <label for="pinfoData.alta">
              <fmt:message key="${(empty __theForm.labels[PinfoDataFields.ALTA])?'pinfoData.alta':__theForm.labels[PinfoDataFields.ALTA]}" />
             </label>
              <c:if test="${not empty __theForm.help[PinfoDataFields.ALTA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PinfoDataFields.ALTA]}" ></i>
              </c:if>
            </td>
          <td id="pinfoData_alta_columnvalueid">
          <form:errors path="pinfoData.alta" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,PinfoDataFields.ALTA)}" >
          <form:hidden path="pinfoData.alta"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.pinfoData.alta,__theForm.listOfValuesForAlta)}" aria-label="pinfoData.alta"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,PinfoDataFields.ALTA)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="pinfoData.alta" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeAlta == 'function') {  onChangeAlta(this); };">


            <c:forEach items="${__theForm.listOfValuesForAlta}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.pinfoData.alta }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.pinfoData.alta }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
