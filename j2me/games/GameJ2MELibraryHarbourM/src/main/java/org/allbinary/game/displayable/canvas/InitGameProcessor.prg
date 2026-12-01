// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS InitGameProcessor INHERIT Processor
   VAR f_gameCanvas
   METHOD initFields_InitGameProcessor()
   METHOD jinit_InitGameProcessor_1(l_gameCanvas)
   METHOD process_0()
ENDCLASS

CREATE CLASS InitGameProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitGameProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitGameProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitGameProcessor_jstatics
   RETURN Self

METHOD initFields_InitGameProcessor() CLASS InitGameProcessor
   InitGameProcessor_jcls()
   RETURN Self

    
METHOD jinit_InitGameProcessor_1(l_gameCanvas) CLASS InitGameProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_InitGameProcessor()
        Self:f_gameCanvas := l_gameCanvas
   RETURN Self

    
METHOD process_0() CLASS InitGameProcessor
        IF ProgressCanvasFactory_jcls():getInstance_0():isInGame_0()
            Self:f_gameCanvas:setProcessGameProcessorInit_0()
        ENDIF
    RETURN NIL



