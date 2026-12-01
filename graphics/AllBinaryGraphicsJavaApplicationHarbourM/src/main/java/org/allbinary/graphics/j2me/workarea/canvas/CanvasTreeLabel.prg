// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.canvas
#include "hbclass.ch"

CREATE CLASS CanvasTreeLabel INHERIT JObject
   VAR f_label
   METHOD initFields_CanvasTreeLabel()
   METHOD jinit_CanvasTreeLabel_1(l_str)
   METHOD toString_0()
ENDCLASS

CREATE CLASS CanvasTreeLabel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasTreeLabel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasTreeLabel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasTreeLabel_jstatics
   RETURN Self

METHOD initFields_CanvasTreeLabel() CLASS CanvasTreeLabel
   CanvasTreeLabel_jcls()
   RETURN Self

    
METHOD jinit_CanvasTreeLabel_1(l_str) CLASS CanvasTreeLabel
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasTreeLabel()
        Self:f_label := l_str
   RETURN Self

    
METHOD toString_0() CLASS CanvasTreeLabel
        RETURN Self:f_label



