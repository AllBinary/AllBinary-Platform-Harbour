// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS GameInfoData INHERIT JObject
   VAR f_GAME_TYPE
   VAR f_GAME_MODE
   VAR f_PLAYER_TYPE
   VAR f_HIGHEST_LEVEL
   VAR f_CURRENT_LEVEL
   VAR f_SOFTWARE_INFORMATION
   METHOD initFields_GameInfoData()
   METHOD jinit_GameInfoData_0()
ENDCLASS

CREATE CLASS GameInfoData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInfoData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInfoData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInfoData_jstatics
    ::f_instance := GameInfoData():jinit_GameInfoData_0()
   RETURN Self

METHOD initFields_GameInfoData() CLASS GameInfoData
   GameInfoData_jcls()
    ::f_GAME_TYPE := e"GAME_TYPE"
    ::f_GAME_MODE := e"GAME_MODE"
    ::f_PLAYER_TYPE := e"PLAYER_TYPE"
    ::f_HIGHEST_LEVEL := e"HIGHEST_LEVEL"
    ::f_CURRENT_LEVEL := e"CURRENT_LEVEL"
    ::f_SOFTWARE_INFORMATION := e"SOFTWARE_INFORMATION"
   RETURN Self

    
METHOD getInstance_0() CLASS GameInfoData_jstatics
        RETURN GameInfoData_jcls():f_instance

    
METHOD jinit_GameInfoData_0() CLASS GameInfoData
   ::JObject:jinit_JObject_0()
   ::initFields_GameInfoData()
   RETURN Self



