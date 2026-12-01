// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS RTSPlayerFireGameInputProcessor INHERIT RTSPlayerGameInputProcessor
   MESSAGE initFields_RTSPlayerFireGameInputProcessor METHOD jm1()
   MESSAGE jinit_RTSPlayerFireGameInputProcessor_1 METHOD jm2(l_rtsPlayerGameInput)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS RTSPlayerFireGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSPlayerFireGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSPlayerFireGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSPlayerFireGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS RTSPlayerFireGameInputProcessor
   RTSPlayerFireGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_rtsPlayerGameInput) CLASS RTSPlayerFireGameInputProcessor
        ::RTSPlayerGameInputProcessor:jinit_RTSPlayerGameInputProcessor_1( l_rtsPlayerGameInput )
        ::initFields_RTSPlayerFireGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS RTSPlayerFireGameInputProcessor
        Self:f_rtsPlayerGameInput:addForRemoval_1( l_gameKeyEvent )
    RETURN NIL



