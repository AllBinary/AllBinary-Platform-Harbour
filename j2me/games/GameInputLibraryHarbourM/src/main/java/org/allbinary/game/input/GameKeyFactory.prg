// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameKeyFactory INHERIT JObject
   VAR f_NONE
   VAR f_UP
   VAR f_DOWN
   VAR f_LEFT
   VAR f_RIGHT
   VAR f_KEY_POUND
   VAR f_KEY_STAR
   VAR f_KEY_NUM0
   VAR f_KEY_NUM1
   VAR f_KEY_NUM2
   VAR f_KEY_NUM3
   VAR f_KEY_NUM4
   VAR f_KEY_NUM5
   VAR f_KEY_NUM6
   VAR f_KEY_NUM7
   VAR f_KEY_NUM8
   VAR f_KEY_NUM9
   VAR f_GAME_A
   VAR f_GAME_B
   VAR f_GAME_C
   VAR f_GAME_D
   VAR f_FIRE
   VAR f_LEVEL_DOWN
   VAR f_LEVEL_UP
   METHOD initFields_GameKeyFactory()
   METHOD jinit_GameKeyFactory_0()
ENDCLASS

CREATE CLASS GameKeyFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameKeyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_GameKeyFactory() CLASS GameKeyFactory
   GameKeyFactory_jcls()
    ::f_NONE := GameKey():jinit_GameKey_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 1 ), e"None" )
    ::f_UP := GameKey():jinit_GameKey_2( Canvas_jcls():f_UP, CommonPhoneStrings_jcls():getInstance_0():f_UP )
    ::f_DOWN := GameKey():jinit_GameKey_2( Canvas_jcls():f_DOWN, CommonPhoneStrings_jcls():getInstance_0():f_DOWN )
    ::f_LEFT := GameKey():jinit_GameKey_2( Canvas_jcls():f_LEFT, CommonPhoneStrings_jcls():getInstance_0():f_LEFT )
    ::f_RIGHT := GameKey():jinit_GameKey_2( Canvas_jcls():f_RIGHT, CommonPhoneStrings_jcls():getInstance_0():f_RIGHT )
    ::f_KEY_POUND := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_POUND, e"POUND" )
    ::f_KEY_STAR := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_STAR, e"STAR" )
    ::f_KEY_NUM0 := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_NUM0, CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
    ::f_KEY_NUM1 := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_NUM1, CommonPhoneStrings_jcls():getInstance_0():f_ONE )
    ::f_KEY_NUM2 := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_NUM2, CommonPhoneStrings_jcls():getInstance_0():f_TWO )
    ::f_KEY_NUM3 := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_NUM3, CommonPhoneStrings_jcls():getInstance_0():f_THREE )
    ::f_KEY_NUM4 := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_NUM4, CommonPhoneStrings_jcls():getInstance_0():f_FOUR )
    ::f_KEY_NUM5 := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_NUM5, CommonPhoneStrings_jcls():getInstance_0():f_FIVE )
    ::f_KEY_NUM6 := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_NUM6, CommonPhoneStrings_jcls():getInstance_0():f_SIX )
    ::f_KEY_NUM7 := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_NUM7, CommonPhoneStrings_jcls():getInstance_0():f_SEVEN )
    ::f_KEY_NUM8 := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_NUM8, CommonPhoneStrings_jcls():getInstance_0():f_EIGHT )
    ::f_KEY_NUM9 := GameKey():jinit_GameKey_2( Canvas_jcls():f_KEY_NUM9, CommonPhoneStrings_jcls():getInstance_0():f_NINE )
    ::f_GAME_A := GameKey():jinit_GameKey_2( Canvas_jcls():f_GAME_A, e"Game A" )
    ::f_GAME_B := GameKey():jinit_GameKey_2( Canvas_jcls():f_GAME_B, e"Game B" )
    ::f_GAME_C := GameKey():jinit_GameKey_2( Canvas_jcls():f_GAME_C, e"Game C" )
    ::f_GAME_D := GameKey():jinit_GameKey_2( Canvas_jcls():f_GAME_D, e"Game D" )
    ::f_FIRE := GameKey():jinit_GameKey_2( Canvas_jcls():f_FIRE, CommonPhoneStrings_jcls():getInstance_0():f_FIRE )
    ::f_LEVEL_DOWN := GameKey():jinit_GameKey_2( ( Canvas_jcls():f_KEY_NUM9 + 1 ), e"Cheat Level Up" )
    ::f_LEVEL_UP := GameKey():jinit_GameKey_2( ( Canvas_jcls():f_KEY_NUM9 + 2 ), e"Cheat Level Down" )
   RETURN Self

METHOD jinit_GameKeyFactory_0() CLASS GameKeyFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameKeyFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GameKeyFactory_jstatics
        IF ( JR_Eq( GameKeyFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GameKeyFactory_jcls():f_instance := GameKeyFactory():jinit_GameKeyFactory_0()
        ENDIF
        RETURN GameKeyFactory_jcls():f_instance



