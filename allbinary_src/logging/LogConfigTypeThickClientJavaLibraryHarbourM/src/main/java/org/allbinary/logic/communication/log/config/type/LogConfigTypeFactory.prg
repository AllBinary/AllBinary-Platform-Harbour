// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config.type
#include "hbclass.ch"

CREATE CLASS LogConfigTypeFactory INHERIT JObject
   VAR f_NO_DESCRIPTION
   VAR f_OS
   VAR f_FACTORYERROR
   VAR f_FILE
   VAR f_FILEERROR
   VAR f_IDLOGGING
   VAR f_REPLACE
   VAR f_REPLACE_INFO
   VAR f_REPLACEERROR
   METHOD initFields_LogConfigTypeFactory()
   METHOD jinit_LogConfigTypeFactory_0()
ENDCLASS

CREATE CLASS LogConfigTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogConfigTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogConfigTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogConfigTypeFactory_jstatics
    ::f_instance := LogConfigTypeFactory():jinit_LogConfigTypeFactory_0()
   RETURN Self

METHOD initFields_LogConfigTypeFactory() CLASS LogConfigTypeFactory
   LogConfigTypeFactory_jcls()
    ::f_NO_DESCRIPTION := e"No Description"
    ::f_OS := LogConfigType():jinit_LogConfigType_2( e"Operating System", Self:f_NO_DESCRIPTION )
    ::f_FACTORYERROR := LogConfigType():jinit_LogConfigType_2( e"Factory Error", Self:f_NO_DESCRIPTION )
    ::f_FILE := LogConfigType():jinit_LogConfigType_2( e"File", Self:f_NO_DESCRIPTION )
    ::f_FILEERROR := LogConfigType():jinit_LogConfigType_2( e"File Error", Self:f_NO_DESCRIPTION )
    ::f_IDLOGGING := LogConfigType():jinit_LogConfigType_2( e"ID Logging", Self:f_NO_DESCRIPTION )
    ::f_REPLACE := LogConfigType():jinit_LogConfigType_2( e"Replace", Self:f_NO_DESCRIPTION )
    ::f_REPLACE_INFO := LogConfigType():jinit_LogConfigType_2( e"Replace Info", Self:f_NO_DESCRIPTION )
    ::f_REPLACEERROR := LogConfigType():jinit_LogConfigType_2( e"Replace Error", Self:f_NO_DESCRIPTION )
   RETURN Self

    
METHOD getInstance_0() CLASS LogConfigTypeFactory_jstatics
        RETURN LogConfigTypeFactory_jcls():f_instance

    
METHOD jinit_LogConfigTypeFactory_0() CLASS LogConfigTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfigTypeFactory()
        LogConfigTypes_jcls():f_LOGGING:add_1( ::f_OS )
        LogConfigTypes_jcls():f_LOGGING:add_1( Self:f_FACTORYERROR )
   RETURN Self



