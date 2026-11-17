  <c:if test="${empty tramitFCteTecItems}">
     <%@include file="tramitFCteTecListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty tramitFCteTecItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="tramitFCteTecListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="tramitFCteTecListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="tramitFCteTecListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="tramitFCteTec" items="${tramitFCteTecItems}">

        <tr id="tramitFCteTec_rowid_${tramitFCteTec.ctetecid}">
          <%@include file="tramitFCteTecListCoreMultipleSelect.jsp" %>

          <%@include file="tramitFCteTecListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="tramitFCteTecListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
