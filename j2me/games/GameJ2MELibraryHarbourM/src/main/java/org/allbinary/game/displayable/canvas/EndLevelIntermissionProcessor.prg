// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS EndLevelIntermissionProcessor INHERIT Processor
   VAR f_gameCanvas
   MESSAGE initFields_EndLevelIntermissionProcessor METHOD jm1()
   MESSAGE jinit_EndLevelIntermissionProcessor_1 METHOD jm2(l_gameCanvas)
   METHOD process_0()
ENDCLASS

CREATE CLASS EndLevelIntermissionProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EndLevelIntermissionProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EndLevelIntermissionProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EndLevelIntermissionProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS EndLevelIntermissionProcessor
   EndLevelIntermissionProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_gameCanvas) CLASS EndLevelIntermissionProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_EndLevelIntermissionProcessor()
        Self:f_gameCanvas := l_gameCanvas
   RETURN Self

    
METHOD process_0() CLASS EndLevelIntermissionProcessor
        Self:f_gameCanvas:processEndLevelIntermissionGameState_0()
    RETURN NIL



