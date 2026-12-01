// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS PATH_GLOBALS INHERIT JObject
   VAR f_DATA_PATH
   VAR f_INIT_PATH
   VAR f_VIEWS_PATH
   VAR f_LOG_PATH
   VAR f_BACKUP_PATH
   METHOD initFields_PATH_GLOBALS()
   METHOD jinit_PATH_GLOBALS_0()
ENDCLASS

CREATE CLASS PATH_GLOBALS_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PATH_GLOBALS_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PATH_GLOBALS_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PATH_GLOBALS_jstatics
    ::f_instance := PATH_GLOBALS():jinit_PATH_GLOBALS_0()
   RETURN Self

METHOD initFields_PATH_GLOBALS() CLASS PATH_GLOBALS
   PATH_GLOBALS_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS PATH_GLOBALS_jstatics
        RETURN PATH_GLOBALS_jcls():f_instance

    
METHOD jinit_PATH_GLOBALS_0() CLASS PATH_GLOBALS
   LOCAL l_stringBuffer, l_abPathData
   ::JObject:jinit_JObject_0()
   ::initFields_PATH_GLOBALS()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_abPathData := AbPathData_jcls():getInstance_0()
        l_stringBuffer:append_1( e"data" )
        l_stringBuffer:append_1( l_abPathData:f_SEPARATOR )
        Self:f_DATA_PATH := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( Self:f_DATA_PATH )
        l_stringBuffer:append_1( CommonStrings_jcls():getInstance_0():f_INIT )
        l_stringBuffer:append_1( l_abPathData:f_SEPARATOR )
        Self:f_INIT_PATH := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( Self:f_DATA_PATH )
        l_stringBuffer:append_1( e"log" )
        l_stringBuffer:append_1( l_abPathData:f_SEPARATOR )
        Self:f_LOG_PATH := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( Self:f_DATA_PATH )
        l_stringBuffer:append_1( e"backup" )
        l_stringBuffer:append_1( l_abPathData:f_SEPARATOR )
        Self:f_BACKUP_PATH := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( Self:f_INIT_PATH )
        l_stringBuffer:append_1( e"views" )
        l_stringBuffer:append_1( l_abPathData:f_SEPARATOR )
        Self:f_VIEWS_PATH := l_stringBuffer:toString_0()
   RETURN Self



