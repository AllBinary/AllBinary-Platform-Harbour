// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameProcessor INHERIT Processor
   VAR f_gameCanvas
   METHOD initFields_GameProcessor()
   METHOD jinit_GameProcessor_1(l_gameCanvas)
   METHOD process_0()
ENDCLASS

CREATE CLASS GameProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameProcessor_jstatics
   RETURN Self

METHOD initFields_GameProcessor() CLASS GameProcessor
   GameProcessor_jcls()
   RETURN Self

    
METHOD jinit_GameProcessor_1(l_gameCanvas) CLASS GameProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_GameProcessor()
        Self:f_gameCanvas := l_gameCanvas
   RETURN Self

    
METHOD process_0() CLASS GameProcessor
        Self:f_gameCanvas:processPlayingGame_0()
    RETURN NIL



