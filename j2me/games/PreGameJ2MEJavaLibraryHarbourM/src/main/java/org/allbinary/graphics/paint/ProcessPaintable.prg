// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS ProcessPaintable INHERIT Paintable
   METHOD initFields_ProcessPaintable()
   METHOD jinit_ProcessPaintable_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS ProcessPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProcessPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProcessPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProcessPaintable_jstatics
   RETURN Self

METHOD initFields_ProcessPaintable() CLASS ProcessPaintable
   ProcessPaintable_jcls()
   RETURN Self

METHOD jinit_ProcessPaintable_0() CLASS ProcessPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_ProcessPaintable()
   RETURN Self

    
METHOD process_0() CLASS ProcessPaintable
    RETURN NIL



