// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS Globals INHERIT JObject
   VAR f_logUtil
   METHOD initFields_Globals()
   METHOD jinit_Globals_0()
   METHOD init_2(l_classLoader, l_pathString)
ENDCLASS

CREATE CLASS Globals_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION Globals_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Globals_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Globals_jstatics
    ::f_instance := Globals():jinit_Globals_0()
   RETURN Self

METHOD initFields_Globals() CLASS Globals
   Globals_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS Globals_jstatics
        RETURN Globals_jcls():f_instance

    
METHOD jinit_Globals_0() CLASS Globals
   ::JObject:jinit_JObject_0()
   ::initFields_Globals()
   RETURN Self

    
METHOD init_2(l_classLoader, l_pathString) CLASS Globals
   LOCAL l_commonStrings, l_appUrlGlobals, l_stringBuffer, l_stringValidationUtil
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_appUrlGlobals := AppUrlGlobals():jinit_AppUrlGlobals_0()
        l_appUrlGlobals:setWebappPath_1( l_pathString )
        URLGLOBALS_jcls():init_1( l_appUrlGlobals )
        WebappClassLoaderInfo_jcls():setLoader_1( l_classLoader )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Setting Up AllBinary System Configuration Args: " )
        l_stringBuffer:append_1( l_pathString )
        l_stringBuffer:append_1( e" ClassLoader: " )
        l_stringBuffer:append_1( JR_GetClass( l_classLoader ):getName_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_commonStrings:f_INIT )
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF l_stringValidationUtil:isEmpty_1( l_pathString )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( e"No Path Provided. Using Process Path: " )
            l_stringBuffer:append_1( l_pathString )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_EQUALS )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
            l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_commonStrings:f_INIT )
        ENDIF
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( e"Webapp Path Set To: " )
        l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_commonStrings:f_INIT )
    RETURN NIL



