// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameKey INHERIT Input
   METHOD initFields_GameKey()
   METHOD jinit_GameKey_2(l_key, l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS GameKey_jstatics
   VAR f_NULL_GAME_KEY
   METHOD jclinit()
ENDCLASS

FUNCTION GameKey_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKey_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKey_jstatics
    ::f_NULL_GAME_KEY := GameKey():jinit_GameKey_2( JR_I32( - ( 1 ) ), StringUtil_jcls():getInstance_0():f_NULL_STRING )
   RETURN Self

METHOD initFields_GameKey() CLASS GameKey
   GameKey_jcls()
   RETURN Self

    
METHOD jinit_GameKey_2(l_key, l_name) CLASS GameKey
        ::Input:jinit_Input_2( l_key, l_name )
        ::initFields_GameKey()
   RETURN Self

    
METHOD toString_0() CLASS GameKey
        RETURN StringMaker():jinit_StringMaker_0():append_1( e"GameKey " ):append_1( ::Input:toString_0() ):toString_0()



