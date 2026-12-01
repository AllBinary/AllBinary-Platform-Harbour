// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS ScrollMapDownGameInputProcessor INHERIT ScrollMapGameInputProcessor
   MESSAGE initFields_ScrollMapDownGameInputProcessor METHOD jm1()
   MESSAGE jinit_ScrollMapDownGameInputProcessor_1 METHOD jm2(l_scrollMapPlayerGameInput)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS ScrollMapDownGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollMapDownGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollMapDownGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollMapDownGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollMapDownGameInputProcessor
   ScrollMapDownGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_scrollMapPlayerGameInput) CLASS ScrollMapDownGameInputProcessor
        ::ScrollMapGameInputProcessor:jinit_ScrollMapGameInputProcessor_1( l_scrollMapPlayerGameInput )
        ::initFields_ScrollMapDownGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS ScrollMapDownGameInputProcessor
        Self:f_scrollMapPlayerGameInput:down_0()
    RETURN NIL



