// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS NullJ2SEControl INHERIT Control
   METHOD initFields_NullJ2SEControl()
   METHOD jinit_NullJ2SEControl_1(l_type)
ENDCLASS

CREATE CLASS NullJ2SEControl_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullJ2SEControl_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullJ2SEControl_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullJ2SEControl_jstatics
   RETURN Self

METHOD initFields_NullJ2SEControl() CLASS NullJ2SEControl
   NullJ2SEControl_jcls()
   RETURN Self

    
METHOD jinit_NullJ2SEControl_1(l_type) CLASS NullJ2SEControl
        ::Control:jinit_Control_1( l_type )
        ::initFields_NullJ2SEControl()
   RETURN Self



