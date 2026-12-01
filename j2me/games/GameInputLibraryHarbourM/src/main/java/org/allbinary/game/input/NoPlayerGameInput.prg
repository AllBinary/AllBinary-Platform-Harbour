// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS NoPlayerGameInput INHERIT PlayerGameInput
   METHOD initFields_NoPlayerGameInput()
   METHOD jinit_NoPlayerGameInput_0()
   METHOD onDownGameKeyEvent_1(l_gameKeyEvent)
   METHOD onUpGameKeyEvent_1(l_gameKeyEvent)
ENDCLASS

CREATE CLASS NoPlayerGameInput_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoPlayerGameInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoPlayerGameInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoPlayerGameInput_jstatics
    ::f_SINGLETON := NoPlayerGameInput():jinit_NoPlayerGameInput_0()
   RETURN Self

METHOD initFields_NoPlayerGameInput() CLASS NoPlayerGameInput
   NoPlayerGameInput_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS NoPlayerGameInput_jstatics
        RETURN NoPlayerGameInput_jcls():f_SINGLETON

    
METHOD jinit_NoPlayerGameInput_0() CLASS NoPlayerGameInput
        ::PlayerGameInput:jinit_PlayerGameInput_3( BasicArrayListD():jinit_BasicArrayListD_0(), BasicArrayListD():jinit_BasicArrayListD_0(), JR_I32( - ( 1 ) ) )
        ::initFields_NoPlayerGameInput()
   RETURN Self

    
METHOD onDownGameKeyEvent_1(l_gameKeyEvent) CLASS NoPlayerGameInput
    RETURN NIL

    
METHOD onUpGameKeyEvent_1(l_gameKeyEvent) CLASS NoPlayerGameInput
    RETURN NIL



