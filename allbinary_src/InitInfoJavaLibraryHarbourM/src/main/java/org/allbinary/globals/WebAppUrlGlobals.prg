// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS WebAppUrlGlobals INHERIT UrlGlobalsInterface
   VAR f_path
   VAR f_isWebappPathSet INIT .F.
   METHOD initFields_WebAppUrlGlobals()
   METHOD jinit_WebAppUrlGlobals_0()
   METHOD isTestingMode_0()
   METHOD getWebappPath_0()
   METHOD setWebappPath_1(l_path)
   METHOD getTestHtmlPath_0()
   METHOD getMainPath_0()
ENDCLASS

CREATE CLASS WebAppUrlGlobals_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WebAppUrlGlobals_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WebAppUrlGlobals_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WebAppUrlGlobals_jstatics
   RETURN Self

METHOD initFields_WebAppUrlGlobals() CLASS WebAppUrlGlobals
   WebAppUrlGlobals_jcls()
    ::f_isWebappPathSet := .F.
   RETURN Self

METHOD jinit_WebAppUrlGlobals_0() CLASS WebAppUrlGlobals
   ::UrlGlobalsInterface:jinit_UrlGlobalsInterface_0()
   ::initFields_WebAppUrlGlobals()
   RETURN Self

    
METHOD isTestingMode_0() CLASS WebAppUrlGlobals
        RETURN InitInfo_jcls():getInstance_0():isTesting_0()

    
METHOD getWebappPath_0() CLASS WebAppUrlGlobals
        RETURN Self:f_path

    
METHOD setWebappPath_1(l_path) CLASS WebAppUrlGlobals
        l_path := l_path
        Self:f_isWebappPathSet := .T.
    RETURN NIL

    
METHOD getTestHtmlPath_0() CLASS WebAppUrlGlobals
        RETURN InitInfo_jcls():getInstance_0():getTestHtmlPath_0()

    
METHOD getMainPath_0() CLASS WebAppUrlGlobals
   LOCAL l_mainPath
        l_mainPath := InitInfo_jcls():getInstance_0():getMainPath_0()
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_mainPath ) )
            RETURN l_mainPath
        ELSEIF Self:f_isWebappPathSet
            RETURN ::getWebappPath_0()
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Webapp Path is not set" ) ) )
        ENDIF
    RETURN NIL



