// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS EndGameInfo INHERIT JObject
   VAR f_NORMAL_GAME_OVER_WIN
   VAR f_TEASER_DEMO_GAME_END_LAST_LEVEL
   VAR f_TEASER_DEMO_GAME_END
   VAR f_gameOverStr
   VAR f_winStr
   METHOD initFields_EndGameInfo()
   METHOD jinit_EndGameInfo_0()
   METHOD update_2(l_gameInfo, l_myCanvas)
   METHOD getGameOverStr_0()
   METHOD setGameOverStr_1(l_gameOverStr)
   METHOD getWinStr_0()
   METHOD setWinStr_1(l_winStr)
ENDCLASS

CREATE CLASS EndGameInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EndGameInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EndGameInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EndGameInfo_jstatics
   RETURN Self

METHOD initFields_EndGameInfo() CLASS EndGameInfo
   EndGameInfo_jcls()
    ::f_NORMAL_GAME_OVER_WIN := e"You Won"
    ::f_TEASER_DEMO_GAME_END_LAST_LEVEL := e"End of Demo."
    ::f_TEASER_DEMO_GAME_END := e"Demo Game Over."
    ::f_gameOverStr := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_winStr := Self:f_gameOverStr
   RETURN Self

METHOD jinit_EndGameInfo_0() CLASS EndGameInfo
   ::JObject:jinit_JObject_0()
   ::initFields_EndGameInfo()
   RETURN Self

    
METHOD update_2(l_gameInfo, l_myCanvas) CLASS EndGameInfo
        IF l_gameInfo:isLastLevel_0()
            ::setWinStr_1( Self:f_TEASER_DEMO_GAME_END_LAST_LEVEL )
            ::setGameOverStr_1( Self:f_TEASER_DEMO_GAME_END_LAST_LEVEL )
        ELSE
            ::setWinStr_1( Self:f_NORMAL_GAME_OVER_WIN )
            ::setGameOverStr_1( Self:f_TEASER_DEMO_GAME_END )
        ENDIF
    RETURN NIL

    
METHOD getGameOverStr_0() CLASS EndGameInfo
        RETURN Self:f_gameOverStr

    
METHOD setGameOverStr_1(l_gameOverStr) CLASS EndGameInfo
        Self:f_gameOverStr := l_gameOverStr
    RETURN NIL

    
METHOD getWinStr_0() CLASS EndGameInfo
        RETURN Self:f_winStr

    
METHOD setWinStr_1(l_winStr) CLASS EndGameInfo
        Self:f_winStr := l_winStr
    RETURN NIL



