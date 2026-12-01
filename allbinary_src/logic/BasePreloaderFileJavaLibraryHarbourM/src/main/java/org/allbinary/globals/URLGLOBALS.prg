// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS URLGLOBALS INHERIT JObject
   METHOD initFields_URLGLOBALS()
   METHOD jinit_URLGLOBALS_0()
ENDCLASS

CREATE CLASS URLGLOBALS_jstatics
   VAR f_urlGlobalsInterface
   METHOD jclinit()
   METHOD init_1(l_urlGlobalsInterface)
   METHOD isTestingMode_0()
   METHOD getWebappPath_0()
   METHOD getTestHtmlPath_0()
   METHOD getMainPath_0()
ENDCLASS

FUNCTION URLGLOBALS_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := URLGLOBALS_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS URLGLOBALS_jstatics
    ::f_urlGlobalsInterface := AppUrlGlobals_jcls():f_NULL_APP_URL_GLOBALS
   RETURN Self

METHOD initFields_URLGLOBALS() CLASS URLGLOBALS
   URLGLOBALS_jcls()
   RETURN Self

METHOD jinit_URLGLOBALS_0() CLASS URLGLOBALS
   ::JObject:jinit_JObject_0()
   ::initFields_URLGLOBALS()
   RETURN Self

    
METHOD init_1(l_urlGlobalsInterface) CLASS URLGLOBALS_jstatics
        URLGLOBALS_jcls():f_urlGlobalsInterface := l_urlGlobalsInterface
    RETURN NIL

    
METHOD isTestingMode_0() CLASS URLGLOBALS_jstatics
        RETURN URLGLOBALS_jcls():f_urlGlobalsInterface:isTestingMode_0()

    
METHOD getWebappPath_0() CLASS URLGLOBALS_jstatics
        RETURN URLGLOBALS_jcls():f_urlGlobalsInterface:getWebappPath_0()

    
METHOD getTestHtmlPath_0() CLASS URLGLOBALS_jstatics
        RETURN URLGLOBALS_jcls():f_urlGlobalsInterface:getTestHtmlPath_0()

    
METHOD getMainPath_0() CLASS URLGLOBALS_jstatics
        RETURN URLGLOBALS_jcls():f_urlGlobalsInterface:getMainPath_0()



