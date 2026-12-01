// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS ScrollMapUpGameInputProcessor INHERIT ScrollMapGameInputProcessor
   MESSAGE initFields_ScrollMapUpGameInputProcessor METHOD jm1()
   MESSAGE jinit_ScrollMapUpGameInputProcessor_1 METHOD jm2(l_scrollMapPlayerGameInput)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS ScrollMapUpGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollMapUpGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollMapUpGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollMapUpGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollMapUpGameInputProcessor
   ScrollMapUpGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_scrollMapPlayerGameInput) CLASS ScrollMapUpGameInputProcessor
        ::ScrollMapGameInputProcessor:jinit_ScrollMapGameInputProcessor_1( l_scrollMapPlayerGameInput )
        ::initFields_ScrollMapUpGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS ScrollMapUpGameInputProcessor
        Self:f_scrollMapPlayerGameInput:up_0()
    RETURN NIL



