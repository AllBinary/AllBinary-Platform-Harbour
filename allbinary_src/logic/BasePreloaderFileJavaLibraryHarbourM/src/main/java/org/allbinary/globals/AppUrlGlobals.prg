// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS AppUrlGlobals INHERIT UrlGlobalsInterface
   VAR f_path
   METHOD initFields_AppUrlGlobals()
   METHOD jinit_AppUrlGlobals_0()
   METHOD isTestingMode_0()
   METHOD getWebappPath_0()
   METHOD setWebappPath_1(l_path)
   METHOD getTestHtmlPath_0()
   METHOD getMainPath_0()
ENDCLASS

CREATE CLASS AppUrlGlobals_jstatics
   VAR f_NULL_APP_URL_GLOBALS
   METHOD jclinit()
ENDCLASS

FUNCTION AppUrlGlobals_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AppUrlGlobals_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AppUrlGlobals_jstatics
    ::f_NULL_APP_URL_GLOBALS := AppUrlGlobals():jinit_AppUrlGlobals_0()
   RETURN Self

METHOD initFields_AppUrlGlobals() CLASS AppUrlGlobals
   AppUrlGlobals_jcls()
    ::f_path := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

METHOD jinit_AppUrlGlobals_0() CLASS AppUrlGlobals
   ::UrlGlobalsInterface:jinit_UrlGlobalsInterface_0()
   ::initFields_AppUrlGlobals()
   RETURN Self

    
METHOD isTestingMode_0() CLASS AppUrlGlobals
        RETURN .F.

    
METHOD getWebappPath_0() CLASS AppUrlGlobals
        RETURN Self:f_path

    
METHOD setWebappPath_1(l_path) CLASS AppUrlGlobals
        Self:f_path := l_path
        IF ( ! (( Self:f_path:endsWith_1( e"\\" ) .OR. Self:f_path:endsWith_1( e"/" ) )) )
            Self:f_path := ( Self:f_path + e"\\" )
        ENDIF
    RETURN NIL

    
METHOD getTestHtmlPath_0() CLASS AppUrlGlobals
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD getMainPath_0() CLASS AppUrlGlobals
        RETURN Self:f_path



