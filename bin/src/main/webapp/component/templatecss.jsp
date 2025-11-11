
<style>


    body::-webkit-scrollbar{
        display: none;
    }
    *::first-letter{
        text-transform: capitalize;
    }
    :root {
        --white-color:                  #ffffff;
        --primary-color:                #13547a;
        --secondary-color:              #80d0c7;
        --section-bg-color:             #f0f8ff;
        --custom-btn-bg-color:          #80d0c7;
        --custom-btn-bg-hover-color:    #13547a;
        --dark-color:                   #000000;
        --p-color:                      #717275;
        --border-color:                 #7fffd4;
        --link-hover-color:             #13547a;

        --body-font-family:             'Open Sans', sans-serif;
        --title-font-family:            'Montserrat', sans-serif;

        --h1-font-size:                 58px;
        --h2-font-size:                 46px;
        --h3-font-size:                 32px;
        --h4-font-size:                 28px;
        --h5-font-size:                 24px;
        --h6-font-size:                 22px;
        --p-font-size:                  20px;
        --menu-font-size:               14px;
        --btn-font-size:                18px;
        --copyright-font-size:          16px;

        --border-radius-large:          100px;
        --border-radius-medium:         20px;
        --border-radius-small:          10px;

        --font-weight-normal:           400;
        --font-weight-medium:           500;
        --font-weight-semibold:         600;
        --font-weight-bold:             700;
    }

    body {
        background-color: var(--white-color);
        font-family: var(--body-font-family);
    }


    /*---------------------------------------
      TYPOGRAPHY               
    -----------------------------------------*/

    h2,
    h3,
    h4,
    h5,
    h6 {
        color: var(--dark-color);
    }

    h1,
    h2,
    h3,
    h4,
    h5,
    h6 {
        font-family: var(--title-font-family);
        font-weight: var(--font-weight-semibold);
    }

    h1 {
        font-size: var(--h1-font-size);
        font-weight: var(--font-weight-bold);
    }

    h2 {
        font-size: var(--h2-font-size);
        font-weight: var(--font-weight-bold);
    }

    h3 {
        font-size: var(--h3-font-size);
    }

    h4 {
        font-size: var(--h4-font-size);
    }

    h5 {
        font-size: var(--h5-font-size);
    }

    h6 {
        color: var(--primary-color);
        font-size: var(--h6-font-size);
    }

    p {
        color: var(--p-color);
        font-size: var(--p-font-size);
        font-weight: var(--font-weight-normal);
    }

    ul li {
        color: var(--p-color);
        font-size: var(--p-font-size);
        font-weight: var(--font-weight-normal);
    }

    a,
    button {
        touch-action: manipulation;
        transition: all 0.3s;
    }

    a {
        display: inline-block;
        color: var(--primary-color);
        text-decoration: none;
    }

    a:hover {
        color: var(--link-hover-color);
    }

    b,
    strong {
        font-weight: var(--font-weight-bold);
    }


    /*---------------------------------------
      SECTION               
    -----------------------------------------*/
    .section-padding {
        padding-top: 100px;
        padding-bottom: 100px;
    }

    .section-bg {
        background-color: var(--section-bg-color);
    }

    .section-overlay {
        background-image: linear-gradient(15deg, #13547a 0%, #80d0c7 100%);
        position: absolute;
        top: 0;
        left: 0;
        pointer-events: none;
        width: 100%;
        height: 100%;
        opacity: 0.85;
    }

    .section-overlay + .container {
        position: relative;
    }

    .tab-content {
        background-color: var(--white-color);
        border-radius: var(--border-radius-medium);
    }

    .nav-tabs {
        border-bottom: 1px solid #ecf3f2;
        margin-bottom: 40px;
        justify-content: center;
    }

    .nav-tabs .nav-link {
        border-radius: 0;
        border-top: 0;
        border-right: 0;
        border-left: 0;
        color: var(--p-color);
        font-family: var(--title-font-family);
        font-size: var(--btn-font-size);
        font-weight: var(--font-weight-medium);
        padding: 15px 25px;
        transition: all 0.3s;
    }

    .nav-tabs .nav-link:first-child {
        margin-right: 20px;
    }

    .nav-tabs .nav-item.show .nav-link,
    .nav-tabs .nav-link.active,
    .nav-tabs .nav-link:focus,
    .nav-tabs .nav-link:hover {
        border-bottom-color: var(--primary-color);
        color: var(--primary-color);
    }


    /*---------------------------------------
      CUSTOM ICON COLOR               
    -----------------------------------------*/
    .custom-icon {
        color: var(--secondary-color);
    }


    /*---------------------------------------
      CUSTOM BUTTON               
    -----------------------------------------*/
    .custom-btn {
        background: var(--custom-btn-bg-color);
        border: 2px solid transparent;
        border-radius: var(--border-radius-large);
        color: var(--white-color);
        font-size: var(--btn-font-size);
        font-weight: var(--font-weight-semibold);
        line-height: normal;
        transition: all 0.3s;
        padding: 10px 20px;
    }

    .custom-btn:hover {
        background: var(--custom-btn-bg-hover-color);
        color: var(--white-color);
    }

    .custom-border-btn {
        background: transparent;
        border: 2px solid var(--custom-btn-bg-color);
        color: var(--custom-btn-bg-color);
    }

    .custom-border-btn:hover {
        background: var(--custom-btn-bg-color);
        border-color: transparent;
        color: var(--white-color);
    }

    .custom-btn-bg-white {
        border-color: var(--white-color);
        color: var(--white-color);
    }


    /*---------------------------------------
      SITE HEADER              
    -----------------------------------------*/
    .site-header {
        background-image: linear-gradient(15deg, #13547a 0%, #80d0c7 100%);
        padding-top: 150px;
        padding-bottom: 80px;
    }

    .site-header .container {
        height: 100%;
    }

    .breadcrumb-item+.breadcrumb-item::before,
    .breadcrumb-item a:hover,
    .breadcrumb-item.active {
        color: var(--white-color);
    }

    .site-header .custom-icon {
        color: var(--white-color);
        font-size: var(--h4-font-size);
    }

    .site-header .custom-icon:hover {
        color: var(--secondary-color);
    }


    /*---------------------------------------
      NAVIGATION              
    -----------------------------------------*/
    .sticky-wrapper {
        position: absolute;
        top: 0;
        right: 0;
        left: 0;
    }

    .sticky-wrapper.is-sticky .navbar {
        background-color: var(--secondary-color);
    }

    .navbar {
        background: transparent;
        border-bottom: 1px solid rgba(128, 208, 199, 0.35);
        z-index: 9;
    }

    .navbar-brand,
    .navbar-brand:hover {
        font-size: var(--h3-font-size);
        font-weight: var(--font-weight-bold);
        display: block;
    }

    .navbar-brand span {
        font-family: var(--title-font-family);
    }

    .navbar-expand-lg .navbar-nav .nav-link {
        border-radius: var(--border-radius-large);
        margin: 10px;
        padding: 10px;
    }

    .navbar-nav .nav-link {
        display: inline-block;
        color: var(--white-color);
        font-family: var(--title-font-family);
        font-size: var(--menu-font-size);
        font-weight: var(--font-weight-medium);
        text-transform: uppercase;
        letter-spacing: 0.5px;
        position: relative;
        padding-top: 15px;
        padding-bottom: 15px;
    }

    .navbar-nav .nav-link.active,
    .navbar-nav .nav-link:hover {
        color: var(--primary-color);
    }

    .navbar .dropdown-menu {
        background: var(--white-color);
        box-shadow: 0 1rem 3rem rgba(0,0,0,.175);
        border: 0;
        display: inherit;
        opacity: 0;
        min-width: 9rem;
        margin-top: 20px;
        padding: 13px 0 10px 0;
        transition: all 0.3s;
        pointer-events: none;
    }

    .navbar .dropdown-menu::before {
        content: "";
        width: 0;
        height: 0;
        border-left: 20px solid transparent;
        border-right: 20px solid transparent;
        border-bottom: 15px solid var(--white-color);
        position: absolute;
        top: -10px;
        left: 10px;
    }

    .navbar .dropdown-item {
        display: inline-block;
        color: var(--p-bg-color);
        font-family: var(--title-font-family);
        font-size: var(--menu-font-size);
        font-weight: var(--font-weight-medium);
        text-transform: uppercase;
        letter-spacing: 0.5px;
        position: relative;
    }

    .navbar .dropdown-item.active,
    .navbar .dropdown-item:active,
    .navbar .dropdown-item:focus,
    .navbar .dropdown-item:hover {
        background: transparent;
        color: var(--primary-color);
    }

    .navbar .dropdown-toggle::after {
        content: "\f282";
        display: inline-block;
        font-family: bootstrap-icons !important;
        font-size: var(--copyright-font-size);
        font-style: normal;
        font-weight: normal !important;
        font-variant: normal;
        text-transform: none;
        line-height: 1;
        vertical-align: -.125em;
        -webkit-font-smoothing: antialiased;
        -moz-osx-font-smoothing: grayscale;
        position: relative;
        left: 2px;
        border: 0;
    }

    @media screen and (min-width: 992px) {
        .navbar .dropdown:hover .dropdown-menu {
            opacity: 1;
            margin-top: 0;
            pointer-events: auto;
        }
    }

    .navbar-icon {
        background: var(--white-color);
        border-radius: var(--border-radius-large);
        display: inline-block;
        font-size: var(--h5-font-size);
        width: 40px;
        height: 40px;
        line-height: 40px;
        text-align: center;
        transition: all 0.3s ease;
    }

    .navbar-icon:hover {
        background: var(--primary-color);
        color: var(--white-color);
    }

    .navbar-toggler {
        border: 0;
        padding: 0;
        cursor: pointer;
        margin: 0;
        width: 30px;
        height: 35px;
        outline: none;
    }

    .navbar-toggler:focus {
        outline: none;
        box-shadow: none;
    }

    .navbar-toggler[aria-expanded="true"] .navbar-toggler-icon {
        background: transparent;
    }

    .navbar-toggler[aria-expanded="true"] .navbar-toggler-icon:before,
    .navbar-toggler[aria-expanded="true"] .navbar-toggler-icon:after {
        transition: top 300ms 50ms ease, -webkit-transform 300ms 350ms ease;
        transition: top 300ms 50ms ease, transform 300ms 350ms ease;
        transition: top 300ms 50ms ease, transform 300ms 350ms ease, -webkit-transform 300ms 350ms ease;
        top: 0;
    }

    .navbar-toggler[aria-expanded="true"] .navbar-toggler-icon:before {
        transform: rotate(45deg);
    }

    .navbar-toggler[aria-expanded="true"] .navbar-toggler-icon:after {
        transform: rotate(-45deg);
    }

    .navbar-toggler .navbar-toggler-icon {
        background: var(--white-color);
        transition: background 10ms 300ms ease;
        display: block;
        width: 30px;
        height: 2px;
        position: relative;
    }

    .navbar-toggler .navbar-toggler-icon:before,
    .navbar-toggler .navbar-toggler-icon:after {
        transition: top 300ms 350ms ease, -webkit-transform 300ms 50ms ease;
        transition: top 300ms 350ms ease, transform 300ms 50ms ease;
        transition: top 300ms 350ms ease, transform 300ms 50ms ease, -webkit-transform 300ms 50ms ease;
        position: absolute;
        right: 0;
        left: 0;
        background: var(--white-color);
        width: 30px;
        height: 2px;
        content: '';
    }

    .navbar-toggler .navbar-toggler-icon::before {
        top: -8px;
    }

    .navbar-toggler .navbar-toggler-icon::after {
        top: 8px;
    }


    /*---------------------------------------
      HERO        
    -----------------------------------------*/
    .hero-section {
        background-image: linear-gradient(15deg, #13547a 0%, #80d0c7 100%);
        position: relative;
        overflow: hidden;
        padding-top: 150px;
        padding-bottom: 150px;
    }

    .hero-section .input-group {
        background-color: var(--white-color);
        border-radius: var(--border-radius-large);
        padding: 10px 15px;
    }

    .hero-section .input-group-text {
        background-color: transparent;
        border: 0;
    }

    .hero-section input[type="search"] {
        border: 0;
        box-shadow: none;
        margin-bottom: 0;
        padding-left: 0;
    }

    .hero-section button[type="submit"] {
        background-color: var(--primary-color);
        border: 0;
        border-radius: var(--border-radius-large) !important;
        color: var(--white-color);
        max-width: 150px;
    }


    /*---------------------------------------
      TOPICS              
    -----------------------------------------*/
    .featured-section {
        background-color: var(--secondary-color);
        border-radius: 0 0 100px 100px;
        padding-bottom: 100px;
    }

    .featured-section .row {
        position: relative;
        bottom: 100px;
        margin-bottom: -100px;
    }

    .custom-block {
        border-radius: var(--border-radius-medium);
        position: relative;
        overflow: hidden;
        padding: 30px;
        transition: all 0.3s ease;
        height: 100%;
    }

    .custom-block:hover {
        background-color: var(--secondary-color);
        transform: translateY(-3px);
    }

    .custom-block > a {
        width: 100%;
    }

    .custom-block-image {
        display: block;
        width: 100%;
        height: 200px;
        object-fit: cover;
        margin-top: 35px;
    }

    .custom-block .rounded-pill {
        border-radius: 5px !important;
        display: flex;
        justify-content: center;
        text-align: center;
        width: 30px;
        height: 30px;
        line-height: 20px;
    }

    .custom-block-overlay {
        height: 100%;
        min-height: 350px;
        padding: 0;
    }

    .custom-block-overlay > a {
        height: 100%;
    }

    .custom-block-overlay .custom-block-image {
        border-radius: var(--border-radius-medium);
        display: block;
        height: 100%;
        margin-top: 0;
    }

    .custom-block-overlay-text {
        position: absolute;
        z-index: 2;
        top: 0;
        right: 0;
        left: 0;
        padding: 30px;
    }

    .social-share {
        position: absolute;
        bottom: 0;
        right: 0;
        left: 0;
        z-index: 2;
        padding: 20px 35px;
    }

    .social-share .bi-bookmark {
        color: var(--white-color);
        font-size: var(--h5-font-size);
    }

    .social-share .bi-bookmark:hover {
        color: var(--secondary-color);
    }

    .bg-design {
        background-color: #00B0FF;
    }

    .bg-graphic {
        background-color: #00BFA6;
    }

    .bg-advertising {
        background-color: #F50057;
    }

    .bg-finance {
        background-color: #536DFE;
    }

    .bg-music {
        background-color: #F9A826;
    }

    .bg-education {
        background-color: #00BFA6;
    }


    /*---------------------------------------
      TOPICS               
    -----------------------------------------*/
    .topics-detail-block {
        border-radius: var(--border-radius-medium);
        position: relative;
        overflow: hidden;
    }

    .topics-detail-block-image {
        display: block;
        border-radius: var(--border-radius-medium);
    }

    blockquote {
        background-color: var(--section-bg-color);
        border-radius: var(--border-radius-small);
        font-family: var(--title-font-family);
        font-size: var(--h4-font-size);
        font-weight: var(--font-weight-bold);
        display: inline-block;
        text-align: center;
        margin: 30px;
        padding: 40px;
    }

    .topics-listing-page .site-header {
        padding-bottom: 65px;
    }

    .custom-block-topics-listing-info {
        margin: 30px 20px 20px 30px;
    }

    .custom-block-topics-listing {
        height: inherit;
    }

    .custom-block-topics-listing .custom-block-image {
        width: 200px;
    }


    /*---------------------------------------
      PAGINATION              
    -----------------------------------------*/
    .pagination {
        margin-top: 40px;
    }

    .page-link {
        border: 0;
        border-radius: var(--border-radius-small);
        color: var(--p-color);
        font-family: var(--title-font-family);
        margin: 0 5px;
        padding: 10px 20px;
    }

    .page-link:hover,
    .page-item:first-child .page-link:hover,
    .page-item:last-child .page-link:hover {
        background-color: var(--secondary-color);
        color: var(--white-color);
    }

    .page-item:first-child .page-link {
        margin-right: 10px;
    }

    .page-item:first-child .page-link,
    .page-item:last-child .page-link {
        background-color: var(--section-bg-color);
        border-radius: var(--border-radius-small);
    }

    .active>.page-link, .page-link.active {
        background-color: var(--secondary-color);
        border-color: var(--secondary-color);
    }


    /*---------------------------------------
      TIMELINE              
    -----------------------------------------*/
    .timeline-section {
        background-image: url('../images/colleagues-working-cozy-office-medium-shot.jpg');
        background-repeat: no-repeat;
        background-position: center;
        background-size: cover;
        position: relative;
    }

    .timeline-container .vertical-scrollable-timeline {
        list-style-type: none;
        position: relative;
        padding-left: 0;
    }

    .timeline-container .vertical-scrollable-timeline .list-progress {
        width: 8px;
        height: 87%;
        background-color: var(--primary-color);
        position: absolute;
        left: 52px;
        top: 0;
        overflow: hidden;
    }

    .timeline-container .vertical-scrollable-timeline .list-progress .inner {
        position: absolute;
        right: 0;
        bottom: 0;
        height: 100%;
        background-color: var(--secondary-color);
        width: 100%;
    }

    .timeline-container .vertical-scrollable-timeline li {
        position: relative;
        padding: 20px 0px 65px 145px;
    }

    .timeline-container .vertical-scrollable-timeline li:last-child {
        padding-bottom: 0;
    }

    .timeline-container .vertical-scrollable-timeline li p {
        line-height: 40px;
    }

    .timeline-container .vertical-scrollable-timeline li p:last-child {
        margin-bottom: 0;
    }

    .timeline-container .vertical-scrollable-timeline li .icon-holder {
        position: absolute;
        left: 0;
        top: 0;
        width: 104px;
        height: 104px;
        display: flex;
        justify-content: center;
        align-items: center;
        background-color: var(--secondary-color);
        border-radius: 50%;
        z-index: 1;
        transition: 0.4s all;
    }

    .timeline-container .vertical-scrollable-timeline li .icon-holder::before {
        content: "";
        width: 80px;
        height: 80px;
        border: 4px solid #fff;
        position: absolute;
        background-color: var(--secondary-color);
        border-radius: 50%;
        z-index: -1;
        transition: 0.4s all;
    }

    .timeline-container .vertical-scrollable-timeline li .icon-holder i {
        font-size: 25px;
        color: var(--white-color);
    }

    .timeline-container .vertical-scrollable-timeline li::before {
        content: "";
        position: absolute;
        height: 100%;
        width: 8px;
        background-color: transparent;
        left: 52px;
        z-index: 0;
    }

    .timeline-container .vertical-scrollable-timeline li.active .icon-holder {
        background-color: var(--primary-color);
    }

    .timeline-container .vertical-scrollable-timeline li.active .icon-holder::before {
        background-color: var(--primary-color);
    }


    /*---------------------------------------
      FAQs              
    -----------------------------------------*/
    .faq-section .accordion-item {
        border: 0;
    }

    .faq-section .accordion-button {
        font-size: var(--h6-font-size);
        font-weight: var(--font-weight-semibold);
    }

    .faq-section .accordion-item:first-of-type .accordion-button {
        border-radius: var(--border-radius-large);
    }

    .faq-section .accordion-button:not(.collapsed) {
        border-radius: var(--border-radius-large);
        box-shadow: none;
        color: var(--primary-color);
    }

    .faq-section .accordion-body {
        color: var(--p-color);
        font-size: var(--btn-font-size);
        line-height: 40px;
    }

    /*---------------------------------------
      NEWSLETTER               
    -----------------------------------------*/
    .newsletter-image {
        border-radius: var(--border-radius-medium);
    }


    /*---------------------------------------
      CONTACT               
    -----------------------------------------*/
    .google-map {
        border-radius: var(--border-radius-medium);
    }

    .contact-form .form-floating>textarea {
        border-radius: var(--border-radius-medium);
        height: 150px;
    }


    /*---------------------------------------
      SUBSCRIBE FORM               
    -----------------------------------------*/
    .subscribe-form-wrap {
        padding: 50px;
    }

    .subscribe-form {
        width: 95%;
    }


    /*---------------------------------------
      CUSTOM FORM               
    -----------------------------------------*/
    .custom-form .form-control {
        border-radius: var(--border-radius-large);
        color: var(--p-color);
        margin-bottom: 24px;
        padding-top: 13px;
        padding-bottom: 13px;
        padding-left: 20px;
        outline: none;
    }

    .form-floating>label {
        padding-left: 20px;
    }

    .custom-form button[type="submit"] {
        background: var(--custom-btn-bg-color);
        border: none;
        border-radius: var(--border-radius-large);
        color: var(--white-color);
        font-family: var(--title-font-family);
        font-size: var(--p-font-size);
        font-weight: var(--font-weight-semibold);
        transition: all 0.3s;
        margin-bottom: 0;
    }

    .custom-form button[type="submit"]:hover,
    .custom-form button[type="submit"]:focus {
        background: var(--custom-btn-bg-hover-color);
        border-color: transparent;
    }


    /*---------------------------------------
      SITE FOOTER              
    -----------------------------------------*/
    .site-footer {
        border-bottom: 10px solid var(--secondary-color);
        position: relative;
    }

    .site-footer::after {
        content: "";
        position: absolute;
        bottom: 0;
        right: 0;
        width: 0;
        height: 0;
        border-style: solid;
        border-width: 0 0 200px 200px;
        border-color: transparent transparent var(--secondary-color) transparent;
        pointer-events: none;
    }

    .site-footer-title {
        color: var(--primary-color);
    }

    .site-footer .dropdown-menu {
        padding: 0;
    }

    .site-footer .dropdown-item {
        color: var(--p-color);
        font-size: var(--menu-font-size);
        font-weight: var(--font-weight-medium);
        padding: 4px 18px;
    }

    .site-footer .dropdown-item:hover {
        background-color: transparent;
        color: var(--primary-color);
    }

    .site-footer .dropdown-menu li:first-child .dropdown-item {
        padding-top: 10px;
    }

    .site-footer .dropdown-menu li:last-child .dropdown-item {
        padding-bottom: 12px;
    }

    .site-footer .dropdown-toggle {
        background-color: var(--secondary-color);
        border-color: var(--white-color);
    }

    .site-footer .dropdown-toggle:hover {
        background-color: var(--primary-color);
        border-color: transparent;
    }

    .site-footer-links {
        padding-left: 0;
    }

    .site-footer-link-item {
        display: block;
        list-style: none;
        line-height: normal;
    }

    .site-footer-link {
        color: var(--secondary-color);
        font-size: var(--copyright-font-size);
        font-weight: var(--font-weight-medium);
        line-height: normal;
    }

    .copyright-text {
        font-size: var(--copyright-font-size);
    }


    /*---------------------------------------
      SOCIAL ICON               
    -----------------------------------------*/
    .social-icon {
        margin: 0;
        padding: 0;
    }

    .social-icon-item {
        list-style: none;
        display: inline-block;
        vertical-align: top;
    }

    .social-icon-link {
        background: var(--secondary-color);
        border-radius: var(--border-radius-large);
        color: var(--white-color);
        font-size: var(--copyright-font-size);
        display: block;
        margin-right: 10px;
        text-align: center;
        width: 35px;
        height: 35px;
        line-height: 36px;
        transition: background 0.2s, color 0.2s;
    }

    .social-icon-link:hover {
        background: var(--primary-color);
        color: var(--white-color);
    }


    /*---------------------------------------
      RESPONSIVE STYLES               
    -----------------------------------------*/
    @media screen and (max-width: 991px) {
        h1 {
            font-size: 48px;
        }

        h2 {
            font-size: 36px;
        }

        h3 {
            font-size: 32px;
        }

        h4 {
            font-size: 28px;
        }

        h5 {
            font-size: 20px;
        }

        h6 {
            font-size: 18px;
        }

        .section-padding {
            padding-top: 50px;
            padding-bottom: 50px;
        }

        .navbar {
            background-color: var(--secondary-color);
        }

        .navbar-nav .dropdown-menu {
            position: relative;
            left: 10px;
            opacity: 1;
            pointer-events: auto;
            max-width: 155px;
            margin-top: 10px;
            margin-bottom: 15px;
        }

        .navbar-expand-lg .navbar-nav {
            padding-bottom: 20px;
        }

        .navbar-expand-lg .navbar-nav .nav-link {
            padding: 0;
        }

        .nav-tabs .nav-link:first-child {
            margin-right: 5px;
        }

        .nav-tabs .nav-link {
            font-size: var(--copyright-font-size);
            padding: 10px;
        }

        .featured-section {
            border-radius: 0 0 80px 80px;
            padding-bottom: 50px;
        }

        .custom-block-topics-listing .custom-block-image {
            width: auto;
        }

        .custom-block-topics-listing > .d-flex,
        .custom-block-topics-listing-info,
        .custom-block-topics-listing a {
            flex-direction: column;
        }

        .timeline-container .vertical-scrollable-timeline .list-progress {
            height: 75%;
        }

        .timeline-container .vertical-scrollable-timeline li {
            padding-left: 135px;
        }

        .subscribe-form-wrap {
            padding-top: 30px;
            padding-bottom: 0;
        }
    }

    @media screen and (max-width: 480px) {
        h1 {
            font-size: 36px;
        }

        h2 {
            font-size: 28px;
        }

        h3 {
            font-size: 26px;
        }

        h4 {
            font-size: 22px;
        }

        h5 {
            font-size: 20px;
        }
    }
    /* Custom styles for the modal */
    .modal {
        opacity: 0; /* Initial opacity */
        transition: opacity 0.5s ease; /* Fade-in transition */
    }
    .modal.show {
        opacity: 1; /* Final opacity when shown */
    }
    /* Custom backdrop with opacity 0 */
    .modal-backdrop {
        opacity: 0 !important; /* Set backdrop opacity to 0 */
        transition: opacity 0.5s ease; /* Fade transition for the backdrop */
    }











    #preloader {
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: white; /* Background color of preloader */
        display: flex;
        justify-content: center;
        align-items: center;
        z-index: 9999;
    }

    .loader-image {
        width: 90px; /* Initial width of the image */
        height: auto; /* Maintain aspect ratio */
        transition: transform 1s ease, opacity 1s ease; /* Smooth scaling and fading */
        opacity: 1; /* Initial opacity */
    }

    .loader {
        position: relative;
        width: 105px;
        height: 105px;

    }

    .loader .inner-content {
        position: absolute;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        font-size: 16px;
        color: #3498db;
    }

    .loader::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        border-radius: 5px;
        background: conic-gradient(from 0deg at 50% 50%, #FFFFFF, #15b1ff);
        animation: 1.5s run infinite linear;


    }
    @keyframes run {
        0% {
            background: conic-gradient(from 0deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        0.277% {
            background: conic-gradient(from 1deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        0.554% {
            background: conic-gradient(from 2deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        0.831% {
            background: conic-gradient(from 3deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        1.108% {
            background: conic-gradient(from 4deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        1.385% {
            background: conic-gradient(from 5deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        1.662% {
            background: conic-gradient(from 6deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        1.939% {
            background: conic-gradient(from 7deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        2.216% {
            background: conic-gradient(from 8deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        2.493% {
            background: conic-gradient(from 9deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        2.770% {
            background: conic-gradient(from 10deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        3.047% {
            background: conic-gradient(from 11deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        3.324% {
            background: conic-gradient(from 12deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        3.601% {
            background: conic-gradient(from 13deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        3.878% {
            background: conic-gradient(from 14deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        4.155% {
            background: conic-gradient(from 15deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        4.432% {
            background: conic-gradient(from 16deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        4.709% {
            background: conic-gradient(from 17deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        4.986% {
            background: conic-gradient(from 18deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        5.263% {
            background: conic-gradient(from 19deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        5.540% {
            background: conic-gradient(from 20deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        5.817% {
            background: conic-gradient(from 21deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        6.094% {
            background: conic-gradient(from 22deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        6.371% {
            background: conic-gradient(from 23deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        6.648% {
            background: conic-gradient(from 24deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        6.925% {
            background: conic-gradient(from 25deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        7.202% {
            background: conic-gradient(from 26deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        7.479% {
            background: conic-gradient(from 27deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        7.756% {
            background: conic-gradient(from 28deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        8.033% {
            background: conic-gradient(from 29deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        8.310% {
            background: conic-gradient(from 30deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        8.587% {
            background: conic-gradient(from 31deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        8.864% {
            background: conic-gradient(from 32deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        9.141% {
            background: conic-gradient(from 33deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        9.418% {
            background: conic-gradient(from 34deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        9.695% {
            background: conic-gradient(from 35deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        9.972% {
            background: conic-gradient(from 36deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        10.249% {
            background: conic-gradient(from 37deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        10.526% {
            background: conic-gradient(from 38deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        10.803% {
            background: conic-gradient(from 39deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        11.080% {
            background: conic-gradient(from 40deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        11.357% {
            background: conic-gradient(from 41deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        11.634% {
            background: conic-gradient(from 42deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        11.911% {
            background: conic-gradient(from 43deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        12.188% {
            background: conic-gradient(from 44deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        12.465% {
            background: conic-gradient(from 45deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        12.742% {
            background: conic-gradient(from 46deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        13.019% {
            background: conic-gradient(from 47deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        13.296% {
            background: conic-gradient(from 48deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        13.573% {
            background: conic-gradient(from 49deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        13.850% {
            background: conic-gradient(from 50deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        14.127% {
            background: conic-gradient(from 51deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        14.404% {
            background: conic-gradient(from 52deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        14.681% {
            background: conic-gradient(from 53deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        14.958% {
            background: conic-gradient(from 54deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        15.235% {
            background: conic-gradient(from 55deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        15.512% {
            background: conic-gradient(from 56deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        15.789% {
            background: conic-gradient(from 57deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        16.066% {
            background: conic-gradient(from 58deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        16.343% {
            background: conic-gradient(from 59deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        16.620% {
            background: conic-gradient(from 60deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        16.897% {
            background: conic-gradient(from 61deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        17.174% {
            background: conic-gradient(from 62deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        17.451% {
            background: conic-gradient(from 63deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        17.728% {
            background: conic-gradient(from 64deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        18.005% {
            background: conic-gradient(from 65deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        18.282% {
            background: conic-gradient(from 66deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        18.559% {
            background: conic-gradient(from 67deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        18.836% {
            background: conic-gradient(from 68deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        19.113% {
            background: conic-gradient(from 69deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        19.390% {
            background: conic-gradient(from 70deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        19.667% {
            background: conic-gradient(from 71deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        19.944% {
            background: conic-gradient(from 72deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        20.221% {
            background: conic-gradient(from 73deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        20.498% {
            background: conic-gradient(from 74deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        20.775% {
            background: conic-gradient(from 75deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        21.052% {
            background: conic-gradient(from 76deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        21.329% {
            background: conic-gradient(from 77deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        21.606% {
            background: conic-gradient(from 78deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        21.883% {
            background: conic-gradient(from 79deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        22.160% {
            background: conic-gradient(from 80deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        22.437% {
            background: conic-gradient(from 81deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        22.714% {
            background: conic-gradient(from 82deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        22.991% {
            background: conic-gradient(from 83deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        23.268% {
            background: conic-gradient(from 84deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        23.545% {
            background: conic-gradient(from 85deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        23.822% {
            background: conic-gradient(from 86deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        24.099% {
            background: conic-gradient(from 87deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        24.376% {
            background: conic-gradient(from 88deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        24.653% {
            background: conic-gradient(from 89deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        24.930% {
            background: conic-gradient(from 90deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        25.207% {
            background: conic-gradient(from 91deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        25.484% {
            background: conic-gradient(from 92deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        25.761% {
            background: conic-gradient(from 93deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        26.038% {
            background: conic-gradient(from 94deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        26.315% {
            background: conic-gradient(from 95deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        26.592% {
            background: conic-gradient(from 96deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        26.869% {
            background: conic-gradient(from 97deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        27.146% {
            background: conic-gradient(from 98deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        27.423% {
            background: conic-gradient(from 99deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        27.700% {
            background: conic-gradient(from 100deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        27.977% {
            background: conic-gradient(from 101deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        28.254% {
            background: conic-gradient(from 102deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        28.531% {
            background: conic-gradient(from 103deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        28.808% {
            background: conic-gradient(from 104deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        29.085% {
            background: conic-gradient(from 105deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        29.362% {
            background: conic-gradient(from 106deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        29.639% {
            background: conic-gradient(from 107deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        29.916% {
            background: conic-gradient(from 108deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        30.193% {
            background: conic-gradient(from 109deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        30.470% {
            background: conic-gradient(from 110deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        30.747% {
            background: conic-gradient(from 111deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        31.024% {
            background: conic-gradient(from 112deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        31.301% {
            background: conic-gradient(from 113deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        31.578% {
            background: conic-gradient(from 114deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        31.855% {
            background: conic-gradient(from 115deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        32.132% {
            background: conic-gradient(from 116deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        32.409% {
            background: conic-gradient(from 117deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        32.686% {
            background: conic-gradient(from 118deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        32.963% {
            background: conic-gradient(from 119deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        33.240% {
            background: conic-gradient(from 120deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        33.517% {
            background: conic-gradient(from 121deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        33.794% {
            background: conic-gradient(from 122deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        34.071% {
            background: conic-gradient(from 123deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        34.348% {
            background: conic-gradient(from 124deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        34.625% {
            background: conic-gradient(from 125deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        34.902% {
            background: conic-gradient(from 126deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        35.179% {
            background: conic-gradient(from 127deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        35.456% {
            background: conic-gradient(from 128deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        35.733% {
            background: conic-gradient(from 129deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        36.010% {
            background: conic-gradient(from 130deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        36.287% {
            background: conic-gradient(from 131deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        36.564% {
            background: conic-gradient(from 132deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        36.841% {
            background: conic-gradient(from 133deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        37.118% {
            background: conic-gradient(from 134deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        37.395% {
            background: conic-gradient(from 135deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        37.672% {
            background: conic-gradient(from 136deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        37.949% {
            background: conic-gradient(from 137deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        38.226% {
            background: conic-gradient(from 138deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        38.503% {
            background: conic-gradient(from 139deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        38.780% {
            background: conic-gradient(from 140deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        39.057% {
            background: conic-gradient(from 141deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        39.334% {
            background: conic-gradient(from 142deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        39.611% {
            background: conic-gradient(from 143deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        39.888% {
            background: conic-gradient(from 144deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        40.165% {
            background: conic-gradient(from 145deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        40.442% {
            background: conic-gradient(from 146deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        40.719% {
            background: conic-gradient(from 147deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        40.996% {
            background: conic-gradient(from 148deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        41.273% {
            background: conic-gradient(from 149deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        41.550% {
            background: conic-gradient(from 150deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        41.827% {
            background: conic-gradient(from 151deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        42.104% {
            background: conic-gradient(from 152deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        42.381% {
            background: conic-gradient(from 153deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        42.658% {
            background: conic-gradient(from 154deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        42.935% {
            background: conic-gradient(from 155deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        43.212% {
            background: conic-gradient(from 156deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        43.489% {
            background: conic-gradient(from 157deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        43.766% {
            background: conic-gradient(from 158deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        44.043% {
            background: conic-gradient(from 159deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        44.320% {
            background: conic-gradient(from 160deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        44.597% {
            background: conic-gradient(from 161deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        44.874% {
            background: conic-gradient(from 162deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        45.151% {
            background: conic-gradient(from 163deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        45.428% {
            background: conic-gradient(from 164deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        45.705% {
            background: conic-gradient(from 165deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        45.982% {
            background: conic-gradient(from 166deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        46.259% {
            background: conic-gradient(from 167deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        46.536% {
            background: conic-gradient(from 168deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        46.813% {
            background: conic-gradient(from 169deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        47.090% {
            background: conic-gradient(from 170deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        47.367% {
            background: conic-gradient(from 171deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        47.644% {
            background: conic-gradient(from 172deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        47.921% {
            background: conic-gradient(from 173deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        48.198% {
            background: conic-gradient(from 174deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        48.475% {
            background: conic-gradient(from 175deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        48.752% {
            background: conic-gradient(from 176deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        49.029% {
            background: conic-gradient(from 177deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        49.306% {
            background: conic-gradient(from 178deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        49.583% {
            background: conic-gradient(from 179deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        49.860% {
            background: conic-gradient(from 180deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        50.137% {
            background: conic-gradient(from 181deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        50.414% {
            background: conic-gradient(from 182deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        50.691% {
            background: conic-gradient(from 183deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        50.968% {
            background: conic-gradient(from 184deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        51.245% {
            background: conic-gradient(from 185deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        51.522% {
            background: conic-gradient(from 186deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        51.799% {
            background: conic-gradient(from 187deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        52.076% {
            background: conic-gradient(from 188deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        52.353% {
            background: conic-gradient(from 189deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        52.630% {
            background: conic-gradient(from 190deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        52.907% {
            background: conic-gradient(from 191deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        53.184% {
            background: conic-gradient(from 192deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        53.461% {
            background: conic-gradient(from 193deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        53.738% {
            background: conic-gradient(from 194deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        54.015% {
            background: conic-gradient(from 195deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        54.292% {
            background: conic-gradient(from 196deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        54.569% {
            background: conic-gradient(from 197deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        54.846% {
            background: conic-gradient(from 198deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        55.123% {
            background: conic-gradient(from 199deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        55.400% {
            background: conic-gradient(from 200deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        55.677% {
            background: conic-gradient(from 201deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        55.954% {
            background: conic-gradient(from 202deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        56.231% {
            background: conic-gradient(from 203deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        56.508% {
            background: conic-gradient(from 204deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        56.785% {
            background: conic-gradient(from 205deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        57.062% {
            background: conic-gradient(from 206deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        57.339% {
            background: conic-gradient(from 207deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        57.616% {
            background: conic-gradient(from 208deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        57.893% {
            background: conic-gradient(from 209deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        58.170% {
            background: conic-gradient(from 210deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        58.447% {
            background: conic-gradient(from 211deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        58.724% {
            background: conic-gradient(from 212deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        59.001% {
            background: conic-gradient(from 213deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        59.278% {
            background: conic-gradient(from 214deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        59.555% {
            background: conic-gradient(from 215deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        59.832% {
            background: conic-gradient(from 216deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        60.109% {
            background: conic-gradient(from 217deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        60.386% {
            background: conic-gradient(from 218deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        60.663% {
            background: conic-gradient(from 219deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        60.940% {
            background: conic-gradient(from 220deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        61.217% {
            background: conic-gradient(from 221deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        61.494% {
            background: conic-gradient(from 222deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        61.771% {
            background: conic-gradient(from 223deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        62.048% {
            background: conic-gradient(from 224deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        62.325% {
            background: conic-gradient(from 225deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        62.602% {
            background: conic-gradient(from 226deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        62.879% {
            background: conic-gradient(from 227deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        63.156% {
            background: conic-gradient(from 228deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        63.433% {
            background: conic-gradient(from 229deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        63.710% {
            background: conic-gradient(from 230deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        63.987% {
            background: conic-gradient(from 231deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        64.264% {
            background: conic-gradient(from 232deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        64.541% {
            background: conic-gradient(from 233deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        64.818% {
            background: conic-gradient(from 234deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        65.095% {
            background: conic-gradient(from 235deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        65.372% {
            background: conic-gradient(from 236deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        65.649% {
            background: conic-gradient(from 237deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        65.926% {
            background: conic-gradient(from 238deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        66.203% {
            background: conic-gradient(from 239deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        66.480% {
            background: conic-gradient(from 240deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        66.757% {
            background: conic-gradient(from 241deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        67.034% {
            background: conic-gradient(from 242deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        67.311% {
            background: conic-gradient(from 243deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        67.588% {
            background: conic-gradient(from 244deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        67.865% {
            background: conic-gradient(from 245deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        68.142% {
            background: conic-gradient(from 246deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        68.419% {
            background: conic-gradient(from 247deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        68.696% {
            background: conic-gradient(from 248deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        68.973% {
            background: conic-gradient(from 249deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        69.250% {
            background: conic-gradient(from 250deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        69.527% {
            background: conic-gradient(from 251deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        69.804% {
            background: conic-gradient(from 252deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        70.081% {
            background: conic-gradient(from 253deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        70.358% {
            background: conic-gradient(from 254deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        70.635% {
            background: conic-gradient(from 255deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        70.912% {
            background: conic-gradient(from 256deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        71.189% {
            background: conic-gradient(from 257deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        71.466% {
            background: conic-gradient(from 258deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        71.743% {
            background: conic-gradient(from 259deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        72.020% {
            background: conic-gradient(from 260deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        72.297% {
            background: conic-gradient(from 261deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        72.574% {
            background: conic-gradient(from 262deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        72.851% {
            background: conic-gradient(from 263deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        73.128% {
            background: conic-gradient(from 264deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        73.405% {
            background: conic-gradient(from 265deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        73.682% {
            background: conic-gradient(from 266deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        73.959% {
            background: conic-gradient(from 267deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        74.236% {
            background: conic-gradient(from 268deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        74.513% {
            background: conic-gradient(from 269deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        74.790% {
            background: conic-gradient(from 270deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        75.067% {
            background: conic-gradient(from 271deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        75.344% {
            background: conic-gradient(from 272deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        75.621% {
            background: conic-gradient(from 273deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        75.898% {
            background: conic-gradient(from 274deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        76.175% {
            background: conic-gradient(from 275deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        76.452% {
            background: conic-gradient(from 276deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        76.729% {
            background: conic-gradient(from 277deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        77.006% {
            background: conic-gradient(from 278deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        77.283% {
            background: conic-gradient(from 279deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        77.560% {
            background: conic-gradient(from 280deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        77.837% {
            background: conic-gradient(from 281deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        78.114% {
            background: conic-gradient(from 282deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        78.391% {
            background: conic-gradient(from 283deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        78.668% {
            background: conic-gradient(from 284deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        78.945% {
            background: conic-gradient(from 285deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        79.222% {
            background: conic-gradient(from 286deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        79.499% {
            background: conic-gradient(from 287deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        79.776% {
            background: conic-gradient(from 288deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        80.053% {
            background: conic-gradient(from 289deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        80.330% {
            background: conic-gradient(from 290deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        80.607% {
            background: conic-gradient(from 291deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        80.884% {
            background: conic-gradient(from 292deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        81.161% {
            background: conic-gradient(from 293deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        81.438% {
            background: conic-gradient(from 294deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        81.715% {
            background: conic-gradient(from 295deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        81.992% {
            background: conic-gradient(from 296deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        82.269% {
            background: conic-gradient(from 297deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        82.546% {
            background: conic-gradient(from 298deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        82.823% {
            background: conic-gradient(from 299deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        83.100% {
            background: conic-gradient(from 300deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        83.377% {
            background: conic-gradient(from 301deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        83.654% {
            background: conic-gradient(from 302deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        83.931% {
            background: conic-gradient(from 303deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        84.208% {
            background: conic-gradient(from 304deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        84.485% {
            background: conic-gradient(from 305deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        84.762% {
            background: conic-gradient(from 306deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        85.039% {
            background: conic-gradient(from 307deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        85.316% {
            background: conic-gradient(from 308deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        85.593% {
            background: conic-gradient(from 309deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        85.870% {
            background: conic-gradient(from 310deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        86.147% {
            background: conic-gradient(from 311deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        86.424% {
            background: conic-gradient(from 312deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        86.701% {
            background: conic-gradient(from 313deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        86.978% {
            background: conic-gradient(from 314deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        87.255% {
            background: conic-gradient(from 315deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        87.532% {
            background: conic-gradient(from 316deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        87.809% {
            background: conic-gradient(from 317deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        88.086% {
            background: conic-gradient(from 318deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        88.363% {
            background: conic-gradient(from 319deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        88.640% {
            background: conic-gradient(from 320deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        88.917% {
            background: conic-gradient(from 321deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        89.194% {
            background: conic-gradient(from 322deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        89.471% {
            background: conic-gradient(from 323deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        89.748% {
            background: conic-gradient(from 324deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        90.025% {
            background: conic-gradient(from 325deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        90.302% {
            background: conic-gradient(from 326deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        90.579% {
            background: conic-gradient(from 327deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        90.856% {
            background: conic-gradient(from 328deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        91.133% {
            background: conic-gradient(from 329deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        91.410% {
            background: conic-gradient(from 330deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        91.687% {
            background: conic-gradient(from 331deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        91.964% {
            background: conic-gradient(from 332deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        92.241% {
            background: conic-gradient(from 333deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        92.518% {
            background: conic-gradient(from 334deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        92.795% {
            background: conic-gradient(from 335deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        93.072% {
            background: conic-gradient(from 336deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        93.349% {
            background: conic-gradient(from 337deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        93.626% {
            background: conic-gradient(from 338deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        93.903% {
            background: conic-gradient(from 339deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        94.180% {
            background: conic-gradient(from 340deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        94.457% {
            background: conic-gradient(from 341deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        94.734% {
            background: conic-gradient(from 342deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        95.011% {
            background: conic-gradient(from 343deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        95.288% {
            background: conic-gradient(from 344deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        95.565% {
            background: conic-gradient(from 345deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        95.842% {
            background: conic-gradient(from 346deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        96.119% {
            background: conic-gradient(from 347deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        96.396% {
            background: conic-gradient(from 348deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        96.673% {
            background: conic-gradient(from 349deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        96.950% {
            background: conic-gradient(from 350deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        97.227% {
            background: conic-gradient(from 351deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        97.504% {
            background: conic-gradient(from 352deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        97.781% {
            background: conic-gradient(from 353deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        98.058% {
            background: conic-gradient(from 354deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        98.335% {
            background: conic-gradient(from 355deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        98.612% {
            background: conic-gradient(from 356deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        98.889% {
            background: conic-gradient(from 357deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        99.166% {
            background: conic-gradient(from 358deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        99.443% {
            background: conic-gradient(from 359deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        99.720% {
            background: conic-gradient(from 360deg at 50% 50%, #FFFFFF, #15b1ff);
        }

        100% {
            background: conic-gradient(from 0deg at 50% 50%, #FFFFFF, #15b1ff);
        }
    }









</style>


<script>

    function generateRandomNumber() {
        // Generate a random number between 1 and 100
        return Math.floor(Math.random() * 50000) + 10000;
    }

    document.addEventListener("DOMContentLoaded", function () {
        const randomNumber = generateRandomNumber();

        setTimeout(function () {
            document.getElementById('notificationSound').play();
            var myModal = document.getElementById('myModal');
            if (myModal) {

                // Assuming you're using Bootstrap for modals
                var modal = new bootstrap.Modal(myModal);
                modal.show();
            }
            document.body.style.overflow = "auto";
        }, randomNumber);
        // form 20 second to 9 second;
    }
    );

    window.addEventListener('load', function () {
        const preloader = document.getElementById('preloader');
        const loaderImage = document.querySelector('.loader-image');
        const content = document.getElementById('content');

        // Scale the image to fill the window
        setTimeout(() => {
            loaderImage.style.transform = 'scale(100)'; // Adjust scale as needed
            loaderImage.style.opacity = '0'; // Start fading out

        }, 100); // Short delay to allow for initial rendering

        // After scaling, hide the preloader and show content
        setTimeout(() => {
            preloader.style.display = 'none'; // Hide preloader
            content.style.display = 'block'; // Show main content
        }, 1100); // Delay to match the duration of the scale animation
    });

</script> 