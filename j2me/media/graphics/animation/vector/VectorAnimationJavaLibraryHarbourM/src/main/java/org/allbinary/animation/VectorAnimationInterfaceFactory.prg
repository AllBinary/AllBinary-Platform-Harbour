// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorAnimationInterfaceFactory INHERIT JObject
   VAR f_currentPoints
   VAR f_basicColor
   VAR f_animationBehaviorFactory
   MESSAGE initFields_VectorAnimationInterfaceFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_VectorAnimationInterfaceFactory_3 METHOD jm2(l_currentPoints, l_basicColor, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS VectorAnimationInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorAnimationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorAnimationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorAnimationInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS VectorAnimationInterfaceFactory
   VectorAnimationInterfaceFactory_jcls()
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_WHITE
   RETURN Self

METHOD jifaces() CLASS VectorAnimationInterfaceFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_currentPoints, l_basicColor, l_animationBehaviorFactory) CLASS VectorAnimationInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_VectorAnimationInterfaceFactory()
        Self:f_currentPoints := l_currentPoints
        ::setBasicColorP_1( l_basicColor )
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS VectorAnimationInterfaceFactory
        RETURN VectorAnimation():jinit_VectorAnimation_3( Self:f_currentPoints, ::getBasicColorP_0(), Self:f_animationBehaviorFactory:getOrCreateInstance_0() )

    
METHOD setBasicColorP_1(l_basicColor) CLASS VectorAnimationInterfaceFactory
        Self:f_basicColor := l_basicColor
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS VectorAnimationInterfaceFactory
        RETURN Self:f_basicColor

    
METHOD setInitialScale_1(l_scaleProperties) CLASS VectorAnimationInterfaceFactory
    RETURN NIL



