// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS GameInfo INHERIT JObject
   VAR f_logUtil
   VAR f_gameInfoData
   VAR f_gameType
   VAR f_gameMode
   VAR f_playerType
   VAR f_highestLevel INIT 0
   VAR f_currentLevel INIT 0
   VAR f_NEW_LEVEL
   VAR f_SET_CURRENT_LEVEL
   VAR f_NEXT_GAME_LEVEL
   METHOD initFields_GameInfo()
   METHOD jinit_GameInfo_5(l_gameType, l_gameMode, l_playerType, l_highestLevel, l_currentLevel)
   METHOD getGameType_0()
   METHOD getGameMode_0()
   METHOD getPlayerType_0()
   METHOD getHighestLevel_0()
   METHOD setHighestLevel_1(l_highestLevel)
   METHOD getCurrentLevel_0()
   METHOD setCurrentLevel_1(l_currentLevel)
   METHOD nextGameLevel_0()
   METHOD previousGameLevel_0()
   METHOD isLastLevel_0()
   METHOD toHashtable_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS GameInfo_jstatics
   VAR f_NONE
   VAR f_LEVEL_NAME INIT e"LEVEL"
   METHOD jclinit()
ENDCLASS

FUNCTION GameInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInfo_jstatics
    ::f_NONE := GameInfo():jinit_GameInfo_5( GameTypeFactory_jcls():getInstance_0():f_NONE, GameMode_jcls():f_NONE, PlayerTypesFactory_jcls():getInstance_0():f_PLAYER_TYPE_ONE, JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ) )
   RETURN Self

METHOD initFields_GameInfo() CLASS GameInfo
   GameInfo_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_gameInfoData := GameInfoData_jcls():getInstance_0()
    ::f_NEW_LEVEL := e"New Level: "
    ::f_SET_CURRENT_LEVEL := e"setCurrentLevel"
    ::f_NEXT_GAME_LEVEL := e"nextGameLevel"
   RETURN Self

    
METHOD jinit_GameInfo_5(l_gameType, l_gameMode, l_playerType, l_highestLevel, l_currentLevel) CLASS GameInfo
   ::JObject:jinit_JObject_0()
   ::initFields_GameInfo()
        Self:f_gameType := l_gameType
        Self:f_gameMode := l_gameMode
        ::setHighestLevel_1( l_highestLevel )
        Self:f_currentLevel := l_currentLevel
        Self:f_playerType := l_playerType
   RETURN Self

    
METHOD getGameType_0() CLASS GameInfo
        RETURN Self:f_gameType

    
METHOD getGameMode_0() CLASS GameInfo
        RETURN Self:f_gameMode

    
METHOD getPlayerType_0() CLASS GameInfo
        RETURN Self:f_playerType

    
METHOD getHighestLevel_0() CLASS GameInfo
        RETURN Self:f_highestLevel

    
METHOD setHighestLevel_1(l_highestLevel) CLASS GameInfo
        Self:f_highestLevel := l_highestLevel
    RETURN NIL

    
METHOD getCurrentLevel_0() CLASS GameInfo
        RETURN Self:f_currentLevel

    
METHOD setCurrentLevel_1(l_currentLevel) CLASS GameInfo
        Self:f_currentLevel := l_currentLevel
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_NEW_LEVEL ):appendint_1( ::getCurrentLevel_0() ):toString_0(), Self, Self:f_SET_CURRENT_LEVEL )
    RETURN NIL

    
METHOD nextGameLevel_0() CLASS GameInfo
        IF ( ::getCurrentLevel_0() < ::getHighestLevel_0() )
            Self:f_currentLevel++
        ENDIF
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_NEXT ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( Self:f_NEW_LEVEL ):appendint_1( ::getCurrentLevel_0() ):toString_0(), Self, Self:f_NEXT_GAME_LEVEL )
    RETURN NIL

    
METHOD previousGameLevel_0() CLASS GameInfo
        IF ( ::getCurrentLevel_0() > 1 )
            Self:f_currentLevel--
        ENDIF
    RETURN NIL

    
METHOD isLastLevel_0() CLASS GameInfo
        IF ( ::getCurrentLevel_0() >= ::getHighestLevel_0() )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD toHashtable_0() CLASS GameInfo
   LOCAL l_hashtable
        l_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
        l_hashtable:put_2( Self:f_gameInfoData:f_GAME_TYPE, ::getGameType_0():toString_0() )
        l_hashtable:put_2( Self:f_gameInfoData:f_GAME_MODE, Self:f_gameMode:toString_0() )
        l_hashtable:put_2( Self:f_gameInfoData:f_PLAYER_TYPE, Self:f_playerType:toString_0() )
        l_hashtable:put_2( Self:f_gameInfoData:f_HIGHEST_LEVEL, Integer_jcls():toString_1( ::getHighestLevel_0() ) )
        l_hashtable:put_2( Self:f_gameInfoData:f_CURRENT_LEVEL, Integer_jcls():toString_1( Self:f_currentLevel ) )
        RETURN l_hashtable

    
METHOD toString_0() CLASS GameInfo
   LOCAL l_stringBuffer, l_commonSeps
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringBuffer:append_1( Self:f_gameInfoData:f_GAME_TYPE )
        l_stringBuffer:append_1( l_commonSeps:f_EQUALS )
        l_stringBuffer:append_1( ::getGameType_0():toString_0() )
        l_stringBuffer:append_1( l_commonSeps:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_gameInfoData:f_GAME_MODE )
        l_stringBuffer:append_1( l_commonSeps:f_EQUALS )
        l_stringBuffer:append_1( Self:f_gameMode:toString_0() )
        l_stringBuffer:append_1( l_commonSeps:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_gameInfoData:f_PLAYER_TYPE )
        l_stringBuffer:append_1( l_commonSeps:f_EQUALS )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( Self:f_playerType ) )
        l_stringBuffer:append_1( l_commonSeps:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_gameInfoData:f_HIGHEST_LEVEL )
        l_stringBuffer:append_1( l_commonSeps:f_EQUALS )
        l_stringBuffer:appendint_1( ::getHighestLevel_0() )
        l_stringBuffer:append_1( l_commonSeps:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_gameInfoData:f_CURRENT_LEVEL )
        l_stringBuffer:append_1( l_commonSeps:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_currentLevel )
        RETURN l_stringBuffer:toString_0()



