// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS ScrollMapGameInputProcessor INHERIT GameInputProcessor
   VAR f_scrollMapPlayerGameInput
   MESSAGE initFields_ScrollMapGameInputProcessor METHOD jm1()
   METHOD jinit_ScrollMapGameInputProcessor_1(l_scrollMapPlayerGameInput)
ENDCLASS

CREATE CLASS ScrollMapGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollMapGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollMapGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollMapGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollMapGameInputProcessor
   ScrollMapGameInputProcessor_jcls()
   RETURN Self

    
METHOD jinit_ScrollMapGameInputProcessor_1(l_scrollMapPlayerGameInput) CLASS ScrollMapGameInputProcessor
   ::GameInputProcessor:jinit_GameInputProcessor_0()
   ::initFields_ScrollMapGameInputProcessor()
        Self:f_scrollMapPlayerGameInput := l_scrollMapPlayerGameInput
   RETURN Self



