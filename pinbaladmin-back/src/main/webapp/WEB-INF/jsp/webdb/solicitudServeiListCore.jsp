  <c:if test="${empty solicitudServeiItems}">
     <%@include file="solicitudServeiListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty solicitudServeiItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="solicitudServeiListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="solicitudServeiListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="solicitudServeiListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="solicitudServei" items="${solicitudServeiItems}">

        <tr id="solicitudServei_rowid_${solicitudServei.id}">
          <%@include file="solicitudServeiListCoreMultipleSelect.jsp" %>

          <%@include file="solicitudServeiListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="solicitudServeiListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
