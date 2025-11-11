<%@page import="java.util.Scanner"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.dao.userdao"%>
<%@page import="com.blog.entities.register"%>
<%
    register users = (register) session.getAttribute("current-user");

    if (users == null) {
        session.setAttribute("message", "You are not logged in yet");
        response.sendRedirect("../login.jsp");
        return;
    } else if (users.getType().trim().equals("user")) {
        response.sendRedirect("../userpanel/index.jsp");
    } else {

        userdao getstatus = new userdao(FactoryProvider.getfactory());
        List<register> allusersforstatues = getstatus.getusers();

        for (register alluserid : allusersforstatues) {
            register blockbystatus = getstatus.getuserbyid(alluserid.getUserId());
            if (users.getUserId() == blockbystatus.getUserId()) {
                if (blockbystatus.getAccountstatus().trim().equals("inactive")) {
                    session.setAttribute("accountStatus", "Your account is temporarly in active ");
                    session.setAttribute("tocontect", "Please contect to our executive");
                    response.sendRedirect("../inactiveUser.jsp");
                } else {
                    if (users.getType().trim().equals("user")) {
                        response.sendRedirect("../userpanel/index.jsp");
                    }
                }
            }

        }
    }
%>   

<!--header-->
<div class="header" style="background-image: linear-gradient(15deg, #13547a 0%, #80d0c7 100%);">
    <div class="header-left" style="background:#13547a;">
        <a class="navbar-brand" href="../index.jsp">
            <div style="background:url('../images/adminlogo.png ' ) center center no-repeat;background-size: cover;width: 140px; height: 55px;"></div>
        </a>
    </div>
    <a href="javascript:void(0);" id="toggle_btn" onclick="mainHead()">
        <i class="fas fa-align-left"></i>
    </a>
    <div class="top-nav-search">
        <form>
            <input type="text" class="form-control" placeholder="Search here">
            <button class="btn" type="submit"><i class="fas fa-search"></i></button>
        </form>
    </div>
    <a class="mobile_btn" id="mobile_btn">
        <i class="fas fa-bars"></i>
    </a>
    <ul class="nav user-menu">
        <li class="nav-item dropdown noti-dropdown">
            <a href="#" class="dropdown-toggle nav-link" data-toggle="dropdown">
                <i class="far fa-bell"></i> <span class="badge badge-pill">3</span>
            </a>
            <div class="dropdown-menu notifications">
                <div class="topnav-dropdown-header">
                    <span class="notification-title">Notifications</span>
                    <a href="javascript:void(0)" class="clear-noti"> Clear All </a>
                </div>
                <div class="noti-content">
                    <ul class="notification-list">
                        <li class="notification-message">
                            <a href="#">
                                <div class="media">
                                    <span class="avatar avatar-sm">
                                        <img class="avatar-img rounded-circle" alt="User Image" src="assets/img/profiles/avatar-02.jpg">
                                    </span>
                                    <div class="media-body">
                                        <p class="noti-details"><span class="noti-title">Carlson Tech</span> has approved <span class="noti-title">your estimate</span></p>
                                        <p class="noti-time"><span class="notification-time">4 mins ago</span></p>
                                    </div>
                                </div>
                            </a>
                        </li>
                        <li class="notification-message">
                            <a href="#">
                                <div class="media">
                                    <span class="avatar avatar-sm">
                                        <img class="avatar-img rounded-circle" alt="User Image" src="assets/img/profiles/avatar-11.jpg">
                                    </span>
                                    <div class="media-body">
                                        <p class="noti-details"><span class="noti-title">International Software Inc</span> has sent you a invoice in the amount of <span class="noti-title">$218</span></p>
                                        <p class="noti-time"><span class="notification-time">6 mins ago</span></p>
                                    </div>
                                </div>
                            </a>
                        </li>
                        <li class="notification-message">
                            <a href="#">
                                <div class="media">
                                    <span class="avatar avatar-sm">
                                        <img class="avatar-img rounded-circle" alt="User Image" src="assets/img/profiles/avatar-17.jpg">
                                    </span>
                                    <div class="media-body">
                                        <p class="noti-details"><span class="noti-title">John Hendry</span> sent a cancellation request <span class="noti-title">Apple iPhone XR</span></p>
                                        <p class="noti-time"><span class="notification-time">8 mins ago</span></p>
                                    </div>
                                </div>
                            </a>
                        </li>
                        <li class="notification-message">
                            <a href="#">
                                <div class="media">
                                    <span class="avatar avatar-sm">
                                        <img class="avatar-img rounded-circle" alt="User Image" src="assets/img/profiles/avatar-13.jpg">
                                    </span>
                                    <div class="media-body">
                                        <p class="noti-details"><span class="noti-title">Mercury Software Inc</span> added a new product <span class="noti-title">Apple MacBook Pro</span></p>
                                        <p class="noti-time"><span class="notification-time">12 mins ago</span></p>
                                    </div>
                                </div>
                            </a>
                        </li>
                    </ul>
                </div>
                <div class="topnav-dropdown-footer">
                    <a href="#">View all Notifications</a>
                </div>
            </div>
        </li>
        <li class="nav-item dropdown has-arrow">
            <a href="#" class="dropdown-toggle nav-link" data-toggle="dropdown">
                <span class="user-img"><img class="rounded-circle" style="height:31px;width:31px;" src="../images/gallery/userImage/<%=users.getUserImage()%>" width="31" alt="<%=users.getUsername()%>"></span>
            </a>
            <div class="dropdown-menu">
                <div class="user-header">
                    <div class="avatar avatar-sm">
                        <img src="../images/gallery/userImage/<%=users.getUserImage()%>" alt="<%=users.getUsername()%>" class="avatar-img rounded-circle">
                    </div>
                    <div class="user-text">
                        <h6><%=users.getUsername()%></h6>
                        <p class="text-muted mb-0"><%=users.getUseremail()%></p>
                    </div>
                </div>
                <a class="dropdown-item" href="profile.jsp">My Profile</a>
                <a class="dropdown-item" href="../logoutservlet">Logout</a>
            </div>
        </li>
    </ul>
</div>



<!--sidebar-->



<div class="sidebar" id="sidebar" style="background-image: linear-gradient(0deg, #80d0c7 0%, #13547a 65%);">
    <div class="sidebar-inner slimscroll">
        <div id="sidebar-menu" class="sidebar-menu">
            <ul>
                <li class="menu-title">
                    <span>Main Menu</span>
                </li>
                <li id="toggleElement1" class="submenu" >
                    <a href="#"><i class="fa-brands fa-dashcube"></i><span> Dashboard</span> <span class="menu-arrow"></span></a>
                    <ul id="togle1">
                        <li> <a href="index.jsp" id="toggleElement1a" >Admin</a></li>

                    </ul>
                </li>
                <li  class="submenu" id="toggleElement4">
                    <a href="#"><i class="fa-solid fa-user-gear"></i><span> Users </span> <span class="menu-arrow"></span></a>
                    <ul id="togle4">
                        <li><a href="adduser.jsp" id="toggleElement4a">Add User</a></li>
                        <li><a href="viewuser.jsp" id="toggleElement4b">View Users</a></li>

                        <%
                            userdao custombubbonforviewactivinactive = new userdao(FactoryProvider.getfactory());
                            List<register> vaaactivenduser = custombubbonforviewactivinactive.getusers();

                            Scanner scanner = new Scanner(System.in);
                            int ll = 0;
                            for (register ppp : vaaactivenduser) {
                                ll++;
                            }

                            int forarrays = 0;
                            int arraylena = 0;

                            for (register alblog : vaaactivenduser) {
                                if (alblog.getType().trim().equals("user")) {
                                    if (alblog.getAccountstatus().trim().equals("active")) {
                                        int array[] = new int[ll];
                                        forarrays++;
                                        arraylena = array.length;
                                    }
                                }
                            }

                            if (arraylena > 0) {

                        %>

                        <li><a href="viewactiveuser.jsp" id="toggleElement4c">View Active Users</a></li>
                            <%}
                                int lll = 0;
                                for (register ppp : vaaactivenduser) {
                                    lll++;
                                }

                                int forarraysa = 0;
                                int arraylenal = 0;
                                for (register alblog : vaaactivenduser) {
                                    if (alblog.getType().trim().equals("user")) {
                                        if (alblog.getAccountstatus().trim().equals("inactive")) {
                                            int array[] = new int[lll];
                                            forarraysa++;
                                            arraylenal = array.length;
                                        }
                                    }
                                }

                                if (arraylenal > 0) {
                            %>
                        <li><a href="viewinactiveuser.jsp" id="toggleElement4d">View Inactive Users</a></li>
                            <%}%>
                    </ul>
                </li>
                <li class="menu-title">
                    <span>Blogging</span>
                </li>
                <li  class="submenu" id="toggleElement2">
                    <a href="#"><i class="fa-solid fa-list"></i><span> Category </span> <span class="menu-arrow"></span></a>
                    <ul id="togle2">
                        <li><a href="addcategory.jsp" id="toggleElement2a">Add Categories</a></li>
                        <li><a href="viewcategory.jsp" id="toggleElement2c">View Categories</a></li>
                    </ul>
                </li>
                <li  class="submenu" id="toggleElementpp">
                    <a href="#"><i class="fa-solid fa-table-cells"></i><span>Sub Category </span> <span class="menu-arrow"></span></a>
                    <ul id="toglepp">
                        <li><a href="addsubcategory.jsp" id="toggleElementppa">Add Sub Categories</a></li>
                        <li><a href="viewsubcategory.jsp" id="toggleElementppb">View Sub Categories</a></li>
                    </ul>
                </li>
                <li  class="submenu" id="toggleElement3">
                    <a href="#"><i class="fa-solid fa-blog"></i><span> Blogs </span> <span class="menu-arrow"></span></a>
                    <ul id="togle3">

                        <li><a href="addcategoryinblogforsubcategory.jsp" id="toggleElement3a">Add Blogs</a></li>
                        <li><a href="viewblogs.jsp" id="toggleElement3b">View Blogs</a></li>
                        <li><a href="categoryforaddcontent.jsp" id="toggleElement3c">Add Content</a></li>
                        <li><a href="viewcontent.jsp" id="toggleElement3d">View content</a></li>
                    </ul>
                </li>


                <li class="menu-title">
                    <span>Ecommerce</span>
                </li>
                <li  class="submenu" id="toggleElement6">
                    <a href="#"><i class="fa-solid fa-swatchbook"></i><span> E-Book</span> <span class="menu-arrow"></span></a>
                    <ul id="togle6">
                        <li><a href="addbookcat.jsp" id="toggleElement6a">Add Book Category</a></li>                       
                        <li><a href="addebook.jsp" id="toggleElement6b">Add E-Book</a></li>
                        <li><a href="ViewEbook.jsp" id="toggleElement6c">View E-books</a></li>
                        <li><a href="#!" id="toggleElement6d">Orders</a></li>                       
                    </ul>
                </li>

                <li class="menu-title">
                    <span>Contact</span>
                </li>
                <li  class="submenu" id="toggleElement7">
                    <a href="#"><i class="fa-solid fa-envelope-open-text"></i><span>Message & Reports</span> <span class="menu-arrow"></span></a>
                </li>
                <li  class="submenu" id="toggleElement5">
                    <a href="#"><i class="fa-solid fa-network-wired"></i><span> Subscriber</span> <span class="menu-arrow"></span></a>
                    <ul id="togle5">
                        <li><a href="viewsubscriber.jsp" id="toggleElement5a">View Subscriber</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</div>


<!--sidebar end-->