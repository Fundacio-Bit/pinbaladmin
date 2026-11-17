  <c:if test="${empty entitatServeiItems}">
     <%@include file="entitatServeiListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty entitatServeiItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="entitatServeiListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="entitatServeiListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="entitatServeiListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="entitatServei" items="${entitatServeiItems}">

        <tr id="entitatServei_rowid_${entitatServei.entitatServeiID}">
          <%@include file="entitatServeiListCoreMultipleSelect.jsp" %>

          <%@include file="entitatServeiListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="entitatServeiListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
