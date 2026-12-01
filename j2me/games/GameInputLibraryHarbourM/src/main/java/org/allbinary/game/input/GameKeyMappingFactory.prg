// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameKeyMappingFactory INHERIT JObject
   VAR f_intKeyToGameKey
   METHOD initFields_GameKeyMappingFactory()
   METHOD jinit_GameKeyMappingFactory_0()
   METHOD getGameKey_1(l_key)
   METHOD setGameKey_1(l_gameKey)
ENDCLASS

CREATE CLASS GameKeyMappingFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameKeyMappingFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyMappingFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyMappingFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_GameKeyMappingFactory() CLASS GameKeyMappingFactory
   GameKeyMappingFactory_jcls()
    ::f_intKeyToGameKey := JR_NewArray( InputFactory_jcls():getInstance_0():f_MAX, NIL )
   RETURN Self

    
METHOD getInstance_0() CLASS GameKeyMappingFactory_jstatics
        IF ( JR_Eq( GameKeyMappingFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GameKeyMappingFactory_jcls():f_instance := GameKeyMappingFactory():jinit_GameKeyMappingFactory_0()
        ENDIF
        RETURN GameKeyMappingFactory_jcls():f_instance

    
METHOD jinit_GameKeyMappingFactory_0() CLASS GameKeyMappingFactory
   LOCAL l_gameKeyFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameKeyMappingFactory()
        l_gameKeyFactory := GameKeyFactory_jcls():getInstance_0()
        ::setGameKey_1( l_gameKeyFactory:f_NONE )
        ::setGameKey_1( l_gameKeyFactory:f_UP )
        ::setGameKey_1( l_gameKeyFactory:f_DOWN )
        ::setGameKey_1( l_gameKeyFactory:f_LEFT )
        ::setGameKey_1( l_gameKeyFactory:f_RIGHT )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_POUND )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_STAR )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_NUM0 )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_NUM1 )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_NUM2 )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_NUM3 )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_NUM4 )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_NUM5 )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_NUM6 )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_NUM7 )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_NUM8 )
        ::setGameKey_1( l_gameKeyFactory:f_KEY_NUM9 )
        ::setGameKey_1( l_gameKeyFactory:f_GAME_A )
        ::setGameKey_1( l_gameKeyFactory:f_GAME_B )
        ::setGameKey_1( l_gameKeyFactory:f_GAME_C )
        ::setGameKey_1( l_gameKeyFactory:f_GAME_D )
        ::setGameKey_1( l_gameKeyFactory:f_FIRE )
        ::setGameKey_1( l_gameKeyFactory:f_LEVEL_DOWN )
        ::setGameKey_1( l_gameKeyFactory:f_LEVEL_UP )
   RETURN Self

    
METHOD getGameKey_1(l_key) CLASS GameKeyMappingFactory
        RETURN Self:f_intKeyToGameKey[ l_key + 1 ]

    
METHOD setGameKey_1(l_gameKey) CLASS GameKeyMappingFactory
        Self:f_intKeyToGameKey[ l_gameKey:getId_0() + 1 ] := l_gameKey
    RETURN NIL



