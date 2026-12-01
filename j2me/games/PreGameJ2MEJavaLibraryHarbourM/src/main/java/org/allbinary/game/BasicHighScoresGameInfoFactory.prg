// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS BasicHighScoresGameInfoFactory INHERIT JObject
   VAR f_MULTI_PLAYER_SERVER
   VAR f_SINGLE_PLAYER_SERVER
   MESSAGE initFields_BasicHighScoresGameInfoFactory METHOD jm1()
   MESSAGE jinit_BasicHighScoresGameInfoFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS BasicHighScoresGameInfoFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicHighScoresGameInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicHighScoresGameInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicHighScoresGameInfoFactory_jstatics
    ::f_SINGLETON := BasicHighScoresGameInfoFactory():jinit_BasicHighScoresGameInfoFactory_0()
   RETURN Self

METHOD jm1() CLASS BasicHighScoresGameInfoFactory
   BasicHighScoresGameInfoFactory_jcls()
    ::f_MULTI_PLAYER_SERVER := GameInfo():jinit_GameInfo_5( GameTypeFactory_jcls():getInstance_0():f_MULTI_PLAYER, GameMode_jcls():f_SERVER, PlayerTypesFactory_jcls():getInstance_0():f_PLAYER_TYPE_ONE, 0, 0 )
    ::f_SINGLE_PLAYER_SERVER := GameInfo():jinit_GameInfo_5( GameTypeFactory_jcls():getInstance_0():f_SINGLE_PLAYER, GameMode_jcls():f_SERVER, PlayerTypesFactory_jcls():getInstance_0():f_PLAYER_TYPE_ONE, 0, 0 )
   RETURN Self

METHOD jm2() CLASS BasicHighScoresGameInfoFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicHighScoresGameInfoFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicHighScoresGameInfoFactory_jstatics
        RETURN BasicHighScoresGameInfoFactory_jcls():f_SINGLETON



