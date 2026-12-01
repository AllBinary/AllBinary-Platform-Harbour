// Generated Code Do Not Modify
// package org.eclipse.swt.widgets
#include "hbclass.ch"

CREATE CLASS EclipseDisplay INHERIT JObject
   METHOD initFields_EclipseDisplay()
   METHOD jinit_EclipseDisplay_0()
   METHOD sleep_0()
ENDCLASS

CREATE CLASS EclipseDisplay_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EclipseDisplay_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EclipseDisplay_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EclipseDisplay_jstatics
   RETURN Self

METHOD initFields_EclipseDisplay() CLASS EclipseDisplay
   EclipseDisplay_jcls()
   RETURN Self

METHOD jinit_EclipseDisplay_0() CLASS EclipseDisplay
   ::JObject:jinit_JObject_0()
   ::initFields_EclipseDisplay()
   RETURN Self

    
METHOD sleep_0() CLASS EclipseDisplay
    RETURN NIL



