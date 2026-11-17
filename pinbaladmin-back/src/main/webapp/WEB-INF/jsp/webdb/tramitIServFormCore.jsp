<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="TramitIServFields" className="org.fundaciobit.pinbaladmin.model.fields.TramitIServFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.TRAMITID)}">
        <tr id="tramitIServ_tramitid_rowid">
          <td id="tramitIServ_tramitid_columnlabelid">
            <label for="tramitIServ.tramitid">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.TRAMITID])?'tramitIServ.tramitid':__theForm.labels[TramitIServFields.TRAMITID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.TRAMITID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.TRAMITID]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_tramitid_columnvalueid">
          <form:errors path="tramitIServ.tramitid" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.TRAMITID)}" >
          <form:hidden path="tramitIServ.tramitid"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.tramitIServ.tramitid,__theForm.listOfTramitAPersAutForTramitid)}" aria-label="tramitIServ.tramitid"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,TramitIServFields.TRAMITID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="tramitIServ.tramitid" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeTramitid == 'function') {  onChangeTramitid(this); };">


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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.NOM)}">
        <tr id="tramitIServ_nom_rowid">
          <td id="tramitIServ_nom_columnlabelid">
            <label for="tramitIServ.nom">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.NOM])?'tramitIServ.nom':__theForm.labels[TramitIServFields.NOM]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.NOM]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.NOM]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_nom_columnvalueid">
            <form:errors path="tramitIServ.nom" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.NOM)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.NOM)? ' uneditable-input' : ''}"  style="" maxlength="240" path="tramitIServ.nom"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.CODI)}">
        <tr id="tramitIServ_codi_rowid">
          <td id="tramitIServ_codi_columnlabelid">
            <label for="tramitIServ.codi">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.CODI])?'tramitIServ.codi':__theForm.labels[TramitIServFields.CODI]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.CODI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.CODI]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_codi_columnvalueid">
            <form:errors path="tramitIServ.codi" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.CODI)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.CODI)? ' uneditable-input' : ''}"  style="" maxlength="100" path="tramitIServ.codi"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.NORMA)}">
        <tr id="tramitIServ_norma_rowid">
          <td id="tramitIServ_norma_columnlabelid">
            <label for="tramitIServ.norma">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.NORMA])?'tramitIServ.norma':__theForm.labels[TramitIServFields.NORMA]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.NORMA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.NORMA]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_norma_columnvalueid">
            <form:errors path="tramitIServ.norma" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.NORMA)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.NORMA)? ' uneditable-input' : ''}"  style="" maxlength="240" path="tramitIServ.norma"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.FITXERNORMAID)}">
        <tr id="tramitIServ_fitxernormaID_rowid">
          <td id="tramitIServ_fitxernormaID_columnlabelid">
            <label for="tramitIServ.fitxernormaID">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.FITXERNORMAID])?'tramitIServ.fitxernormaID':__theForm.labels[TramitIServFields.FITXERNORMAID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.FITXERNORMAID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.FITXERNORMAID]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_fitxernormaID_columnvalueid">
              <form:errors path="tramitIServ.fitxernormaID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.FITXERNORMAID)}" >
              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.tramitIServ.fitxernorma)}"/>">${__theForm.tramitIServ.fitxernorma.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,TramitIServFields.FITXERNORMAID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="tramitIServ.fitxernormaID" name="fitxernormaID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.FITXERNORMAID)? ' uneditable-input' : ''}"  type="file"  required aria-required="true"  />
                  <span id="fitxernormaID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.tramitIServ.fitxernorma}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.tramitIServ.fitxernorma}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxernormaID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.tramitIServ.fitxernorma)}"/>">${__theForm.tramitIServ.fitxernorma.nom}</a>
</small>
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
					$('#tramitIServ\\.fitxernormaID').on('change', function(){
						var ruta = $('#tramitIServ\\.fitxernormaID').val(); 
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.URLNORMA)}">
        <tr id="tramitIServ_urlnorma_rowid">
          <td id="tramitIServ_urlnorma_columnlabelid">
            <label for="tramitIServ.urlnorma">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.URLNORMA])?'tramitIServ.urlnorma':__theForm.labels[TramitIServFields.URLNORMA]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.URLNORMA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.URLNORMA]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_urlnorma_columnvalueid">
            <form:errors path="tramitIServ.urlnorma" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.URLNORMA)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.URLNORMA)? ' uneditable-input' : ''}"  style="" maxlength="240" path="tramitIServ.urlnorma"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.ARTICLES)}">
        <tr id="tramitIServ_articles_rowid">
          <td id="tramitIServ_articles_columnlabelid">
            <label for="tramitIServ.articles">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.ARTICLES])?'tramitIServ.articles':__theForm.labels[TramitIServFields.ARTICLES]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.ARTICLES]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.ARTICLES]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_articles_columnvalueid">
            <form:errors path="tramitIServ.articles" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.ARTICLES)? 'true' : 'false'}" cssClass="w-75 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.ARTICLES)? ' uneditable-input' : ''}"  style="" maxlength="60" path="tramitIServ.articles"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.NORMA2)}">
        <tr id="tramitIServ_norma2_rowid">
          <td id="tramitIServ_norma2_columnlabelid">
            <label for="tramitIServ.norma2">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.NORMA2])?'tramitIServ.norma2':__theForm.labels[TramitIServFields.NORMA2]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.NORMA2]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.NORMA2]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_norma2_columnvalueid">
            <form:errors path="tramitIServ.norma2" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.NORMA2)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.NORMA2)? ' uneditable-input' : ''}"  style="" maxlength="240" path="tramitIServ.norma2"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.FITXERNORMA2ID)}">
        <tr id="tramitIServ_fitxernorma2ID_rowid">
          <td id="tramitIServ_fitxernorma2ID_columnlabelid">
            <label for="tramitIServ.fitxernorma2ID">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.FITXERNORMA2ID])?'tramitIServ.fitxernorma2ID':__theForm.labels[TramitIServFields.FITXERNORMA2ID]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.FITXERNORMA2ID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.FITXERNORMA2ID]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_fitxernorma2ID_columnvalueid">
              <form:errors path="tramitIServ.fitxernorma2ID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.FITXERNORMA2ID)}" >
              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.tramitIServ.fitxernorma2)}"/>">${__theForm.tramitIServ.fitxernorma2.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,TramitIServFields.FITXERNORMA2ID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="tramitIServ.fitxernorma2ID" name="fitxernorma2ID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.FITXERNORMA2ID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="fitxernorma2ID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.tramitIServ.fitxernorma2}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.tramitIServ.fitxernorma2}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxernorma2ID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.tramitIServ.fitxernorma2)}"/>">${__theForm.tramitIServ.fitxernorma2.nom}</a>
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
					$('#tramitIServ\\.fitxernorma2ID').on('change', function(){
						var ruta = $('#tramitIServ\\.fitxernorma2ID').val(); 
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.ARTICLES2)}">
        <tr id="tramitIServ_articles2_rowid">
          <td id="tramitIServ_articles2_columnlabelid">
            <label for="tramitIServ.articles2">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.ARTICLES2])?'tramitIServ.articles2':__theForm.labels[TramitIServFields.ARTICLES2]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.ARTICLES2]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.ARTICLES2]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_articles2_columnvalueid">
            <form:errors path="tramitIServ.articles2" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.ARTICLES2)? 'true' : 'false'}" cssClass="w-75 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.ARTICLES2)? ' uneditable-input' : ''}"  style="" maxlength="60" path="tramitIServ.articles2"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.NORMA3)}">
        <tr id="tramitIServ_norma3_rowid">
          <td id="tramitIServ_norma3_columnlabelid">
            <label for="tramitIServ.norma3">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.NORMA3])?'tramitIServ.norma3':__theForm.labels[TramitIServFields.NORMA3]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.NORMA3]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.NORMA3]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_norma3_columnvalueid">
            <form:errors path="tramitIServ.norma3" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.NORMA3)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.NORMA3)? ' uneditable-input' : ''}"  style="" maxlength="240" path="tramitIServ.norma3"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.FITXERNORMA3ID)}">
        <tr id="tramitIServ_fitxernorma3ID_rowid">
          <td id="tramitIServ_fitxernorma3ID_columnlabelid">
            <label for="tramitIServ.fitxernorma3ID">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.FITXERNORMA3ID])?'tramitIServ.fitxernorma3ID':__theForm.labels[TramitIServFields.FITXERNORMA3ID]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.FITXERNORMA3ID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.FITXERNORMA3ID]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_fitxernorma3ID_columnvalueid">
              <form:errors path="tramitIServ.fitxernorma3ID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.FITXERNORMA3ID)}" >
              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.tramitIServ.fitxernorma3)}"/>">${__theForm.tramitIServ.fitxernorma3.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,TramitIServFields.FITXERNORMA3ID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="tramitIServ.fitxernorma3ID" name="fitxernorma3ID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.FITXERNORMA3ID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="fitxernorma3ID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.tramitIServ.fitxernorma3}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.tramitIServ.fitxernorma3}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxernorma3ID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${pad:fileUrl(__theForm.tramitIServ.fitxernorma3)}"/>">${__theForm.tramitIServ.fitxernorma3.nom}</a>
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
					$('#tramitIServ\\.fitxernorma3ID').on('change', function(){
						var ruta = $('#tramitIServ\\.fitxernorma3ID').val(); 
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,TramitIServFields.ARTICLES3)}">
        <tr id="tramitIServ_articles3_rowid">
          <td id="tramitIServ_articles3_columnlabelid">
            <label for="tramitIServ.articles3">
              <fmt:message key="${(empty __theForm.labels[TramitIServFields.ARTICLES3])?'tramitIServ.articles3':__theForm.labels[TramitIServFields.ARTICLES3]}" />
             </label>
              <c:if test="${not empty __theForm.help[TramitIServFields.ARTICLES3]}">
              <i class="fas fa-info-circle" title="${__theForm.help[TramitIServFields.ARTICLES3]}" ></i>
              </c:if>
            </td>
          <td id="tramitIServ_articles3_columnvalueid">
            <form:errors path="tramitIServ.articles3" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,TramitIServFields.ARTICLES3)? 'true' : 'false'}" cssClass="w-75 form-control  ${gen:contains(__theForm.readOnlyFields ,TramitIServFields.ARTICLES3)? ' uneditable-input' : ''}"  style="" maxlength="60" path="tramitIServ.articles3"   />

           </td>
        </tr>
        </c:if>
        
