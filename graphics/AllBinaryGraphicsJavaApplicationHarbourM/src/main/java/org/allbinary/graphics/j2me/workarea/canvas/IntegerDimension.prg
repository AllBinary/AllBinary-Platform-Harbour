// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.canvas
#include "hbclass.ch"

CREATE CLASS IntegerDimension INHERIT JObject
   VAR f_width INIT 0
   VAR f_height INIT 0
   METHOD initFields_IntegerDimension()
   METHOD jinit_IntegerDimension_2(l_width, l_height)
   METHOD getWidth_0()
   METHOD setWidth_1(l_width)
   METHOD getHeight_0()
   METHOD setHeight_1(l_height)
ENDCLASS

CREATE CLASS IntegerDimension_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IntegerDimension_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IntegerDimension_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IntegerDimension_jstatics
   RETURN Self

METHOD initFields_IntegerDimension() CLASS IntegerDimension
   IntegerDimension_jcls()
   RETURN Self

    
METHOD jinit_IntegerDimension_2(l_width, l_height) CLASS IntegerDimension
   ::JObject:jinit_JObject_0()
   ::initFields_IntegerDimension()
        ::setWidth_1( l_width )
        ::setHeight_1( l_height )
   RETURN Self

    
METHOD getWidth_0() CLASS IntegerDimension
        RETURN Self:f_width

    
METHOD setWidth_1(l_width) CLASS IntegerDimension
        Self:f_width := l_width
    RETURN NIL

    
METHOD getHeight_0() CLASS IntegerDimension
        RETURN Self:f_height

    
METHOD setHeight_1(l_height) CLASS IntegerDimension
        Self:f_height := l_height
    RETURN NIL



