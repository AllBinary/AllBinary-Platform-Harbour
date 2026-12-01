// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS ScrollMapRightGameInputProcessor INHERIT ScrollMapGameInputProcessor
   MESSAGE initFields_ScrollMapRightGameInputProcessor METHOD jm1()
   MESSAGE jinit_ScrollMapRightGameInputProcessor_1 METHOD jm2(l_scrollMapPlayerGameInput)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS ScrollMapRightGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollMapRightGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollMapRightGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollMapRightGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollMapRightGameInputProcessor
   ScrollMapRightGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_scrollMapPlayerGameInput) CLASS ScrollMapRightGameInputProcessor
        ::ScrollMapGameInputProcessor:jinit_ScrollMapGameInputProcessor_1( l_scrollMapPlayerGameInput )
        ::initFields_ScrollMapRightGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS ScrollMapRightGameInputProcessor
        Self:f_scrollMapPlayerGameInput:right_0()
    RETURN NIL



