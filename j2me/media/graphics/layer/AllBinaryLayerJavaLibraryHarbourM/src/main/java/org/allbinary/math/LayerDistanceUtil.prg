// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS LayerDistanceUtil INHERIT JObject
   VAR f_mathUtil
   METHOD initFields_LayerDistanceUtil()
   METHOD jinit_LayerDistanceUtil_0()
   METHOD getDistance_2(l_layerInterface, l_layerInterface2)
   METHOD getDistance3D_2(l_layerInterface, l_layerInterface2)
   METHOD getDistanceAt_2(l_layerInterface, l_point)
ENDCLASS

CREATE CLASS LayerDistanceUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LayerDistanceUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerDistanceUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerDistanceUtil_jstatics
    ::f_instance := LayerDistanceUtil():jinit_LayerDistanceUtil_0()
   RETURN Self

METHOD initFields_LayerDistanceUtil() CLASS LayerDistanceUtil
   LayerDistanceUtil_jcls()
    ::f_mathUtil := MathUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_LayerDistanceUtil_0() CLASS LayerDistanceUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LayerDistanceUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS LayerDistanceUtil_jstatics
        RETURN LayerDistanceUtil_jcls():f_instance

    
METHOD getDistance_2(l_layerInterface, l_layerInterface2) CLASS LayerDistanceUtil
   LOCAL l_dx, l_dy
        l_dx := JR_I32( (JR_I32( l_layerInterface:getXP_0() + l_layerInterface:getHalfWidth_0() )) - (JR_I32( l_layerInterface2:getXP_0() + l_layerInterface2:getHalfWidth_0() )) )
        l_dy := JR_I32( (JR_I32( l_layerInterface:getYP_0() + l_layerInterface:getHalfHeight_0() )) - (JR_I32( l_layerInterface2:getYP_0() + l_layerInterface2:getHalfHeight_0() )) )
        RETURN Self:f_mathUtil:sqrt_1( JR_I32( (JR_I32( l_dx * l_dx )) + (JR_I32( l_dy * l_dy )) ) )

    
METHOD getDistance3D_2(l_layerInterface, l_layerInterface2) CLASS LayerDistanceUtil
   LOCAL l_dx, l_dy, l_dz
        l_dx := JR_I32( (JR_I32( l_layerInterface:getXP_0() + l_layerInterface:getHalfWidth_0() )) - (JR_I32( l_layerInterface2:getXP_0() + l_layerInterface2:getHalfWidth_0() )) )
        l_dy := JR_I32( (JR_I32( l_layerInterface:getYP_0() + l_layerInterface:getHalfHeight_0() )) - (JR_I32( l_layerInterface2:getYP_0() + l_layerInterface2:getHalfHeight_0() )) )
        l_dz := JR_I32( (JR_I32( l_layerInterface:getZP_0() + l_layerInterface:getHalfDepth_0() )) - (JR_I32( l_layerInterface2:getZP_0() + l_layerInterface2:getHalfDepth_0() )) )
        RETURN Self:f_mathUtil:sqrt_1( JR_I32( JR_I32( (JR_I32( l_dx * l_dx )) + (JR_I32( l_dy * l_dy )) ) + (JR_I32( l_dz * l_dz )) ) )

    
METHOD getDistanceAt_2(l_layerInterface, l_point) CLASS LayerDistanceUtil
   LOCAL l_dx, l_dy
        l_dx := JR_I32( l_layerInterface:getXP_0() - l_point:getX_0() )
        l_dy := JR_I32( l_layerInterface:getYP_0() - l_point:getY_0() )
        RETURN Self:f_mathUtil:sqrt_1( JR_I32( (JR_I32( l_dx * l_dx )) + (JR_I32( l_dy * l_dy )) ) )



