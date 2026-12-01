// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS HealthBarAnimationInterfaceFactory INHERIT JObject
   MESSAGE initFields_HealthBarAnimationInt_2a441fb54f METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_HealthBarAnimationInterfaceFactory_0 METHOD jm2()
   METHOD getInstanceByLocation_2(l_layerInterface, l_location)
   METHOD getInstance_1(l_instanceId)
   METHOD getInstanceAnimation_1(l_animationInterface)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS HealthBarAnimationInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthBarAnimationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthBarAnimationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthBarAnimationInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS HealthBarAnimationInterfaceFactory
   HealthBarAnimationInterfaceFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS HealthBarAnimationInterfaceFactory
   RETURN " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS HealthBarAnimationInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HealthBarAnimationInt_2a441fb54f()
   RETURN Self

    
METHOD getInstanceByLocation_2(l_layerInterface, l_location) CLASS HealthBarAnimationInterfaceFactory
        RETURN HealthBarThreedAnimation():jinit_HealthBarThreedAnimation_2( l_layerInterface, l_location )

    
METHOD getInstance_1(l_instanceId) CLASS HealthBarAnimationInterfaceFactory
        RETURN NIL

    
METHOD getInstanceAnimation_1(l_animationInterface) CLASS HealthBarAnimationInterfaceFactory
        RETURN NIL

    
METHOD setInitialScale_1(l_scaleProperties) CLASS HealthBarAnimationInterfaceFactory
    RETURN NIL



