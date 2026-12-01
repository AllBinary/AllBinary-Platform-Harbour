// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS GameTypeFactory INHERIT JObject
   VAR f_NULL_GAME_TYPE_ARRAY
   VAR f_NONE
   VAR f_SINGLE_PLAYER
   VAR f_MULTI_PLAYER
   VAR f_BOT
   METHOD initFields_GameTypeFactory()
   METHOD jinit_GameTypeFactory_0()
ENDCLASS

CREATE CLASS GameTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameTypeFactory_jstatics
    ::f_instance := GameTypeFactory():jinit_GameTypeFactory_0()
   RETURN Self

METHOD initFields_GameTypeFactory() CLASS GameTypeFactory
   GameTypeFactory_jcls()
    ::f_NULL_GAME_TYPE_ARRAY := JR_NewArray( 0, NIL )
    ::f_NONE := GameType():jinit_GameType_1( StringUtil_jcls():getInstance_0():f_NULL_STRING )
    ::f_SINGLE_PLAYER := GameType():jinit_GameType_1( e"Single Player" )
    ::f_MULTI_PLAYER := GameType():jinit_GameType_1( e"Multi Player" )
    ::f_BOT := GameType():jinit_GameType_1( e"Artificial Player" )
   RETURN Self

METHOD jinit_GameTypeFactory_0() CLASS GameTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GameTypeFactory_jstatics
        RETURN GameTypeFactory_jcls():f_instance



