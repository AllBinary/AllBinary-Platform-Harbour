// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS IconLayer INHERIT AllBinaryLayer
   VAR f_animationInterface
   METHOD initFields_IconLayer()
   METHOD jinit_IconLayer_3(l_animationInterface, l_width, l_height)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD getAnimationInterface_0()
ENDCLASS

CREATE CLASS IconLayer_jstatics
   VAR f_NULL_ICON_LAYER
   METHOD jclinit()
ENDCLASS

FUNCTION IconLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IconLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IconLayer_jstatics
    ::f_NULL_ICON_LAYER := IconLayer():jinit_IconLayer_3( NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 ), 0, 0 )
   RETURN Self

METHOD initFields_IconLayer() CLASS IconLayer
   IconLayer_jcls()
   RETURN Self

    
METHOD jinit_IconLayer_3(l_animationInterface, l_width, l_height) CLASS IconLayer
        ::AllBinaryLayer:jinit_AllBinaryLayer_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, l_width, l_height ), ViewPosition_jcls():getInstanceD_0() )
        ::initFields_IconLayer()
        Self:f_animationInterface := l_animationInterface
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS IconLayer
        Self:f_animationInterface:paintXY_3( l_graphics, Self:f_x, Self:f_y )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS IconLayer
        Self:f_animationInterface:paintThreedXYZ_4( l_graphics, Self:f_x, Self:f_y, Self:f_z )
    RETURN NIL

    
METHOD getAnimationInterface_0() CLASS IconLayer
        RETURN Self:f_animationInterface



