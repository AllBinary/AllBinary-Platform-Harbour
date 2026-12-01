// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS RTSPlayerLeftGameInputProcessor INHERIT RTSPlayerGameInputProcessor
   MESSAGE initFields_RTSPlayerLeftGameInputProcessor METHOD jm1()
   MESSAGE jinit_RTSPlayerLeftGameInputProcessor_1 METHOD jm2(l_rtsPlayerGameInput)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS RTSPlayerLeftGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSPlayerLeftGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSPlayerLeftGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSPlayerLeftGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS RTSPlayerLeftGameInputProcessor
   RTSPlayerLeftGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_rtsPlayerGameInput) CLASS RTSPlayerLeftGameInputProcessor
        ::RTSPlayerGameInputProcessor:jinit_RTSPlayerGameInputProcessor_1( l_rtsPlayerGameInput )
        ::initFields_RTSPlayerLeftGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS RTSPlayerLeftGameInputProcessor
        Self:f_rtsPlayerGameInput:left_0()
    RETURN NIL



