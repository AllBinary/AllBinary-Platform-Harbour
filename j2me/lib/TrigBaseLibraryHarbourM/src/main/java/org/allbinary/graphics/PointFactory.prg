// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS PointFactory INHERIT JObject
   VAR f_ZERO_ZERO
   METHOD initFields_PointFactory()
   METHOD init_0()
   METHOD jinit_PointFactory_0()
   METHOD createXY_2(l_x, l_y)
   METHOD createXYZ_3(l_x, l_y, l_z)
ENDCLASS

CREATE CLASS PointFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PointFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointFactory_jstatics
    ::f_instance := PointFactory():jinit_PointFactory_0()
   RETURN Self

METHOD initFields_PointFactory() CLASS PointFactory
   PointFactory_jcls()
    ::f_ZERO_ZERO := ::createXYZ_3( 0, 0, 0 )
   RETURN Self

    
METHOD getInstance_0() CLASS PointFactory_jstatics
        RETURN PointFactory_jcls():f_instance

    
METHOD init_0() CLASS PointFactory
    RETURN NIL

    
METHOD jinit_PointFactory_0() CLASS PointFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PointFactory()
   RETURN Self

    
METHOD createXY_2(l_x, l_y) CLASS PointFactory
        RETURN GPoint():jinit_GPoint_3( l_x, l_y, 0 )

    
METHOD createXYZ_3(l_x, l_y, l_z) CLASS PointFactory
        RETURN GPoint():jinit_GPoint_3( l_x, l_y, l_z )



