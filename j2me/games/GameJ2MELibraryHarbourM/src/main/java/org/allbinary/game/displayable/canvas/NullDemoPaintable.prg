// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS NullDemoPaintable INHERIT JObject
   METHOD initFields_NullDemoPaintable()
   METHOD jifaces()
   METHOD jinit_NullDemoPaintable_0()
   METHOD showGamePaintable_0()
ENDCLASS

CREATE CLASS NullDemoPaintable_jstatics
   VAR f_NULL_DEMO_PAINTABLE
   METHOD jclinit()
ENDCLASS

FUNCTION NullDemoPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullDemoPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullDemoPaintable_jstatics
    ::f_NULL_DEMO_PAINTABLE := NullDemoPaintable():jinit_NullDemoPaintable_0()
   RETURN Self

METHOD initFields_NullDemoPaintable() CLASS NullDemoPaintable
   NullDemoPaintable_jcls()
   RETURN Self

METHOD jifaces() CLASS NullDemoPaintable
   RETURN " DemoPaintableInterface " + ::JObject:jifaces()

METHOD jinit_NullDemoPaintable_0() CLASS NullDemoPaintable
   ::JObject:jinit_JObject_0()
   ::initFields_NullDemoPaintable()
   RETURN Self

    
METHOD showGamePaintable_0() CLASS NullDemoPaintable
    RETURN NIL



