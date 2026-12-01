// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS NamedAngle INHERIT Angle
   VAR f_name
   METHOD initFields_NamedAngle()
   METHOD jinit_NamedAngle_2(l_angle, l_name)
ENDCLASS

CREATE CLASS NamedAngle_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NamedAngle_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NamedAngle_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NamedAngle_jstatics
   RETURN Self

METHOD initFields_NamedAngle() CLASS NamedAngle
   NamedAngle_jcls()
   RETURN Self

    
METHOD jinit_NamedAngle_2(l_angle, l_name) CLASS NamedAngle
        ::Angle:jinit_Angle_1( l_angle )
        ::initFields_NamedAngle()
        Self:f_name := l_name
   RETURN Self



