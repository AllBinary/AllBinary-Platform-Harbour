// Generated Code Do Not Modify
// package org.allbinary.view
#include "hbclass.ch"

CREATE CLASS ViewPositionBase INHERIT GPoint
   METHOD initFields_ViewPositionBase()
   METHOD jinit_ViewPositionBase_3(l_x, l_y, l_z)
   METHOD getX2_0()
   METHOD getY2_0()
   METHOD getZ2_0()
   METHOD setAllbinaryLayer_1(l_allbinaryLayer)
ENDCLASS

CREATE CLASS ViewPositionBase_jstatics
   VAR f_NULL_VIEW_POSITION
   METHOD jclinit()
ENDCLASS

FUNCTION ViewPositionBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewPositionBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewPositionBase_jstatics
    ::f_NULL_VIEW_POSITION := ViewPositionBase():jinit_ViewPositionBase_3( 0, 0, 0 )
   RETURN Self

METHOD initFields_ViewPositionBase() CLASS ViewPositionBase
   ViewPositionBase_jcls()
   RETURN Self

    
METHOD jinit_ViewPositionBase_3(l_x, l_y, l_z) CLASS ViewPositionBase
        ::GPoint:jinit_GPoint_3( l_x, l_y, l_z )
        ::initFields_ViewPositionBase()
   RETURN Self

    
METHOD getX2_0() CLASS ViewPositionBase
        RETURN ::getX_0()

    
METHOD getY2_0() CLASS ViewPositionBase
        RETURN ::getY_0()

    
METHOD getZ2_0() CLASS ViewPositionBase
        RETURN ::getZ_0()

    
METHOD setAllbinaryLayer_1(l_allbinaryLayer) CLASS ViewPositionBase
    RETURN NIL



