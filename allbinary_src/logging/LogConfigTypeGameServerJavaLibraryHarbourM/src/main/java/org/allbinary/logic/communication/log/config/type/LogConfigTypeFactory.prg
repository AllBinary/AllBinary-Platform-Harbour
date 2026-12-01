// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config.type
#include "hbclass.ch"

CREATE CLASS LogConfigTypeFactory INHERIT JObject
   VAR f_NO_DESCRIPTION
   VAR f_INIT_SERVER
   VAR f_LOBBY_SERVER
   VAR f_GAME_SERVER
   VAR f_GAME_SIMULATOR
   VAR f_CUSTOM_TYPES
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
    ::f_INIT_SERVER := LogConfigType():jinit_LogConfigType_2( e"Init Server", Self:f_NO_DESCRIPTION )
    ::f_LOBBY_SERVER := LogConfigType():jinit_LogConfigType_2( e"Lobby Server", Self:f_NO_DESCRIPTION )
    ::f_GAME_SERVER := LogConfigType():jinit_LogConfigType_2( e"Game Server", Self:f_NO_DESCRIPTION )
    ::f_GAME_SIMULATOR := LogConfigType():jinit_LogConfigType_2( e"Game Simulator", Self:f_NO_DESCRIPTION )
    ::f_CUSTOM_TYPES := LogConfigType():jinit_LogConfigType_2( e"Custom Types", Self:f_NO_DESCRIPTION )
   RETURN Self

    
METHOD getInstance_0() CLASS LogConfigTypeFactory_jstatics
        RETURN LogConfigTypeFactory_jcls():f_instance

    
METHOD jinit_LogConfigTypeFactory_0() CLASS LogConfigTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfigTypeFactory()
        LogConfigTypes_jcls():f_LOGGING:add_1( Self:f_INIT_SERVER )
   RETURN Self



