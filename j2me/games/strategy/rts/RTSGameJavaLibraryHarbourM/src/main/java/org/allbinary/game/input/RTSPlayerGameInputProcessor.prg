// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS RTSPlayerGameInputProcessor INHERIT GameInputProcessor
   VAR f_rtsPlayerGameInput
   MESSAGE initFields_RTSPlayerGameInputProcessor METHOD jm1()
   METHOD jinit_RTSPlayerGameInputProcessor_1(l_rtsPlayerGameInput)
ENDCLASS

CREATE CLASS RTSPlayerGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSPlayerGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSPlayerGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSPlayerGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS RTSPlayerGameInputProcessor
   RTSPlayerGameInputProcessor_jcls()
   RETURN Self

    
METHOD jinit_RTSPlayerGameInputProcessor_1(l_rtsPlayerGameInput) CLASS RTSPlayerGameInputProcessor
   ::GameInputProcessor:jinit_GameInputProcessor_0()
   ::initFields_RTSPlayerGameInputProcessor()
        Self:f_rtsPlayerGameInput := l_rtsPlayerGameInput
   RETURN Self



