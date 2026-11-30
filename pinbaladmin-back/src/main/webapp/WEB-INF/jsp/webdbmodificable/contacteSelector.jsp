<c:choose>
	<c:when test="${not empty modificacioSolicitudForm}">
		<c:choose>
			<c:when test="${isEsmena}">
				<c:url var="contactePickerBaseUrl" value="/public/esmenarSolicitud/contacte-picker" />
			</c:when>
			<c:otherwise>
				<c:url var="contactePickerBaseUrl" value="/public/modificarsolicitud/contacte-picker" />
			</c:otherwise>
		</c:choose>
		<c:set var="contactePickerModsoliID"
			value="${modificacioSolicitudForm.modificacioSolicitud.modsoliID}" />
	</c:when>
	<c:otherwise>
		<c:url var="contactePickerBaseUrl" value="/operador/contacte-picker" />
		<c:set var="contactePickerModsoliID" value="" />
	</c:otherwise>
</c:choose>

<div id="contacte-picker"
	data-base-url="<c:out value='${contactePickerBaseUrl}'/>"
	data-modsoli-id="<c:out value='${contactePickerModsoliID}'/>"
	data-minimum-text="<fmt:message key='contacte.picker.minimum'/>"
	data-loading-text="<fmt:message key='contacte.picker.loading'/>"
	data-no-results-text="<fmt:message key='contacte.picker.noResults'/>"
	data-search-error-text="<fmt:message key='contacte.picker.searchError'/>"
	data-save-error-text="<fmt:message key='contacte.picker.saveError'/>"
	data-contact-text="<fmt:message key='contacte.picker.contact'/>"
	data-full-name-label="<fmt:message key='contacte.picker.fullName'/>">
	<div class="contacte-picker-modal" id="contacte-picker-modal" role="dialog"
		aria-modal="true" aria-labelledby="contacte-picker-title" style="display: none;">
		<div class="contacte-picker-panel">
			<div class="contacte-picker-header">
				<h2 id="contacte-picker-title"><fmt:message key="contacte.picker.title" /></h2>
				<button type="button" class="contacte-picker-close" aria-label="<fmt:message key='contacte.picker.close'/>">&times;</button>
			</div>

			<div class="contacte-picker-search">
				<label for="contacte-picker-term"><fmt:message key="contacte.picker.searchLabel" /></label>
				<div class="contacte-picker-search-row">
					<input type="search" id="contacte-picker-term" class="form-control"
						placeholder="<fmt:message key='contacte.picker.searchPlaceholder'/>" autocomplete="off">
					<button type="button" id="contacte-picker-search" class="btn btn-primary">
						<fmt:message key="contacte.picker.search" />
					</button>
				</div>
				<div id="contacte-picker-status" class="contacte-picker-status" role="status" aria-live="polite"></div>
				<ul id="contacte-picker-results" class="contacte-picker-results"></ul>
				<div class="contacte-picker-list-actions">
					<button type="button" id="contacte-picker-create" class="btn btn-default">
						<fmt:message key="contacte.picker.create" />
					</button>
				</div>
			</div>

			<section id="contacte-picker-details" class="contacte-picker-details" hidden>
				<h3><fmt:message key="contacte.picker.detailsTitle" /></h3>
				<p class="contacte-picker-global-note">
					<fmt:message key="contacte.picker.globalNote" />
				</p>
				<div class="contacte-picker-fields">
					<div><label><fmt:message key="contacte.picker.nif" /><input data-contact-field="nif" class="form-control" readonly></label></div>
					<div><label><fmt:message key="contacte.picker.name" /><input data-contact-field="nom" class="form-control" readonly></label></div>
					<div><label><fmt:message key="contacte.picker.surname1" /><input data-contact-field="llinatge1" class="form-control" readonly></label></div>
					<div><label><fmt:message key="contacte.picker.surname2" /><input data-contact-field="llinatge2" class="form-control" readonly></label></div>
					<div><label><fmt:message key="contacte.picker.position" /><input data-contact-field="carrec" class="form-control" readonly></label></div>
					<div><label><fmt:message key="contacte.picker.phone" /><input data-contact-field="telefon" class="form-control" readonly></label></div>
					<div><label><fmt:message key="contacte.picker.email" /><input data-contact-field="mail" class="form-control" readonly></label></div>
				</div>
				<div id="contacte-picker-detail-status" class="contacte-picker-status" role="status" aria-live="polite"></div>
				<div class="contacte-picker-actions">
					<button type="button" id="contacte-picker-edit" class="btn btn-default" disabled>
						<fmt:message key="contacte.picker.edit" />
					</button>
					<button type="button" id="contacte-picker-save" class="btn btn-primary" style="display: none;">
						<fmt:message key="contacte.picker.save" />
					</button>
					<button type="button" id="contacte-picker-clear" class="btn btn-default">
						<fmt:message key="contacte.picker.clear" />
					</button>
					<button type="button" id="contacte-picker-use" class="btn btn-success" disabled>
						<fmt:message key="contacte.picker.use" />
					</button>
					<button type="button" class="contacte-picker-close btn btn-default">
						<fmt:message key="contacte.picker.cancel" />
					</button>
				</div>
			</section>
		</div>
	</div>
</div>

<style>
	.contacte-picker-input-row { display: flex; width: 100%; gap: 6px; }
	.contacte-picker-input-row > input { flex: 1; min-width: 0; }
	.contacte-picker-modal {
		position: fixed; inset: 0; z-index: 20000; overflow-y: auto;
		padding: 5vh 12px; background: rgba(0, 0, 0, .55);
	}
	.contacte-picker-panel {
		width: min(820px, 100%); margin: 0 auto; padding: 20px;
		background: #fff; border-radius: 6px; box-shadow: 0 8px 28px rgba(0, 0, 0, .3);
	}
	.contacte-picker-header, .contacte-picker-search-row, .contacte-picker-list-actions,
	.contacte-picker-actions { display: flex; align-items: center; gap: 8px; }
	.contacte-picker-header { justify-content: space-between; }
	.contacte-picker-header h2 { margin: 0 0 16px; }
	.contacte-picker-header .contacte-picker-close {
		border: 0; background: transparent; color: inherit; font-size: 24px; cursor: pointer;
	}
	.contacte-picker-search-row input { flex: 1; min-width: 0; }
	.contacte-picker-status { min-height: 1.5em; margin: 6px 0; }
	.contacte-picker-results { max-height: 240px; overflow-y: auto; margin: 0; padding: 0; list-style: none; }
	.contacte-picker-result {
		display: flex; align-items: flex-start; flex-direction: column; width: 100%; gap: 4px; padding: 8px 10px;
		border: 0; border-bottom: 1px solid #ddd; background: #fff; text-align: left; cursor: pointer;
	}
	.contacte-picker-result-name { font-weight: 600; }
	.contacte-picker-result-full-name { color: #555; }
	.contacte-picker-result-info {
		display: flex; justify-content: flex-start; flex-wrap: wrap; width: 100%; gap: 12px; color: #555;
	}
	.contacte-picker-result-info span { overflow-wrap: anywhere; }
	.contacte-picker-result:hover, .contacte-picker-result[aria-current="true"] { background: #eef5fb; }
	.contacte-picker-list-actions { justify-content: flex-end; margin-top: 10px; }
	.contacte-picker-details { margin-top: 20px; padding-top: 16px; border-top: 1px solid #ddd; }
	.contacte-picker-fields { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 10px; }
	.contacte-picker-fields label { display: block; font-weight: 600; }
	.contacte-picker-fields input { margin-top: 4px; font-weight: 400; }
	.contacte-picker-global-note { color: #555; }
	.contacte-picker-actions { justify-content: flex-end; flex-wrap: wrap; margin-top: 14px; }
	@media (max-width: 600px) {
		.contacte-picker-fields { grid-template-columns: 1fr; }
		.contacte-picker-search-row { align-items: stretch; flex-direction: column; }
	}
</style>

<script>
	$(document).ready(function () {
			var root = $('#contacte-picker');
			if (!root.length) return;

			var baseUrl = root.attr('data-base-url');
			var modsoliID = root.attr('data-modsoli-id');
			var isPublic = baseUrl.indexOf('/public/') !== -1;
			var modal = $('#contacte-picker-modal');
			var termInput = $('#contacte-picker-term');
			var results = $('#contacte-picker-results');
			var status = $('#contacte-picker-status');
			var detailStatus = $('#contacte-picker-detail-status');
			var details = $('#contacte-picker-details');
			var modalTitle = $('#contacte-picker-title');
			var baseModalTitle = $.trim(modalTitle.text());
			var candidate = null;
			var activeSelect = null;
			var currentPage = 0;
			var hasMore = false;
			var loadingMore = false;
			var searchTimer = null;
			var searchGeneration = 0;
			var detailGeneration = 0;

			function requestUrl(path) {
				return baseUrl + '/' + path;
			}

			function requestData(data) {
				var request = $.extend({}, data);
				if (isPublic) request.modsoliID = modsoliID;
				return request;
			}

			function showError(xhr, target, fallback) {
				var response = xhr && xhr.responseJSON;
				target.text(response && response.error ? response.error : fallback);
			}

			function fullName(contact) {
				if (contact.nombrecompleto) return contact.nombrecompleto;
				return [contact.nom, contact.llinatge1, contact.llinatge2].filter(Boolean).join(' ');
			}

			function visibleNif(nif) {
				if (!isPublic || !nif) return nif;
				if (nif.length <= 5) return new Array(nif.length + 1).join('*');
				return nif.substring(0, 2) + new Array(nif.length - 4).join('*') + nif.substring(nif.length - 3);
			}

			function contactLabel(contact) {
				return [fullName(contact), visibleNif(contact.nif), contact.mail].filter(Boolean).join(' | ');
			}

			function resetDetails() {
				candidate = null;
				details.prop('hidden', true);
				detailStatus.empty();
				details.find('[data-contact-field]').val('').prop('readonly', true);
				$('#contacte-picker-edit').prop('disabled', true).show();
				$('#contacte-picker-save').hide();
				$('#contacte-picker-use').prop('disabled', true);
			}

			function displayDetails(contact) {
				candidate = contact;
				details.prop('hidden', false);
				detailStatus.empty();
				$.each(contact, function (key, value) {
					details.find('[data-contact-field="' + key + '"]').val(value || '');
				});
				details.find('[data-contact-field]').prop('readonly', true);
				$('#contacte-picker-edit').toggle(!!contact.contacteID)
					.prop('disabled', !contact.contacteID || !contact.editable);
				$('#contacte-picker-save').hide();
				$('#contacte-picker-use').prop('disabled', !contact.contacteID);
			}

			function loadDetails(contacteID) {
				var generation = ++detailGeneration;
				resetDetails();
				detailStatus.text(root.attr('data-loading-text'));
				$.ajax({
					url: requestUrl(encodeURIComponent(contacteID)),
					type: 'GET',
					data: requestData({}),
					dataType: 'json',
					success: function (contact) {
						if (generation === detailGeneration) displayDetails(contact);
					},
					error: function (xhr) {
						if (generation === detailGeneration) {
							showError(xhr, detailStatus, root.attr('data-search-error-text'));
						}
					}
				});
			}

			function renderResults(items, append) {
				if (!append) results.empty();
				if (!items || !items.length) {
					if (!append) status.text(root.attr('data-no-results-text'));
					return;
				}
				$.each(items, function (_, item) {
					var button = $('<button>', {
						type: 'button',
						class: 'contacte-picker-result',
						'data-contacte-id': item.id
					});
					var nameParts = [item.nom, item.llinatge1, item.llinatge2].filter(Boolean).join(' ');
					button.append($('<span>', { class: 'contacte-picker-result-name' })
						.text(nameParts || item.nombrecompleto || (root.attr('data-contact-text') + ' ' + item.id)));
					if (item.nombrecompleto) {
						button.append($('<span>', { class: 'contacte-picker-result-full-name' })
							.text(root.attr('data-full-name-label') + ': ' + item.nombrecompleto));
					}
					var info = $('<span>', { class: 'contacte-picker-result-info' });
					if (item.nif) info.append($('<span>').text(item.nif));
					if (item.mail) info.append($('<span>').text(item.mail));
					button.append(info);
					var itemElement = $('<li>').append(button);
					if (candidate && String(candidate.contacteID) === String(item.id)) {
						button.attr('aria-current', 'true');
					}
					results.append(itemElement);
				});
			}

			function search(page, append) {
				var term = $.trim(termInput.val());
				if (term.length < 2) {
					searchGeneration++;
					loadingMore = false;
					hasMore = false;
					status.text(root.attr('data-minimum-text'));
					results.empty();
					return;
				}
				var generation = ++searchGeneration;
				loadingMore = true;
				status.text(root.attr('data-loading-text'));
				$.ajax({
					url: requestUrl('search'),
					type: 'GET',
					data: requestData({ term: term, page: page }),
					dataType: 'json',
					success: function (response) {
						if (generation !== searchGeneration) return;
						loadingMore = false;
						currentPage = page;
						hasMore = !!response.hasMore;
						status.empty();
						renderResults(response.items, !!append);
						if (hasMore && results[0].scrollHeight <= results[0].clientHeight) {
							search(currentPage + 1, true);
						}
					},
					error: function (xhr) {
						if (generation === searchGeneration) {
							loadingMore = false;
							showError(xhr, status, root.attr('data-search-error-text'));
							if (!append) results.empty();
						}
					}
				});
			}

			function openModal(select) {
				activeSelect = select;
				var rowLabel = $(select).closest('tr').find('label').first().text().trim();
				var contactType = rowLabel
					.replace(/^[*:\s]+|[*:\s]+$/g, '')
					.replace(/^(contacte|contacto|contact)\s+/i, '')
					.trim();
				if (contactType) {
					contactType = contactType.charAt(0).toUpperCase() + contactType.slice(1);
				}
				modalTitle.text(contactType ? baseModalTitle + ' ' + contactType : baseModalTitle);
				termInput.val('');
				status.empty();
				results.empty();
				currentPage = 0;
				hasMore = false;
				loadingMore = false;
				searchGeneration++;
				modal.show();
				if (select.value) loadDetails(select.value);
				else resetDetails();
				termInput.trigger('focus');
			}

			function closeModal() {
				clearTimeout(searchTimer);
				searchGeneration++;
				detailGeneration++;
				modal.hide();
				activeSelect = null;
			}

			function clearSelection() {
				if (!activeSelect) return;
				activeSelect.value = '';
				$(activeSelect).trigger('change');
				$(activeSelect).nextAll('.contacte-picker-input-row').first().find('input').val('');
				closeModal();
			}

			function setEditMode(createNew) {
				details.find('[data-contact-field]').prop('readonly', false);
				$('#contacte-picker-edit').hide();
				$('#contacte-picker-save').show().data('create-new', createNew);
				$('#contacte-picker-use').prop('disabled', true);
				detailStatus.empty();
				details.find('[data-contact-field="nif"]').trigger('focus');
			}

			function saveContact() {
				var fields = {};
				details.find('[data-contact-field]').each(function () {
					fields[this.getAttribute('data-contact-field')] = $.trim($(this).val());
				});
				var createNew = $('#contacte-picker-save').data('create-new');
				var isCreate = createNew || !candidate || !candidate.contacteID;
				var url = isCreate ? requestUrl('create')
					: requestUrl(encodeURIComponent(candidate.contacteID) + '/update');
				if (isPublic) fields.modsoliID = modsoliID;
				$('#contacte-picker-save').prop('disabled', true);
				detailStatus.text(root.attr('data-loading-text'));
				$.ajax({
					url: url,
					type: 'POST',
					data: fields,
					dataType: 'json',
					success: function (contact) {
						displayDetails(contact);
						$('#contacte-picker-save').prop('disabled', false);
					},
					error: function (xhr) {
						showError(xhr, detailStatus, root.attr('data-save-error-text'));
						$('#contacte-picker-save').prop('disabled', false);
					}
				});
			}

			$('select[name^="solicitud.contacte"], select[name^="modificacioSolicitud.contacte"]').each(function () {
				var select = this;
				if ($(select).data('contacte-picker')) return;
				$(select).data('contacte-picker', true).hide();
				var rowLabel = $(select).closest('tr').find('label').first().text().trim();
				var wrapper = $('<div class="contacte-picker-input-row"></div>');
				var display = $('<input type="text" class="form-control" readonly>')
					.attr('aria-label', rowLabel);
				var button = $('<button type="button" class="btn btn-default"></button>')
					.html('<i class="fas fa-search"></i>')
					.on('click', function () { openModal(select); });
				wrapper.append(display, button);
				$(select).after(wrapper);
				if (select.value) {
					var selectedOption = select.options[select.selectedIndex];
					if (selectedOption) display.val(selectedOption.text);
				}
			});

			$('#contacte-picker-search').on('click', function () {
				clearTimeout(searchTimer);
				search(0);
			});
			termInput.on('input', function () {
				clearTimeout(searchTimer);
				searchTimer = setTimeout(function () { search(0); }, 500);
			});
			termInput.on('keydown', function (event) {
				if (event.which === 13) {
					event.preventDefault();
					clearTimeout(searchTimer);
					search(0);
				}
			});
			results.on('click', '.contacte-picker-result', function () {
				loadDetails($(this).attr('data-contacte-id'));
			});
			results.on('scroll', function () {
				var list = this;
				if (hasMore && !loadingMore && list.scrollTop + list.clientHeight >= list.scrollHeight - 40) {
					search(currentPage + 1, true);
				}
			});
			$('#contacte-picker-create').on('click', function () {
				resetDetails();
				details.prop('hidden', false);
				$('#contacte-picker-edit').hide();
				$('#contacte-picker-save').show().data('create-new', true);
				details.find('[data-contact-field]').prop('readonly', false);
				details.find('[data-contact-field="nif"]').trigger('focus');
			});
			$('#contacte-picker-edit').on('click', function () { setEditMode(false); });
			$('#contacte-picker-save').on('click', saveContact);
			$('#contacte-picker-use').on('click', function () {
				if (!activeSelect || !candidate || !candidate.contacteID) return;
				var id = String(candidate.contacteID);
				var option = null;
				var emptyOption = null;
				$.each(activeSelect.options, function (_, entry) {
					if (entry.value === id) option = entry;
					if (entry.value === '') emptyOption = entry;
				});
				if (!option) {
					if (!emptyOption) activeSelect.add(new Option('', '', false, false));
					option = new Option(contactLabel(candidate), id, true, true);
					activeSelect.add(option);
				} else {
					option.text = contactLabel(candidate);
				}
				activeSelect.value = id;
				$(activeSelect).trigger('change');
				$(activeSelect).nextAll('.contacte-picker-input-row').first().find('input')
					.val(contactLabel(candidate));
				closeModal();
			});
			$('#contacte-picker-clear').on('click', clearSelection);
			$('.contacte-picker-close').on('click', closeModal);
			modal.on('click', function (event) {
				if (event.target === this) closeModal();
			});
			$(document).on('keydown.contactePicker', function (event) {
				if (event.which === 27 && modal.is(':visible')) closeModal();
			});
	});
</script>
