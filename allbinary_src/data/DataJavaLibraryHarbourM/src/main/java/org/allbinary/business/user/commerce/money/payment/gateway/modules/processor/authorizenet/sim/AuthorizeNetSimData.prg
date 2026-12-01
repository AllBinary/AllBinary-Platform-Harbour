// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim
#include "hbclass.ch"

CREATE CLASS AuthorizeNetSimData INHERIT JObject
   METHOD initFields_AuthorizeNetSimData()
   METHOD jinit_AuthorizeNetSimData_0()
ENDCLASS

CREATE CLASS AuthorizeNetSimData_jstatics
   VAR f_X_FP_HASH INIT e"x_fp_hash"
   VAR f_X_FP_SEQUENCE INIT e"x_fp_sequence"
   VAR f_X_FP_TIMESTAMP INIT e"x_fp_timestamp"
   VAR f_X_SHOW_FORM INIT e"x_show_form"
   VAR f_X_HEADER_HTML_PAYMENT_FORM INIT e"x_header_html_payment_form"
   VAR f_X_FOOTER_HTML_PAYMENT_FORM INIT e"x_footer_html_payment_form"
   VAR f_X_HEADER_HTML_RECEIPT INIT e"x_header_html_receipt"
   VAR f_X_FOOTER_HTML_RECEIPT INIT e"x_footer_html_receipt"
   VAR f_X_RECEIPT_LINK_TEXT INIT e"x_receipt_link_text"
   VAR f_X_RECEIPT_LINK_URL INIT e"x_receipt_link_url"
   VAR f_X_LOGO_URL INIT e"x_logo_url"
   VAR f_X_BACKGROUND_URL INIT e"x_background_url"
   VAR f_X_COLOR_BACKGROUND INIT e"x_color_background"
   VAR f_X_COLOR_LINK INIT e"x_color_link"
   VAR f_X_COLOR_TEXT INIT e"x_color_text"
   VAR f_X_RELAY_URL INIT e"x_relay_url"
   METHOD jclinit()
ENDCLASS

FUNCTION AuthorizeNetSimData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthorizeNetSimData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthorizeNetSimData_jstatics
   RETURN Self

METHOD initFields_AuthorizeNetSimData() CLASS AuthorizeNetSimData
   AuthorizeNetSimData_jcls()
   RETURN Self

    
METHOD jinit_AuthorizeNetSimData_0() CLASS AuthorizeNetSimData
   ::JObject:jinit_JObject_0()
   ::initFields_AuthorizeNetSimData()
   RETURN Self



