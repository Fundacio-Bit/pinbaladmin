  <c:if test="${empty operadorItems}">
     <%@include file="operadorListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty operadorItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="operadorListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="operadorListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="operadorListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="operador" items="${operadorItems}">

        <tr id="operador_rowid_${operador.operadorID}">
          <%@include file="operadorListCoreMultipleSelect.jsp" %>

          <%@include file="operadorListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="operadorListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
