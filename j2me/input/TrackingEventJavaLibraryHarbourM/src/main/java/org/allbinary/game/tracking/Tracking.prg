// Generated Code Do Not Modify
// package org.allbinary.game.tracking
#include "hbclass.ch"

CREATE CLASS Tracking INHERIT JObject
   METHOD initFields_Tracking()
   METHOD jinit_Tracking_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS Tracking_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Tracking_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Tracking_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Tracking_jstatics
   RETURN Self

METHOD initFields_Tracking() CLASS Tracking
   Tracking_jcls()
   RETURN Self

    
METHOD jinit_Tracking_0() CLASS Tracking
   ::JObject:jinit_JObject_0()
   ::initFields_Tracking()
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS Tracking
    RETURN NIL



