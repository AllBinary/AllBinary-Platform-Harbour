// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.points
#include "hbclass.ch"

CREATE CLASS PointsLayer INHERIT AllBinaryLayer
   VAR f_points INIT 0
   METHOD initFields_PointsLayer()
   METHOD jinit_PointsLayer_1(l_points)
   METHOD paint_1(l_graphics)
   METHOD visit_1(l_scoreableInterface)
ENDCLASS

CREATE CLASS PointsLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PointsLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointsLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointsLayer_jstatics
   RETURN Self

METHOD initFields_PointsLayer() CLASS PointsLayer
   PointsLayer_jcls()
   RETURN Self

    
METHOD jinit_PointsLayer_1(l_points) CLASS PointsLayer
        ::AllBinaryLayer:jinit_AllBinaryLayer_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, 0, 0 ), ViewPosition_jcls():getInstanceD_0() )
        ::initFields_PointsLayer()
        Self:f_points := l_points
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS PointsLayer
    RETURN NIL

    
METHOD visit_1(l_scoreableInterface) CLASS PointsLayer
        l_scoreableInterface:addPoints_1( Self:f_points )
    RETURN NIL



