
<%@include file="/WEB-INF/jsp/webdb/solicitudForm.jsp"%>
<br />
<br />

<div class="modal fade" id="enviarEsmenaModal" tabindex="-1" role="dialog"
	aria-labelledby="enviarEsmenaModalLabel" aria-hidden="true">
	<div class="modal-dialog" role="document">
		<div class="modal-content">
			<form method="post"
				action="<c:url value="/operador/solicitudfullview/enviarEsmenaSolicitant/${solicitudForm.solicitud.solicitudID}" />">
				<div class="modal-header">
					<h5 class="modal-title" id="enviarEsmenaModalLabel">
						<fmt:message key="solicitud.esmena.modal.titol" />
					</h5>
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body">
					<div class="form-group">
						<div>
							<c:choose>
								<c:when test="${not empty destinatariEsmenaNom}">
									<c:out value="${destinatariEsmenaNom}" />
								</c:when>
								<c:otherwise>
									<fmt:message key="solicitud.esmena.destinatario.no.disponible" />
								</c:otherwise>
							</c:choose>
							-
							<c:choose>
								<c:when test="${not empty destinatariEsmenaEmail}">
									<c:out value="${destinatariEsmenaEmail}" />
								</c:when>
								<c:otherwise>
									<fmt:message key="solicitud.esmena.destinatario.no.disponible" />
								</c:otherwise>
							</c:choose>
						</div>

						<label for="comentariEsmena"><fmt:message key="solicitud.esmena.modal.comentari" /></label>
						<textarea class="form-control" id="comentariEsmena" name="comentari" rows="7"
							maxlength="2000" required></textarea>
					</div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary" data-dismiss="modal">
						<fmt:message key="solicitud.esmena.modal.cancelar" />
					</button>
					<button type="submit" class="btn btn-warning">
						<i class="fas fa-envelope"></i>&nbsp;
						<fmt:message key="solicitud.esmena.modal.enviar" />
					</button>
				</div>
			</form>
		</div>
	</div>
</div>

<script> 
    $(function(){
      $("#includedContentSolicitudServei").load("<c:url value="/operador/solicitudserveionlycontent/list/1?solicitudID=${solicitudForm.solicitud.solicitudID}" />");
      $("#includedContentSolicitudDocument").load("<c:url value="/operador/solicituddocumentonlycontent/list/1?solicitudID=${solicitudForm.solicitud.solicitudID}" />");
    });
</script>

<style type="text/css">
.pagination {
	display: none;
}

.table_section tbody td:nth-child(1) {
	width: 12rem;
}

.table_section td {
	vertical-align: middle;
	padding: 5px;
}

.table_section {
  margin-top: 10px;
  margin-bottom: 32px;
}

</style>

<script type="text/javascript">
/*     $(document).ready(function() {
	   	document.querySelectorAll('.tdformlabel').forEach(el => {
			el.className = 'tdformlabel';
			el.classList.add('table_section'); // a�ade la nueva clase
	   	});
    });
 */</script>

<hr />
<div id="includedContentSolicitudServei"></div>
<hr />
<div id="includedContentSolicitudDocument"></div>