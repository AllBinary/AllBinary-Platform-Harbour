// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS FREEBLISKET_PATH_GLOBALS INHERIT JObject
   VAR f_INSTALLPATH
   VAR f_XSLPATH
   VAR f_TEMPLATEPATH
   VAR f_STYLEPATH
   VAR f_THEMEPATH
   VAR f_DBINITPATH
   VAR f_LINEDATAPATH
   VAR f_CONFIGURATIONPATH
   VAR f_USERCONFIGURATIONPATH
   VAR f_CONTEXTCONFIGURATIONPATH
   VAR f_LICENSEERRORPAGE
   VAR f_ERRORPAGE
   METHOD initFields_FREEBLISKET_PATH_GLOBALS()
   METHOD jinit_FREEBLISKET_PATH_GLOBALS_0()
ENDCLASS

CREATE CLASS FREEBLISKET_PATH_GLOBALS_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FREEBLISKET_PATH_GLOBALS_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FREEBLISKET_PATH_GLOBALS_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FREEBLISKET_PATH_GLOBALS_jstatics
    ::f_instance := FREEBLISKET_PATH_GLOBALS():jinit_FREEBLISKET_PATH_GLOBALS_0()
   RETURN Self

METHOD initFields_FREEBLISKET_PATH_GLOBALS() CLASS FREEBLISKET_PATH_GLOBALS
   FREEBLISKET_PATH_GLOBALS_jcls()
    ::f_TEMPLATEPATH := ( e"template" + AbPathData_jcls():getInstance_0():f_SEPARATOR )
    ::f_STYLEPATH := ( ( Self:f_TEMPLATEPATH + e"style" ) + AbPathData_jcls():getInstance_0():f_SEPARATOR )
    ::f_THEMEPATH := ( ( Self:f_STYLEPATH + e"theme" ) + AbPathData_jcls():getInstance_0():f_SEPARATOR )
    ::f_DBINITPATH := ( ( PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH + e"db" ) + AbPathData_jcls():getInstance_0():f_SEPARATOR )
    ::f_LINEDATAPATH := ( ( PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH + e"lineData" ) + AbPathData_jcls():getInstance_0():f_SEPARATOR )
    ::f_LICENSEERRORPAGE := e"LicensingError.jsp"
    ::f_ERRORPAGE := e"Error.jsp"
   RETURN Self

    
METHOD getInstance_0() CLASS FREEBLISKET_PATH_GLOBALS_jstatics
        RETURN FREEBLISKET_PATH_GLOBALS_jcls():f_instance

    
METHOD jinit_FREEBLISKET_PATH_GLOBALS_0() CLASS FREEBLISKET_PATH_GLOBALS
   LOCAL l_stringBuffer
   ::JObject:jinit_JObject_0()
   ::initFields_FREEBLISKET_PATH_GLOBALS()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"install" )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        Self:f_INSTALLPATH := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH )
        l_stringBuffer:append_1( e"views" )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        Self:f_XSLPATH := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( Self:f_XSLPATH )
        l_stringBuffer:append_1( e"configuration" )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        Self:f_CONFIGURATIONPATH := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( Self:f_CONFIGURATIONPATH )
        l_stringBuffer:append_1( e"user" )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        Self:f_USERCONFIGURATIONPATH := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( Self:f_CONFIGURATIONPATH )
        l_stringBuffer:append_1( e"context" )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        Self:f_CONTEXTCONFIGURATIONPATH := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
   RETURN Self



