  <c:if test="${empty tramitIServItems}">
     <%@include file="tramitIServListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty tramitIServItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="tramitIServListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="tramitIServListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="tramitIServListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="tramitIServ" items="${tramitIServItems}">

        <tr id="tramitIServ_rowid_${tramitIServ.servid}">
          <%@include file="tramitIServListCoreMultipleSelect.jsp" %>

          <%@include file="tramitIServListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="tramitIServListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
