// Generated Code Do Not Modify
// package org.allbinary.game.state
#include "hbclass.ch"

CREATE CLASS GameState INHERIT JObject
   VAR f_name
   METHOD initFields_GameState()
   METHOD jinit_GameState_2(l_name, l_state)
   METHOD toString_0()
ENDCLASS

CREATE CLASS GameState_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameState_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameState_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameState_jstatics
   RETURN Self

METHOD initFields_GameState() CLASS GameState
   GameState_jcls()
   RETURN Self

    
METHOD jinit_GameState_2(l_name, l_state) CLASS GameState
   ::JObject:jinit_JObject_0()
   ::initFields_GameState()
        Self:f_name := l_name
   RETURN Self

    
METHOD toString_0() CLASS GameState
        RETURN Self:f_name



