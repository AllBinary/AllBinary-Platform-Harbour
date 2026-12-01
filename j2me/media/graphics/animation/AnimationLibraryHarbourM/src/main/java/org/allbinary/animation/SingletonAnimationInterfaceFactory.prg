// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS SingletonAnimationInterfaceFactory INHERIT JObject
   VAR f_animationInterface
   MESSAGE initFields_SingletonAnimationInt_2d004b6bdb METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SingletonAnimationInterfaceFactory_1 METHOD jm2(l_animationInterface)
   METHOD getInstance_1(l_instanceId)
   METHOD getInstanceAnimation_1(l_animationInterface)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS SingletonAnimationInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SingletonAnimationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SingletonAnimationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SingletonAnimationInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS SingletonAnimationInterfaceFactory
   SingletonAnimationInterfaceFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS SingletonAnimationInterfaceFactory
   RETURN " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_animationInterface) CLASS SingletonAnimationInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SingletonAnimationInt_2d004b6bdb()
        Self:f_animationInterface := l_animationInterface
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS SingletonAnimationInterfaceFactory
        RETURN Self:f_animationInterface

    
METHOD getInstanceAnimation_1(l_animationInterface) CLASS SingletonAnimationInterfaceFactory
        RETURN Self:f_animationInterface

    
METHOD setInitialScale_1(l_scaleProperties) CLASS SingletonAnimationInterfaceFactory
    RETURN NIL



