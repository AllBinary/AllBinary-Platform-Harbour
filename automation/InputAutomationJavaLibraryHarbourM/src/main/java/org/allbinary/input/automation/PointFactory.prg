// Generated Code Do Not Modify
// package org.allbinary.input.automation
#include "hbclass.ch"

CREATE CLASS PointFactory INHERIT JObject
   METHOD initFields_PointFactory()
   METHOD jinit_PointFactory_0()
ENDCLASS

CREATE CLASS PointFactory_jstatics
   VAR f_pointArray
   METHOD jclinit()
   METHOD getInstance_2(l_x, l_y)
ENDCLASS

FUNCTION PointFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointFactory_jstatics
    ::f_pointArray := JR_NewArray2( 3000, 3000, NIL )
   RETURN Self

METHOD initFields_PointFactory() CLASS PointFactory
   PointFactory_jcls()
   RETURN Self

    
METHOD jinit_PointFactory_0() CLASS PointFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PointFactory()
   RETURN Self

    
METHOD getInstance_2(l_x, l_y) CLASS PointFactory_jstatics
   LOCAL l_point
        l_point := PointFactory_jcls():f_pointArray[ l_x + 1 ][ l_y + 1 ]
        IF ( l_point == NIL )
            PointFactory_jcls():f_pointArray[ l_x + 1 ][ l_y + 1 ] := Point():jinit_Point_2( l_x, l_y )
            l_point := PointFactory_jcls():f_pointArray[ l_x + 1 ][ l_y + 1 ]
        ENDIF
        RETURN l_point



