// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS PlayerTypesFactory INHERIT JObject
   VAR f_PLAYER_TYPE_ONE
   VAR f_PLAYER_TYPE_TWO
   VAR f_PLAYER_TYPE_THREE
   METHOD initFields_PlayerTypesFactory()
   METHOD jinit_PlayerTypesFactory_0()
ENDCLASS

CREATE CLASS PlayerTypesFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PlayerTypesFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerTypesFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerTypesFactory_jstatics
    ::f_SINGLETON := PlayerTypesFactory():jinit_PlayerTypesFactory_0()
   RETURN Self

METHOD initFields_PlayerTypesFactory() CLASS PlayerTypesFactory
   PlayerTypesFactory_jcls()
    ::f_PLAYER_TYPE_ONE := PlayerType():jinit_PlayerType_2( e"Player Type One", 0 )
    ::f_PLAYER_TYPE_TWO := PlayerType():jinit_PlayerType_2( e"Player Type Two", 1 )
    ::f_PLAYER_TYPE_THREE := PlayerType():jinit_PlayerType_2( e"Player Type Three", 2 )
   RETURN Self

METHOD jinit_PlayerTypesFactory_0() CLASS PlayerTypesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PlayerTypesFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PlayerTypesFactory_jstatics
        RETURN PlayerTypesFactory_jcls():f_SINGLETON



