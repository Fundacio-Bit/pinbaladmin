<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
  
<div class="lead" style="margin-bottom:10px">
<span class="llistaformularititol">
 <c:choose>
  <c:when test="${fn:startsWith(tramitDCteAutForm.titleCode,'=')}">
       <c:out value="${fn:substringAfter(tramitDCteAutForm.titleCode, '=')}" escapeXml="false"/>
  </c:when>
  <c:when test="${not empty tramitDCteAutForm.titleCode}">
    <fmt:message key="${tramitDCteAutForm.titleCode}" >
      <fmt:param value="${tramitDCteAutForm.titleParam}" />
    </fmt:message>
  </c:when>
  <c:otherwise>
    <c:if test="${empty tramitDCteAutForm.entityNameCode}">
      <fmt:message var="entityname" key="tramitDCteAut.tramitDCteAut"/>
    </c:if>
    <c:if test="${not empty tramitDCteAutForm.entityNameCode}">
      <fmt:message var="entityname" key="${tramitDCteAutForm.entityNameCode}"/>
    </c:if>
    <c:set var="keytitle" value="${tramitDCteAutForm.nou?'genapp.createtitle':(tramitDCteAutForm.view?'genapp.viewtitle':'genapp.edittitle')}"/>
    <fmt:message key="${keytitle}">
      <fmt:param value="${entityname}"/>
    </fmt:message>
    </c:otherwise>
 </c:choose></span>
  <c:if test="${not empty tramitDCteAutForm.subTitleCode}">
<span class="llistaformularisubtitol">
<c:set var="subtitleTranslated" value="${fn:startsWith(tramitDCteAutForm.subTitleCode,'=')}" />
<c:if test="${subtitleTranslated}">
   <c:out value="${fn:substringAfter(tramitDCteAutForm.subTitleCode, '=')}" escapeXml="false"/>
</c:if>
<c:if test="${not subtitleTranslated}">
  <fmt:message key="${tramitDCteAutForm.subTitleCode}" />
</c:if>
</span>
  </c:if>
</div>