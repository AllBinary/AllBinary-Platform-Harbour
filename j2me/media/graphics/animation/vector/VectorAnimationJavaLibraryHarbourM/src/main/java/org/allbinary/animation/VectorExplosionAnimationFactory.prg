// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorExplosionAnimationFactory INHERIT JObject
   VAR f_vectorExplosionGenerator
   VAR f_basicColor
   VAR f_animationBehaviorFactory
   MESSAGE initFields_VectorExplosionAnimationFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_VectorExplosionAnimationFactory_2 METHOD jm2(l_basicColor, l_animationBehaviorFactory)
   METHOD getInstanceAnimation_1(l_animationInterface)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
ENDCLASS

CREATE CLASS VectorExplosionAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorExplosionAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorExplosionAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorExplosionAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS VectorExplosionAnimationFactory
   VectorExplosionAnimationFactory_jcls()
    ::f_vectorExplosionGenerator := VectorExplosionGenerator_jcls():getInstance_0()
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_WHITE
   RETURN Self

METHOD jifaces() CLASS VectorExplosionAnimationFactory
   RETURN " ProceduralAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_basicColor, l_animationBehaviorFactory) CLASS VectorExplosionAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_VectorExplosionAnimationFactory()
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD getInstanceAnimation_1(l_animationInterface) CLASS VectorExplosionAnimationFactory
   LOCAL l_vectorRotationAnimationInterface, l_frame, l_framePoints, l_points
        l_vectorRotationAnimationInterface := l_animationInterface
        l_frame := l_vectorRotationAnimationInterface:getFrame_0()
        l_framePoints := l_vectorRotationAnimationInterface:getPoints_1( l_frame )
        l_points := Self:f_vectorExplosionGenerator:getInstance_3( l_framePoints, 6, Self:f_vectorExplosionGenerator:f_ROTATION )
        RETURN VectorRotationAnimation():jinit_VectorRotationAnimation_3( l_points, ::getBasicColorP_0(), Self:f_animationBehaviorFactory:getOrCreateInstance_0() )

    
METHOD setBasicColorP_1(l_basicColor) CLASS VectorExplosionAnimationFactory
        Self:f_basicColor := l_basicColor
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS VectorExplosionAnimationFactory
        RETURN Self:f_basicColor



