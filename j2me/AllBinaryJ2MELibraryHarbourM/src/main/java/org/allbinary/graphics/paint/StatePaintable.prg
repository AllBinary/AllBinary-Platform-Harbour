// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS StatePaintable INHERIT Paintable
   METHOD initFields_StatePaintable()
   METHOD jifaces()
   METHOD jinit_StatePaintable_0()
   METHOD setState_1(l_state)
ENDCLASS

CREATE CLASS StatePaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StatePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StatePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StatePaintable_jstatics
   RETURN Self

METHOD initFields_StatePaintable() CLASS StatePaintable
   StatePaintable_jcls()
   RETURN Self

METHOD jifaces() CLASS StatePaintable
   RETURN " StateControlledInterface " + ::Paintable:jifaces()

    
METHOD jinit_StatePaintable_0() CLASS StatePaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_StatePaintable()
   RETURN Self

    
METHOD setState_1(l_state) CLASS StatePaintable
    RETURN NIL



