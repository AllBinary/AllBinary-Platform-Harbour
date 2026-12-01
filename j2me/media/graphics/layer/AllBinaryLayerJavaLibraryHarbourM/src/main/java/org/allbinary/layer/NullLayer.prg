// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS NullLayer INHERIT Layer
   METHOD initFields_NullLayer()
   METHOD jinit_NullLayer_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS NullLayer_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullLayer_jstatics
    ::f_instance := NullLayer():jinit_NullLayer_0()
   RETURN Self

METHOD initFields_NullLayer() CLASS NullLayer
   NullLayer_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS NullLayer_jstatics
        RETURN NullLayer_jcls():f_instance

    
METHOD jinit_NullLayer_0() CLASS NullLayer
        ::Layer:jinit_Layer_2( 0, 0 )
        ::initFields_NullLayer()
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS NullLayer
    RETURN NIL



