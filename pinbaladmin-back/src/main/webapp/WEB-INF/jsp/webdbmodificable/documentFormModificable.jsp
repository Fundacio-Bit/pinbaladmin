
<c:if test="${editandoDocumento}">
    <script>
        $(function () {
            $('input[name="fitxerOriginalID"]')
                .prop('required', false)
                .removeAttr('required');
        });
    </script>
</c:if>