
<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>


<form:form modelAttribute="areaForm" method="${(empty method)?'post':method}" 
 enctype="multipart/form-data">
  
  <%@include file="areaFormTitle.jsp" %>
 
  <c:set var="contexte" value="${areaForm.contexte}"/>
  <form:hidden path="nou" />
  
  <%@include file="areaFormCorePre.jsp" %>

  <%@include file="areaFormCore.jsp" %>

  <%@include file="areaFormCorePost.jsp" %>

  <%@include file="areaFormButtons.jsp" %>

  <c:if test="${not empty areaForm.sections}">
     <c:set var="__basename" value="area" scope="page" />
     <%@include file="sections.jsp"%>
  </c:if>


  <c:if test="${areaForm.attachedAdditionalJspCode}">
     <%@include file="../webdbmodificable/areaFormModificable.jsp" %>
  </c:if>

</form:form>
<script>
    <%-- Les pipelles no actives de traduccions buides no visualitzen l'avis de camp requerit. --%>
    <%-- Amb aquest codi es posen a primer pla --%>
    document.querySelectorAll('form').forEach(function(form) {
    <%-- 'invalid' no bombolleja: cal utilitzar la fase de captura --%>
    form.addEventListener('invalid', function(e) {
            var pane = e.target.closest('.tab-pane');
            if (pane && !pane.classList.contains('active')) {
                // Activa el tab corresponent al camp invàlid
                var link = document.querySelector('a[href="#' + pane.id + '"]');
                if (link) {
                    $(link).tab('show'); <%-- Bootstrap 4 (jQuery) --%>
                }
            }
        }, true);
    });
</script>


