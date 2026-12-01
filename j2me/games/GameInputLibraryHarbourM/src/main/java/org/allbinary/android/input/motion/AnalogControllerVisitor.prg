// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS AnalogControllerVisitor INHERIT JObject
   METHOD initFields_AnalogControllerVisitor()
   METHOD jinit_AnalogControllerVisitor_0()
   METHOD process_2(l_allbinaryLayerManager, l_analogLocationInputProcessor)
ENDCLASS

CREATE CLASS AnalogControllerVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnalogControllerVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnalogControllerVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnalogControllerVisitor_jstatics
   RETURN Self

METHOD initFields_AnalogControllerVisitor() CLASS AnalogControllerVisitor
   AnalogControllerVisitor_jcls()
   RETURN Self

METHOD jinit_AnalogControllerVisitor_0() CLASS AnalogControllerVisitor
   ::JObject:jinit_JObject_0()
   ::initFields_AnalogControllerVisitor()
   RETURN Self

    
METHOD process_2(l_allbinaryLayerManager, l_analogLocationInputProcessor) CLASS AnalogControllerVisitor
    RETURN NIL



