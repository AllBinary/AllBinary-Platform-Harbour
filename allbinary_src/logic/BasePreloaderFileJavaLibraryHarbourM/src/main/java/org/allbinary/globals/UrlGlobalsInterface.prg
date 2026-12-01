// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS UrlGlobalsInterface INHERIT JObject
   METHOD initFields_UrlGlobalsInterface()
   METHOD jinit_UrlGlobalsInterface_0()
   METHOD getMainPath_0()
   METHOD getTestHtmlPath_0()
   METHOD getWebappPath_0()
   METHOD isTestingMode_0()
ENDCLASS

CREATE CLASS UrlGlobalsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UrlGlobalsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UrlGlobalsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UrlGlobalsInterface_jstatics
   RETURN Self

METHOD initFields_UrlGlobalsInterface() CLASS UrlGlobalsInterface
   UrlGlobalsInterface_jcls()
   RETURN Self

METHOD jinit_UrlGlobalsInterface_0() CLASS UrlGlobalsInterface
   ::JObject:jinit_JObject_0()
   ::initFields_UrlGlobalsInterface()
   RETURN Self

    
METHOD getMainPath_0() CLASS UrlGlobalsInterface
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD getTestHtmlPath_0() CLASS UrlGlobalsInterface
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD getWebappPath_0() CLASS UrlGlobalsInterface
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD isTestingMode_0() CLASS UrlGlobalsInterface
        RETURN .F.



