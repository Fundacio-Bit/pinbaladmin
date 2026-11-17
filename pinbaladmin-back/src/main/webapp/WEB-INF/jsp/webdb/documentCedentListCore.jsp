  <c:if test="${empty documentCedentItems}">
     <%@include file="documentCedentListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty documentCedentItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="documentCedentListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="documentCedentListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="documentCedentListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="documentCedent" items="${documentCedentItems}">

        <tr id="documentCedent_rowid_${documentCedent.documentCedentID}">
          <%@include file="documentCedentListCoreMultipleSelect.jsp" %>

          <%@include file="documentCedentListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="documentCedentListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
