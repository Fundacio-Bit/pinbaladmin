  <c:if test="${empty tramitGDadesTitItems}">
     <%@include file="tramitGDadesTitListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty tramitGDadesTitItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="tramitGDadesTitListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="tramitGDadesTitListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="tramitGDadesTitListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="tramitGDadesTit" items="${tramitGDadesTitItems}">

        <tr id="tramitGDadesTit_rowid_${tramitGDadesTit.dadestitid}">
          <%@include file="tramitGDadesTitListCoreMultipleSelect.jsp" %>

          <%@include file="tramitGDadesTitListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="tramitGDadesTitListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
