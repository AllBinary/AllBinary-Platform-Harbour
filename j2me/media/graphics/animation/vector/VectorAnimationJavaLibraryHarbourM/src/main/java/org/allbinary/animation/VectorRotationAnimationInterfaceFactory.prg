// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorRotationAnimationInterfaceFactory INHERIT JObject
   VAR f_currentPoints
   VAR f_basicColor
   VAR f_animationBehaviorFactory
   MESSAGE initFields_VectorRotationAnimati_56cbc7fc83 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_VectorRotationAnimationInt_ff8110b0de METHOD jm2(l_currentPoints, l_basicColor, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS VectorRotationAnimationInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorRotationAnimationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorRotationAnimationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorRotationAnimationInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS VectorRotationAnimationInterfaceFactory
   VectorRotationAnimationInterfaceFactory_jcls()
    ::f_currentPoints := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY_ARRAY
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_WHITE
   RETURN Self

METHOD jifaces() CLASS VectorRotationAnimationInterfaceFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_currentPoints, l_basicColor, l_animationBehaviorFactory) CLASS VectorRotationAnimationInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_VectorRotationAnimati_56cbc7fc83()
        Self:f_currentPoints := l_currentPoints
        ::setBasicColorP_1( l_basicColor )
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS VectorRotationAnimationInterfaceFactory
        RETURN VectorRotationAnimation():jinit_VectorRotationAnimation_3( Self:f_currentPoints, ::getBasicColorP_0(), Self:f_animationBehaviorFactory:getOrCreateInstance_0() )

    
METHOD setBasicColorP_1(l_basicColor) CLASS VectorRotationAnimationInterfaceFactory
        Self:f_basicColor := l_basicColor
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS VectorRotationAnimationInterfaceFactory
        RETURN Self:f_basicColor

    
METHOD setInitialScale_1(l_scaleProperties) CLASS VectorRotationAnimationInterfaceFactory
    RETURN NIL



