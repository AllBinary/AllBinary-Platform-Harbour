// Generated Code Do Not Modify
// package org.allbinary.view
#include "hbclass.ch"

CREATE CLASS ViewPosition INHERIT ViewPositionBase
   VAR f_allbinaryLayer
   METHOD initFields_ViewPosition()
   METHOD jinit_ViewPosition_3(l_x, l_y, l_z)
   METHOD getX_0()
   METHOD getY_0()
   METHOD getZ_0()
   METHOD getX2_0()
   METHOD getY2_0()
   METHOD getZ2_0()
   METHOD setAllbinaryLayer_1(l_allbinaryLayer)
ENDCLASS

CREATE CLASS ViewPosition_jstatics
   METHOD jclinit()
   METHOD getInstanceD_0()
ENDCLASS

FUNCTION ViewPosition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewPosition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewPosition_jstatics
   RETURN Self

METHOD initFields_ViewPosition() CLASS ViewPosition
   ViewPosition_jcls()
    ::f_allbinaryLayer := AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
   RETURN Self

    
METHOD getInstanceD_0() CLASS ViewPosition_jstatics
        RETURN ViewPosition():jinit_ViewPosition_3( 0, 0, 0 )

    
METHOD jinit_ViewPosition_3(l_x, l_y, l_z) CLASS ViewPosition
        ::ViewPositionBase:jinit_ViewPositionBase_3( l_x, l_y, l_z )
        ::initFields_ViewPosition()
   RETURN Self

    
METHOD getX_0() CLASS ViewPosition
        RETURN Self:f_allbinaryLayer:getXP_0()

    
METHOD getY_0() CLASS ViewPosition
        RETURN Self:f_allbinaryLayer:getYP_0()

    
METHOD getZ_0() CLASS ViewPosition
        RETURN Self:f_allbinaryLayer:getZP_0()

    
METHOD getX2_0() CLASS ViewPosition
        RETURN JR_I32( ::getX_0() + Self:f_allbinaryLayer:getWidth_0() )

    
METHOD getY2_0() CLASS ViewPosition
        RETURN JR_I32( ::getY_0() + Self:f_allbinaryLayer:getHeight_0() )

    
METHOD getZ2_0() CLASS ViewPosition
        RETURN JR_I32( (JR_I64( ::getZ_0() + Self:f_allbinaryLayer:getDepth_0() )) )

    
METHOD setAllbinaryLayer_1(l_allbinaryLayer) CLASS ViewPosition
        Self:f_allbinaryLayer := l_allbinaryLayer
    RETURN NIL



