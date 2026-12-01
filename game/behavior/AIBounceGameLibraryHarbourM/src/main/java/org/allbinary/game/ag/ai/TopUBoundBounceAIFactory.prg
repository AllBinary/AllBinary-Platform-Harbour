// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS TopUBoundBounceAIFactory INHERIT JObject
   METHOD initFields_TopUBoundBounceAIFactory()
   METHOD jifaces()
   METHOD jinit_TopUBoundBounceAIFactory_0()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS TopUBoundBounceAIFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TopUBoundBounceAIFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TopUBoundBounceAIFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TopUBoundBounceAIFactory_jstatics
   RETURN Self

METHOD initFields_TopUBoundBounceAIFactory() CLASS TopUBoundBounceAIFactory
   TopUBoundBounceAIFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS TopUBoundBounceAIFactory
   RETURN " ArtificialIntelligenceInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_TopUBoundBounceAIFactory_0() CLASS TopUBoundBounceAIFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TopUBoundBounceAIFactory()
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS TopUBoundBounceAIFactory
   LOCAL l_velocityInterfaceCompositeInterface, l_velocityInterface, l_maxDistancePerTick, l_halfWidth, l_halfHeight, l_point, l_displayInfo, l_rectangle
        l_velocityInterfaceCompositeInterface := l_ownerLayerInterface
        l_velocityInterface := l_velocityInterfaceCompositeInterface:getVelocityProperties_0()
        l_maxDistancePerTick := (hb_bitShift( l_velocityInterface:getMaxForwardVelocity_0(), - hb_bitAnd( l_velocityInterface:getVelocityXBasicDecimalP_0():getScaledFactor_0(), 31 ) ))
        l_halfWidth := JR_I32( JR_I32( JR_I32( l_ownerLayerInterface:getWidth_0() * 2 ) + l_maxDistancePerTick ) + 1 )
        l_halfHeight := JR_I32( JR_I32( JR_I32( l_ownerLayerInterface:getHeight_0() * 2 ) + l_maxDistancePerTick ) + 1 )
        l_point := PointFactory_jcls():getInstance_0():createXY_2( l_halfWidth, JR_I32( l_halfHeight + 60 ) )
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        l_rectangle := Rectangle():jinit_Rectangle_3( l_point, (JR_I32( JR_I32( l_displayInfo:getLastWidth_0() - l_halfWidth ) - l_point:getX_0() )), (JR_I32( JR_I32( l_displayInfo:getLastHeight_0() - l_halfHeight ) - l_point:getY_0() )) )
        RETURN BoundBounceAI():jinit_BoundBounceAI_4( l_ownerLayerInterface, l_gameInput, TopULayerBounds():jinit_TopULayerBounds_1( l_rectangle ), ReverseVelocityBoundsVisitor():jinit_ReverseVelocityBoundsVisitor_1( l_ownerLayerInterface ) )



