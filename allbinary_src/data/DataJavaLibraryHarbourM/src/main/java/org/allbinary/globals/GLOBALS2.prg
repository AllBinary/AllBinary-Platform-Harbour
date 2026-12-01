// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS GLOBALS2 INHERIT JObject
   METHOD initFields_GLOBALS2()
   METHOD jinit_GLOBALS2_0()
ENDCLASS

CREATE CLASS GLOBALS2_jstatics
   VAR f_GETCURRENTLOCATION INIT e"Get Current Location"
   VAR f_GETCURRENTHOMELOCATION INIT e"Get Current Home Location"
   VAR f_GENERATEALLSTORES INIT e"Generate All Stores"
   VAR f_LICENSEAGREEMENT INIT e"License Agreement"
   VAR f_CREATEDATABASES INIT e"Create Databases"
   VAR f_VIEWNAME INIT e"VIEW_NAME"
   VAR f_SETSHIPPINGTYPE INIT e"Set Shipping Type"
   VAR f_VIEWSUMMARY INIT e"View Summary"
   VAR f_SET INIT e"Set"
   VAR f_SELECT INIT e"Select"
   VAR f_SELECTNEW INIT e"Select New"
   VAR f_SELECTEXISTING INIT e"Select Existing"
   VAR f_PROCESS INIT e"Process"
   VAR f_LOGINSUCCESS INIT e"Login Successful"
   VAR f_LOGINFAILED INIT e"Login Failed"
   VAR f_NONE INIT e"None"
   VAR f_TOP INIT e"Top"
   VAR f_LEFT INIT e"Left"
   VAR f_RIGHT INIT e"Right"
   VAR f_BACK INIT e"Back"
   VAR f_BOTTOM INIT e"Bottom"
   VAR f_FRONT INIT e"Front"
   VAR f_AUTHORIZE INIT e"Authorize"
   VAR f_AUTHORIZEANDEVALBODY INIT e"Authorize AND EVAL BODY"
   VAR f_AUTHORIZEANDEVALBODYONERROR INIT e"Authorize AND EVAL BODY On Error"
   VAR f_AUTHORIZEORDEREVALBODYONERROR INIT e"Authorize Order Eval On Error"
   VAR f_AUTHORIZEFORMEVALBODYONERROR INIT e"Authorize Form Eval On Error"
   VAR f_AUTHORIZEORDERANDSKIPBODY INIT e"Authorize Order Skip"
   VAR f_AUTHORIZEORDERANDEVALBODY INIT e"Authorize Order Eval"
   VAR f_EDITPRICING INIT e"Edit Pricing"
   VAR f_UPDATEPRICING INIT e"Update Pricing"
   VAR f_SETPAYMENTMETHOD INIT e"Set Payment Method"
   VAR f_BACKUP INIT e"Backup"
   VAR f_RESTORE INIT e"Restore"
   VAR f_SUMMARY INIT e"Summary"
   VAR f_DESCRIPTION INIT e"Description"
   VAR f_IMG INIT e"img"
   VAR f_HREF INIT e"href"
   VAR f_KEYWORD INIT e"keyword"
   VAR f_TYPE INIT e"TYPE"
   VAR f_DATA INIT e"DATA"
   VAR f_NUM INIT e"NUM"
   VAR f_PRICE INIT e"PRICE"
   VAR f_REGISTER INIT e"Register"
   VAR f_CHECKOUT INIT e"Checkout"
   VAR f_ADMINCOMMAND INIT e"AdminCommand"
   VAR f_PROCESSBODYIFNOTAUTHENTICATED INIT e"Not Authenticated"
   VAR f_PROCESSBODYIFAUTHENTICATED INIT e"Authenticated"
   VAR f_PROCESSTRANSACTION INIT e"Process Transaction"
   VAR f_NEWPASSWORD INIT e"New Password"
   VAR f_CHANGEPASSWORD INIT e"Change Password"
   VAR f_JDBCDRIVER INIT e"Jdbc Driver"
   VAR f_WEBAPPPATH INIT e"Webapp Path"
   VAR f_AMOUNTVALUE INIT e"Amount Value"
   VAR f_GETORDERIDFROMSESSION INIT e"Get Order Id From Session"
   VAR f_SETUPPAYMENTMETHODS INIT e"Setup Payment Methods"
   VAR f_CANCELSTOREFRONT INIT e"Cancel Store Front"
   VAR f_ADJUST INIT e"Adjust"
   VAR f_ISASUBSET INIT e"Is a Subset"
   VAR f_NOTASUBSET INIT e"Not a Subset"
   VAR f_GENERATE INIT e"Generate"
   VAR f_VIEW INIT e"View"
   VAR f_EDIT INIT e"Edit"
   VAR f_NEW INIT e"New"
   VAR f_SEARCH INIT e"Search"
   METHOD jclinit()
ENDCLASS

FUNCTION GLOBALS2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GLOBALS2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GLOBALS2_jstatics
   RETURN Self

METHOD initFields_GLOBALS2() CLASS GLOBALS2
   GLOBALS2_jcls()
   RETURN Self

METHOD jinit_GLOBALS2_0() CLASS GLOBALS2
   ::JObject:jinit_JObject_0()
   ::initFields_GLOBALS2()
   RETURN Self



