<%@page import="com.blog.entities.register"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.entities.cart"%>
<%@page import="com.blog.helper.FactoryProvider"%>
<%@page import="com.blog.dao.cartdao"%>
<div id="header-wrap">

    <div class="top-content">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-6">
                    <div class="social-links">
                        <ul>
                            <li>
                                <a href="#"><i class="icon icon-facebook"></i></a>
                            </li>
                            <li>
                                <a href="#"><i class="icon icon-twitter"></i></a>
                            </li>
                            <li>
                                <a href="https://www.youtube.com/@vmclip3.028"><i class="icon icon-youtube-play"></i></a>
                            </li>
                            <li>
                                <a href="./../index.jsp" title="Blog"><i class="fa-solid fa-blog"></i></a>
                            </li>
                        </ul>
                    </div><!--social-links-->
                </div>
                <div class="col-md-6">
                    <div class="right-element">
                        <a href="../admin/index.jsp" class="user-account for-buy"><i
                                class="icon icon-user"></i><span>Account</span></a>

                        <%
                            register users = (register) session.getAttribute("current-user");
                            cartdao cartdao = new cartdao(FactoryProvider.getfactory());
                            List<cart> allcartitem = cartdao.getcartitems();
                            int totalcartitem = 0;
                            for (cart crtitm : allcartitem) {
                                if (users != null) {
                                    if (users.getUserId() == crtitm.getBuyer().getUserId()) {
                                        totalcartitem++;
                                    }
                                }
                            }
                        %>
                        <a href="cart.jsp" class="cart for-buy"><i class="icon icon-clipboard"></i><span>Cart:(<%=totalcartitem%>)</span></a>

                        <div class="action-menu">

                            <div class="search-bar">
                                <a href="#" class="search-button search-toggle" data-selector="#header-wrap">
                                    <i class="icon icon-search"></i>
                                </a>
                                <form role="search" method="get" class="search-box">
                                    <input class="search-field text search-input" placeholder="Search"
                                           type="search">
                                </form>
                            </div>
                        </div>

                    </div><!--top-right-->
                </div>

            </div>
        </div>
    </div><!--top-content-->

    <header id="header" style="padding: 17px 0;">
        <div class="container-fluid">
            <div style="display: flex;justify-content:space-between;">

                <div class="col-md-2" style="display: contents;">
                    <div class="main-logo">
                        <!--<a href="index.html"><img src="images/main-logo.png" alt="logo"></a>-->
                        <a href="index.jsp"><h1 class="m-0 p-0" style="line-height: 1; text-wrap: nowrap;">VMS-EBook</h1></a>
                    </div>

                </div>

                <div class="col-md-10 " style="display: contents;">

                    <nav id="navbar">
                        <div class="main-menu stellarnav">
                            <ul class="menu-list">
                                <li class="menu-item active"><a href="#home">Home</a></li>
                                <li class="menu-item has-sub">
                                    <a href="#pages" class="nav-link">Pages</a>

                                    <ul>
                                        <li class="active"><a href="index.html">Home</a></li>
                                        <li><a href="index.html">About</a></li>
                                        <li><a href="index.html">Styles</a></li>
                                        <li><a href="index.html">Blog</a></li>
                                        <li><a href="index.html">Post Single</a></li>
                                        <li><a href="index.html">Our Store</a></li>
                                        <li><a href="index.html">Product Single</a></li>
                                        <li><a href="index.html">Contact</a></li>
                                        <li><a href="index.html">Thank You</a></li>
                                    </ul>

                                </li>
                                <li class="menu-item"><a href="#featured-books" class="nav-link">Featured</a></li>
                                <li class="menu-item"><a href="#popular-books" class="nav-link">Popular</a></li>
                                <li class="menu-item"><a href="#special-offer" class="nav-link">Offer</a></li>
                                <li class="menu-item"><a href="#latest-blog" class="nav-link">Articles</a></li>
                                <li class="menu-item"><a href="./MyOrder.jsp" class="nav-link">My Books</a></li>
                            </ul>


                        </div>
                        <div class="hamburger ">
                            <span class="bar"></span>
                            <span class="bar"></span>
                            <span class="bar"></span>
                        </div>
                    </nav>

                </div>

            </div>
        </div>
    </header>

</div><!--header-wrap-->