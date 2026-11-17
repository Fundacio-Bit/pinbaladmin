<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
  
<div class="lead" style="margin-bottom:10px">
<span class="llistaformularititol">
 <c:choose>
  <c:when test="${fn:startsWith(tramitAPersAutForm.titleCode,'=')}">
       <c:out value="${fn:substringAfter(tramitAPersAutForm.titleCode, '=')}" escapeXml="false"/>
  </c:when>
  <c:when test="${not empty tramitAPersAutForm.titleCode}">
    <fmt:message key="${tramitAPersAutForm.titleCode}" >
      <fmt:param value="${tramitAPersAutForm.titleParam}" />
    </fmt:message>
  </c:when>
  <c:otherwise>
    <c:if test="${empty tramitAPersAutForm.entityNameCode}">
      <fmt:message var="entityname" key="tramitAPersAut.tramitAPersAut"/>
    </c:if>
    <c:if test="${not empty tramitAPersAutForm.entityNameCode}">
      <fmt:message var="entityname" key="${tramitAPersAutForm.entityNameCode}"/>
    </c:if>
    <c:set var="keytitle" value="${tramitAPersAutForm.nou?'genapp.createtitle':(tramitAPersAutForm.view?'genapp.viewtitle':'genapp.edittitle')}"/>
    <fmt:message key="${keytitle}">
      <fmt:param value="${entityname}"/>
    </fmt:message>
    </c:otherwise>
 </c:choose></span>
  <c:if test="${not empty tramitAPersAutForm.subTitleCode}">
<span class="llistaformularisubtitol">
<c:set var="subtitleTranslated" value="${fn:startsWith(tramitAPersAutForm.subTitleCode,'=')}" />
<c:if test="${subtitleTranslated}">
   <c:out value="${fn:substringAfter(tramitAPersAutForm.subTitleCode, '=')}" escapeXml="false"/>
</c:if>
<c:if test="${not subtitleTranslated}">
  <fmt:message key="${tramitAPersAutForm.subTitleCode}" />
</c:if>
</span>
  </c:if>
</div>