// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic
#include "hbclass.ch"

CREATE CLASS SetAndRemoveProcessor INHERIT Processor
   VAR f_updateMeasurementProcessor
   METHOD initFields_SetAndRemoveProcessor()
   METHOD jinit_SetAndRemoveProcessor_1(l_updateMeasurementProcessor)
   METHOD process_0()
ENDCLASS

CREATE CLASS SetAndRemoveProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SetAndRemoveProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SetAndRemoveProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SetAndRemoveProcessor_jstatics
   RETURN Self

METHOD initFields_SetAndRemoveProcessor() CLASS SetAndRemoveProcessor
   SetAndRemoveProcessor_jcls()
   RETURN Self

    
METHOD jinit_SetAndRemoveProcessor_1(l_updateMeasurementProcessor) CLASS SetAndRemoveProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_SetAndRemoveProcessor()
        Self:f_updateMeasurementProcessor := l_updateMeasurementProcessor
   RETURN Self

    
METHOD process_0() CLASS SetAndRemoveProcessor
        Self:f_updateMeasurementProcessor:setAndRemoveProcess_0()
    RETURN NIL



