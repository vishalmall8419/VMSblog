<%
    String message = (String) session.getAttribute("message");
    if (message != null) {


%>

<div class="col-sm-6 alert alert-success alert-dismissible fade show m-0" id="messageauto" role="alert">
    <span><strong>Hii</strong> <%out.println(message); %></span>
    <button type="button" class="close" data-dismiss="alert" aria-label="Close" id="messbutton">
        <span aria-hidden="true">&times;</span>
    </button>
</div>

<%            session.removeAttribute("message");
    }
%>

<script>
    setTimeout(function () {
        document.getElementById('messageauto').style.transition = 'all ease 1s';
        document.getElementById('messageauto').style.opacity = "0";
        setTimeout(function () {
            document.getElementById('messageauto').style.display = "none";
        }, 2300);
    }, 5000);
</script>