// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping
#include "hbclass.ch"

CREATE CLASS GameInputMapping INHERIT JObject
   VAR f_name
   VAR f_gameKey
   METHOD initFields_GameInputMapping()
   METHOD jinit_GameInputMapping_2(l_name, l_gameKey)
   METHOD setGameKey_1(l_gameKey)
   METHOD getGameKey_0()
   METHOD setName_1(l_name)
   METHOD getName_0()
ENDCLASS

CREATE CLASS GameInputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputMapping_jstatics
   RETURN Self

METHOD initFields_GameInputMapping() CLASS GameInputMapping
   GameInputMapping_jcls()
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_gameKey := GameKey_jcls():f_NULL_GAME_KEY
   RETURN Self

    
METHOD jinit_GameInputMapping_2(l_name, l_gameKey) CLASS GameInputMapping
   ::JObject:jinit_JObject_0()
   ::initFields_GameInputMapping()
        ::setName_1( l_name )
        ::setGameKey_1( l_gameKey )
   RETURN Self

    
METHOD setGameKey_1(l_gameKey) CLASS GameInputMapping
        Self:f_gameKey := l_gameKey
    RETURN NIL

    
METHOD getGameKey_0() CLASS GameInputMapping
        RETURN Self:f_gameKey

    
METHOD setName_1(l_name) CLASS GameInputMapping
        Self:f_name := l_name
    RETURN NIL

    
METHOD getName_0() CLASS GameInputMapping
        RETURN Self:f_name



