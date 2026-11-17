  <c:if test="${empty campFormulariItems}">
     <%@include file="campFormulariListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty campFormulariItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="campFormulariListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="campFormulariListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="campFormulariListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="campFormulari" items="${campFormulariItems}">

        <tr id="campFormulari_rowid_${campFormulari.campFormulariID}">
          <%@include file="campFormulariListCoreMultipleSelect.jsp" %>

          <%@include file="campFormulariListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="campFormulariListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
