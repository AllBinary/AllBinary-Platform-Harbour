// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS InitUpdatePaintable INHERIT Paintable
   METHOD initFields_InitUpdatePaintable()
   METHOD jifaces()
   METHOD jinit_InitUpdatePaintable_0()
   METHOD init_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS InitUpdatePaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitUpdatePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitUpdatePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitUpdatePaintable_jstatics
   RETURN Self

METHOD initFields_InitUpdatePaintable() CLASS InitUpdatePaintable
   InitUpdatePaintable_jcls()
   RETURN Self

METHOD jifaces() CLASS InitUpdatePaintable
   RETURN " InitUpdatePaintableInterface " + ::Paintable:jifaces()

    
METHOD jinit_InitUpdatePaintable_0() CLASS InitUpdatePaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_InitUpdatePaintable()
   RETURN Self

    
METHOD init_0() CLASS InitUpdatePaintable
    RETURN NIL

    
METHOD update_0() CLASS InitUpdatePaintable
    RETURN NIL



