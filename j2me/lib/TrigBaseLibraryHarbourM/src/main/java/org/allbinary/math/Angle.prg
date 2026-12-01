// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS Angle INHERIT JObject
   VAR f_value INIT 0
   METHOD initFields_Angle()
   METHOD jinit_Angle_1(l_angle)
   METHOD getValue_0()
ENDCLASS

CREATE CLASS Angle_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Angle_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Angle_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Angle_jstatics
   RETURN Self

METHOD initFields_Angle() CLASS Angle
   Angle_jcls()
   RETURN Self

    
METHOD jinit_Angle_1(l_angle) CLASS Angle
   ::JObject:jinit_JObject_0()
   ::initFields_Angle()
        Self:f_value := l_angle
   RETURN Self

    
METHOD getValue_0() CLASS Angle
        RETURN Self:f_value



