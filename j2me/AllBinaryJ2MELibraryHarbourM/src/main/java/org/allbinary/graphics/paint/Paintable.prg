// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS Paintable INHERIT JObject
   METHOD initFields_Paintable()
   METHOD jifaces()
   METHOD jinit_Paintable_0()
   METHOD setBasicColorP_1(l_basicColor)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS Paintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Paintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Paintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Paintable_jstatics
   RETURN Self

METHOD initFields_Paintable() CLASS Paintable
   Paintable_jcls()
   RETURN Self

METHOD jifaces() CLASS Paintable
   RETURN " PaintableInterface " + ::JObject:jifaces()

METHOD jinit_Paintable_0() CLASS Paintable
   ::JObject:jinit_JObject_0()
   ::initFields_Paintable()
   RETURN Self

    
METHOD setBasicColorP_1(l_basicColor) CLASS Paintable
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS Paintable
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS Paintable
    RETURN NIL



