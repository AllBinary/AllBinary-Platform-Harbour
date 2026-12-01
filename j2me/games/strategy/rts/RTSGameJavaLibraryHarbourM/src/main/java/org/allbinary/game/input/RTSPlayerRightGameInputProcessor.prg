// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS RTSPlayerRightGameInputProcessor INHERIT RTSPlayerGameInputProcessor
   MESSAGE initFields_RTSPlayerRightGameInputProcessor METHOD jm1()
   MESSAGE jinit_RTSPlayerRightGameInputProcessor_1 METHOD jm2(l_rtsPlayerGameInput)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS RTSPlayerRightGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSPlayerRightGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSPlayerRightGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSPlayerRightGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS RTSPlayerRightGameInputProcessor
   RTSPlayerRightGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_rtsPlayerGameInput) CLASS RTSPlayerRightGameInputProcessor
        ::RTSPlayerGameInputProcessor:jinit_RTSPlayerGameInputProcessor_1( l_rtsPlayerGameInput )
        ::initFields_RTSPlayerRightGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS RTSPlayerRightGameInputProcessor
        Self:f_rtsPlayerGameInput:right_0()
    RETURN NIL



