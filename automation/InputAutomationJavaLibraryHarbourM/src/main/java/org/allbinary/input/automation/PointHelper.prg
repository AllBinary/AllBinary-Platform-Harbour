// Generated Code Do Not Modify
// package org.allbinary.input.automation
#include "hbclass.ch"

CREATE CLASS PointHelper INHERIT JObject
   METHOD initFields_PointHelper()
   METHOD jinit_PointHelper_0()
ENDCLASS

CREATE CLASS PointHelper_jstatics
   VAR f_two INIT 2
   METHOD jclinit()
   METHOD getCenterPoint_1(l_rectangle)
ENDCLASS

FUNCTION PointHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointHelper_jstatics
   RETURN Self

METHOD initFields_PointHelper() CLASS PointHelper
   PointHelper_jcls()
   RETURN Self

    
METHOD jinit_PointHelper_0() CLASS PointHelper
   ::JObject:jinit_JObject_0()
   ::initFields_PointHelper()
   RETURN Self

    
METHOD getCenterPoint_1(l_rectangle) CLASS PointHelper_jstatics
   LOCAL l_x, l_y
        l_x := ( JR_D( l_rectangle:getX_0() ) + JR_FDiv( JR_D( l_rectangle:getWidth_0() ), PointHelper_jcls():f_two ) )
        l_y := ( JR_D( l_rectangle:getY_0() ) + JR_FDiv( JR_D( l_rectangle:getHeight_0() ), PointHelper_jcls():f_two ) )
        RETURN PointFactory_jcls():getInstance_2( JR_D2I( l_x ), JR_D2I( l_y ) )



