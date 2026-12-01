// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS AnimationInterfaceFactoryInterfaceComposite INHERIT JObject
   VAR f_animationInterfaceFactoryInterfaceArray
   MESSAGE initFields_AnimationInterfaceFac_827c17ce12 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AnimationInterfaceFactoryI_1d17374f2b METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f)
   METHOD getInstance_1(l_instanceId)
   MESSAGE getAnimationInterfaceFactoryInterfaceArray_0 METHOD jm3()
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS AnimationInterfaceFactoryInterfaceComposite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnimationInterfaceFactoryInterfaceComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationInterfaceFactoryInterfaceComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationInterfaceFactoryInterfaceComposite_jstatics
   RETURN Self

METHOD jm1() CLASS AnimationInterfaceFactoryInterfaceComposite
   AnimationInterfaceFactoryInterfaceComposite_jcls()
   RETURN Self

METHOD jifaces() CLASS AnimationInterfaceFactoryInterfaceComposite
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f) CLASS AnimationInterfaceFactoryInterfaceComposite
   ::JObject:jinit_JObject_0()
   ::initFields_AnimationInterfaceFac_827c17ce12()
        Self:f_animationInterfaceFactoryInterfaceArray := l_basicAnimationInterfaceFactory_22c2b1fd3f
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS AnimationInterfaceFactoryInterfaceComposite
        RETURN NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )

    
METHOD jm3() CLASS AnimationInterfaceFactoryInterfaceComposite
        RETURN Self:f_animationInterfaceFactoryInterfaceArray

    
METHOD setInitialScale_1(l_scaleProperties) CLASS AnimationInterfaceFactoryInterfaceComposite
    RETURN NIL



