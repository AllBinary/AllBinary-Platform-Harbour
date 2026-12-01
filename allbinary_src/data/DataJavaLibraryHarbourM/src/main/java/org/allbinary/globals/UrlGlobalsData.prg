// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS UrlGlobalsData INHERIT JObject
   METHOD initFields_UrlGlobalsData()
   METHOD jinit_UrlGlobalsData_0()
ENDCLASS

CREATE CLASS UrlGlobalsData_jstatics
   VAR f_NAME INIT e"URLGLOBALS_NAME"
   VAR f_WEBAPPPATH INIT e"URLGLOBALS_WEBAPPPATH"
   VAR f_TESTINGMODE INIT e"URLGLOBALS_TESTINGMODE"
   VAR f_TESTINGHTMLPATH INIT e"URLGLOBALS_TESTINGHTMLPATH"
   VAR f_MAINPATH INIT e"URLGLOBALS_MAINPATH"
   METHOD jclinit()
ENDCLASS

FUNCTION UrlGlobalsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UrlGlobalsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UrlGlobalsData_jstatics
   RETURN Self

METHOD initFields_UrlGlobalsData() CLASS UrlGlobalsData
   UrlGlobalsData_jcls()
   RETURN Self

    
METHOD jinit_UrlGlobalsData_0() CLASS UrlGlobalsData
   ::JObject:jinit_JObject_0()
   ::initFields_UrlGlobalsData()
   RETURN Self



