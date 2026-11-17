  <c:if test="${empty documentSolicitudItems}">
     <%@include file="documentSolicitudListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty documentSolicitudItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="documentSolicitudListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="documentSolicitudListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="documentSolicitudListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="documentSolicitud" items="${documentSolicitudItems}">

        <tr id="documentSolicitud_rowid_${documentSolicitud.documentSolicitudID}">
          <%@include file="documentSolicitudListCoreMultipleSelect.jsp" %>

          <%@include file="documentSolicitudListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="documentSolicitudListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
