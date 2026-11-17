  <c:if test="${empty incidenciaTecnicaItems}">
     <%@include file="incidenciaTecnicaListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty incidenciaTecnicaItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="incidenciaTecnicaListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="incidenciaTecnicaListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="incidenciaTecnicaListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="incidenciaTecnica" items="${incidenciaTecnicaItems}">

        <tr id="incidenciaTecnica_rowid_${incidenciaTecnica.incidenciaTecnicaID}">
          <%@include file="incidenciaTecnicaListCoreMultipleSelect.jsp" %>

          <%@include file="incidenciaTecnicaListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="incidenciaTecnicaListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
