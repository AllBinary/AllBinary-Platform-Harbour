// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS GameInfoCopyFactory INHERIT JObject
   METHOD initFields_GameInfoCopyFactory()
   METHOD jinit_GameInfoCopyFactory_0()
ENDCLASS

CREATE CLASS GameInfoCopyFactory_jstatics
   METHOD jclinit()
   METHOD getInstanceMaxLevel_2(l_gameInfo, l_maxLevel)
   METHOD getInstance_1(l_gameInfo)
ENDCLASS

FUNCTION GameInfoCopyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInfoCopyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInfoCopyFactory_jstatics
   RETURN Self

METHOD initFields_GameInfoCopyFactory() CLASS GameInfoCopyFactory
   GameInfoCopyFactory_jcls()
   RETURN Self

METHOD jinit_GameInfoCopyFactory_0() CLASS GameInfoCopyFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameInfoCopyFactory()
   RETURN Self

    
METHOD getInstanceMaxLevel_2(l_gameInfo, l_maxLevel) CLASS GameInfoCopyFactory_jstatics
        RETURN GameInfo():jinit_GameInfo_5( l_gameInfo:getGameType_0(), l_gameInfo:getGameMode_0(), l_gameInfo:getPlayerType_0(), l_maxLevel, l_gameInfo:getCurrentLevel_0() )

    
METHOD getInstance_1(l_gameInfo) CLASS GameInfoCopyFactory_jstatics
        RETURN GameInfo():jinit_GameInfo_5( l_gameInfo:getGameType_0(), l_gameInfo:getGameMode_0(), l_gameInfo:getPlayerType_0(), l_gameInfo:getHighestLevel_0(), l_gameInfo:getCurrentLevel_0() )



