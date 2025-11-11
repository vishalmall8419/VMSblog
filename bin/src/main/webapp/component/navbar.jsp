<%@page import="com.blog.entities.register"%>
<nav class="navbar navbar-expand-lg" style=" padding: 0.2rem 1rem !important;">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <div style="background:url('./images/vmsblog logo hd.png') center center no-repeat;background-size: cover;width: 185px; height: 72px;"></div>
        </a>



        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-lg-5 me-lg-auto">
                <li class="nav-item">
                    <a class="nav-link click-scroll" href="#section_1">Home</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link click-scroll" href="#section_2">Browse Topics</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link click-scroll" href="#section_3">How it works</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link click-scroll" href="#section_4">FAQs</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link click-scroll" href="#section_5">Contact</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link click-scroll" href="./VMS-EBook/index.jsp">E-Book</a>
                </li>

                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle" href="#" id="navbarLightDropdownMenuLink" role="button" data-bs-toggle="dropdown" aria-expanded="false">More</a>
                    <ul class="dropdown-menu dropdown-menu-light" aria-labelledby="navbarLightDropdownMenuLink">
                        <li><a class="dropdown-item" href="./allcategories.jsp">All Category</a></li>
                        <li><a class="dropdown-item" href="./allsubcategory.jsp">All Sub Category</a></li>
                        <li><a class="dropdown-item" href="./allblogs.jsp">All Blogs</a></li>
                        <li><a class="dropdown-item" href="./contact.jsp">Contact Form</a></li>
                        <li><a class="dropdown-item d-lg-none ms-auto me-4" href="./registration.jsp">Register</a></li>
                        <li><a class="dropdown-item d-lg-none ms-auto me-4" href="./login.jsp">Login</a></li>
                    </ul>
                </li>
            </ul>

            <div class="d-none d-lg-block">
                <div class="nav-item dropdown ">
                    <%  register userim = (register) session.getAttribute("current-user");

                        if (userim == null) {
                    %>
                    <a class="nav-link navbar-icon bi-person smoothscroll" href="#" id="navbarLightDropdownMenuLink" role="button" data-bs-toggle="dropdown" aria-expanded="false"></a>

                    <ul class="dropdown-menu dropdown-menu-light " style="margin-left: -8px; margin-top: 10px;" aria-labelledby="navbarLightDropdownMenuLink">
                        <li><a class="dropdown-item" href="./registration.jsp">Register</a></li>
                        <li><a class="dropdown-item" href="./login.jsp">Login</a></li>
                    </ul>
                    <%} else {%>
                    <a class="nav-link smoothscroll" href="#" id="navbarLightDropdownMenuLink" role="button" data-bs-toggle="dropdown" aria-expanded="false"><img class="navbar-icon" src="./images/gallery/userImage/<%=userim.getUserImage()%>"></a>

                    <ul class="dropdown-menu dropdown-menu-light " style="margin-left: -8px; margin-top: 10px;" aria-labelledby="navbarLightDropdownMenuLink">
                        <li><a class="dropdown-item" href="./admin/index.jsp ">Dashboard</a></li>
                        <li><a class="dropdown-item" href="./logoutservlet">Logout</a></li>
                    </ul>
                    <%}%>

                </div>
            </div>
        </div>
    </div>
</nav>
