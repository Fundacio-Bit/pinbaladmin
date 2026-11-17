<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="DocumentCedentFields" className="org.fundaciobit.pinbaladmin.model.fields.DocumentCedentFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,DocumentCedentFields.TITOL)}">
        <tr id="documentCedent_titol_rowid">
          <td id="documentCedent_titol_columnlabelid">
            <label for="documentCedent.titol">
              <fmt:message key="${(empty __theForm.labels[DocumentCedentFields.TITOL])?'documentCedent.titol':__theForm.labels[DocumentCedentFields.TITOL]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[DocumentCedentFields.TITOL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[DocumentCedentFields.TITOL]}" ></i>
              </c:if>
            </td>
          <td id="documentCedent_titol_columnvalueid">
            <form:errors path="documentCedent.titol" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,DocumentCedentFields.TITOL)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,DocumentCedentFields.TITOL)? ' uneditable-input' : ''}"  style="" maxlength="255" path="documentCedent.titol"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,DocumentCedentFields.DESCRIPCIO)}">
        <tr id="documentCedent_descripcio_rowid">
          <td id="documentCedent_descripcio_columnlabelid">
            <label for="documentCedent.descripcio">
              <fmt:message key="${(empty __theForm.labels[DocumentCedentFields.DESCRIPCIO])?'documentCedent.descripcio':__theForm.labels[DocumentCedentFields.DESCRIPCIO]}" />
             </label>
              <c:if test="${not empty __theForm.help[DocumentCedentFields.DESCRIPCIO]}">
              <i class="fas fa-info-circle" title="${__theForm.help[DocumentCedentFields.DESCRIPCIO]}" ></i>
              </c:if>
            </td>
          <td id="documentCedent_descripcio_columnvalueid">
              <form:errors path="documentCedent.descripcio" cssClass="errorField alert alert-danger" />
       <form:textarea cssClass=" ${gen:contains(__theForm.readOnlyFields ,DocumentCedentFields.DESCRIPCIO)? 'mceEditorReadOnly':'mceEditor'}"  path="documentCedent.descripcio"  />
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,DocumentCedentFields.ENTITATSERVEIID)}">
        <tr id="documentCedent_entitatServeiID_rowid">
          <td id="documentCedent_entitatServeiID_columnlabelid">
            <label for="documentCedent.entitatServeiID">
              <fmt:message key="${(empty __theForm.labels[DocumentCedentFields.ENTITATSERVEIID])?'documentCedent.entitatServeiID':__theForm.labels[DocumentCedentFields.ENTITATSERVEIID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[DocumentCedentFields.ENTITATSERVEIID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[DocumentCedentFields.ENTITATSERVEIID]}" ></i>
              </c:if>
            </td>
          <td id="documentCedent_entitatServeiID_columnvalueid">
          <form:errors path="documentCedent.entitatServeiID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,DocumentCedentFields.ENTITATSERVEIID)}" >
          <form:hidden path="documentCedent.entitatServeiID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.documentCedent.entitatServeiID,__theForm.listOfEntitatServeiForEntitatServeiID)}" aria-label="documentCedent.entitatServeiID"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,DocumentCedentFields.ENTITATSERVEIID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="documentCedent.entitatServeiID" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeEntitatServeiID == 'function') {  onChangeEntitatServeiID(this); };">


            <c:forEach items="${__theForm.listOfEntitatServeiForEntitatServeiID}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,DocumentCedentFields.DATACREACIO)}">
        <tr id="documentCedent_dataCreacio_rowid">
          <td id="documentCedent_dataCreacio_columnlabelid">
            <label for="documentCedent.dataCreacio">
              <fmt:message key="${(empty __theForm.labels[DocumentCedentFields.DATACREACIO])?'documentCedent.dataCreacio':__theForm.labels[DocumentCedentFields.DATACREACIO]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[DocumentCedentFields.DATACREACIO]}">
              <i class="fas fa-info-circle" title="${__theForm.help[DocumentCedentFields.DATACREACIO]}" ></i>
              </c:if>
            </td>
          <td id="documentCedent_dataCreacio_columnvalueid">
    <form:errors path="documentCedent.dataCreacio" cssClass="errorField alert alert-danger" />
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="documentCedent_dataCreacioDiv" data-target-input="nearest">
                      <form:input readonly="${gen:contains(__theForm.readOnlyFields ,DocumentCedentFields.DATACREACIO)? 'true' : 'false'}" cssClass="form-control datetimepicker-input"  data-target="#documentCedent_dataCreacioDiv" path="documentCedent.dataCreacio"   required="required"  aria-required="true"  />
                    <c:if test="${!gen:contains(__theForm.readOnlyFields ,DocumentCedentFields.DATACREACIO)}" >
                    <div class="input-group-append"  data-target="#documentCedent_dataCreacioDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#documentCedent_dataCreacioDiv').datetimepicker({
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,DocumentCedentFields.FITXERID)}">
        <tr id="documentCedent_fitxerID_rowid">
          <td id="documentCedent_fitxerID_columnlabelid">
            <label for="documentCedent.fitxerID">
              <fmt:message key="${(empty __theForm.labels[DocumentCedentFields.FITXERID])?'documentCedent.fitxerID':__theForm.labels[DocumentCedentFields.FITXERID]}" />
             </label>
              <c:if test="${not empty __theForm.help[DocumentCedentFields.FITXERID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[DocumentCedentFields.FITXERID]}" ></i>
              </c:if>
            </td>
          <td id="documentCedent_fitxerID_columnvalueid">
              <form:errors path="documentCedent.fitxerID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,DocumentCedentFields.FITXERID)}" >
              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.documentCedent.fitxer)}"/>">${__theForm.documentCedent.fitxer.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,DocumentCedentFields.FITXERID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="documentCedent.fitxerID" name="fitxerID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,DocumentCedentFields.FITXERID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="fitxerID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.documentCedent.fitxer}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.documentCedent.fitxer}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxerID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.documentCedent.fitxer)}"/>">${__theForm.documentCedent.fitxer.nom}</a>
</small>
                  </span>
                  <span class="input-group-text" >
                        <form:checkbox id="fitxerIDDelete" path="fitxerIDDelete"/>
                        <label style="margin-bottom:0px" for="fitxerIDDelete">
                        <small style="color:#000">&nbsp;<fmt:message key="genapp.form.file.delete"/></small>
                        </label>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxerID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#documentCedent\\.fitxerID').on('change', function(){
						var ruta = $('#documentCedent\\.fitxerID').val(); 
						var rutaArray = ruta.split('\\');
						$('#fitxerID-custom-file-label').css('display','block');
						$('#fitxerID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#fitxerID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
