// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic
#include "hbclass.ch"

CREATE CLASS NextUnremoveableProcessor INHERIT Processor
   VAR f_updateMeasurementProcessor
   METHOD initFields_NextUnremoveableProcessor()
   METHOD jinit_NextUnremoveableProcessor_1(l_updateMeasurementProcessor)
   METHOD process_0()
ENDCLASS

CREATE CLASS NextUnremoveableProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NextUnremoveableProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NextUnremoveableProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NextUnremoveableProcessor_jstatics
   RETURN Self

METHOD initFields_NextUnremoveableProcessor() CLASS NextUnremoveableProcessor
   NextUnremoveableProcessor_jcls()
   RETURN Self

    
METHOD jinit_NextUnremoveableProcessor_1(l_updateMeasurementProcessor) CLASS NextUnremoveableProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_NextUnremoveableProcessor()
        Self:f_updateMeasurementProcessor := l_updateMeasurementProcessor
   RETURN Self

    
METHOD process_0() CLASS NextUnremoveableProcessor
        Self:f_updateMeasurementProcessor:setNextUnremoveableProcess_0()
    RETURN NIL



