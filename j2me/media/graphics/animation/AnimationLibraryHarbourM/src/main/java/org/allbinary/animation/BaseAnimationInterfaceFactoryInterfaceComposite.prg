// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS BaseAnimationInterfaceFactoryInt_b26091cd2d INHERIT JObject
   VAR f_basicAnimationInterfaceFactory_7c69e4ab85
   MESSAGE initFields_BaseAnimationInterfac_9b2b214701 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BaseAnimationInterfaceFact_4777bcfcda METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f)
   METHOD getInstance_1(l_instanceId)
   MESSAGE getBasicAnimationInterfaceFactor_0504ac66c9 METHOD jm3()
   MESSAGE setBasicAnimationInterfaceFactor_f4ff1f9ed6 METHOD jm4(l_basicAnimationInterfaceFactory_22c2b1fd3f)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS BaseAnimationInterfaceFactoryInt_b26091cd2d_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseAnimationInterfaceFactoryInt_b26091cd2d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseAnimationInterfaceFactoryInt_b26091cd2d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseAnimationInterfaceFactoryInt_b26091cd2d_jstatics
   RETURN Self

METHOD jm1() CLASS BaseAnimationInterfaceFactoryInt_b26091cd2d
   BaseAnimationInterfaceFactoryInt_b26091cd2d_jcls()
   RETURN Self

METHOD jifaces() CLASS BaseAnimationInterfaceFactoryInt_b26091cd2d
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f) CLASS BaseAnimationInterfaceFactoryInt_b26091cd2d
   ::JObject:jinit_JObject_0()
   ::initFields_BaseAnimationInterfac_9b2b214701()
        Self:f_basicAnimationInterfaceFactory_7c69e4ab85 := l_basicAnimationInterfaceFactory_22c2b1fd3f
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS BaseAnimationInterfaceFactoryInt_b26091cd2d
        RETURN NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )

    
METHOD jm3() CLASS BaseAnimationInterfaceFactoryInt_b26091cd2d
        RETURN Self:f_basicAnimationInterfaceFactory_7c69e4ab85

    
METHOD jm4(l_basicAnimationInterfaceFactory_22c2b1fd3f) CLASS BaseAnimationInterfaceFactoryInt_b26091cd2d
        Self:f_basicAnimationInterfaceFactory_7c69e4ab85 := l_basicAnimationInterfaceFactory_22c2b1fd3f
    RETURN NIL

    
METHOD setInitialScale_1(l_scaleProperties) CLASS BaseAnimationInterfaceFactoryInt_b26091cd2d
    RETURN NIL



