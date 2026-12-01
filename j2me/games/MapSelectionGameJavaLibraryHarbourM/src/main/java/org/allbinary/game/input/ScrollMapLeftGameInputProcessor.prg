// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS ScrollMapLeftGameInputProcessor INHERIT ScrollMapGameInputProcessor
   MESSAGE initFields_ScrollMapLeftGameInputProcessor METHOD jm1()
   MESSAGE jinit_ScrollMapLeftGameInputProcessor_1 METHOD jm2(l_scrollMapPlayerGameInput)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS ScrollMapLeftGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollMapLeftGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollMapLeftGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollMapLeftGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollMapLeftGameInputProcessor
   ScrollMapLeftGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_scrollMapPlayerGameInput) CLASS ScrollMapLeftGameInputProcessor
        ::ScrollMapGameInputProcessor:jinit_ScrollMapGameInputProcessor_1( l_scrollMapPlayerGameInput )
        ::initFields_ScrollMapLeftGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS ScrollMapLeftGameInputProcessor
        Self:f_scrollMapPlayerGameInput:left_0()
    RETURN NIL



