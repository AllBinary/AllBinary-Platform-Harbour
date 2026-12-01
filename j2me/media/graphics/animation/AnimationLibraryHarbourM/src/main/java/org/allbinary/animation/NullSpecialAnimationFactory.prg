// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS NullSpecialAnimationFactory INHERIT JObject
   MESSAGE initFields_NullSpecialAnimationFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_NullSpecialAnimationFactory_0()
   METHOD getInstance_1(l_instanceId)
   METHOD getInstanceAnimation_1(l_animationInterface)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS NullSpecialAnimationFactory_jstatics
   VAR f_NULL_SPECIAL_ANIMATION_FACTORY
   METHOD jclinit()
   METHOD getFactoryInstance_0()
ENDCLASS

FUNCTION NullSpecialAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullSpecialAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullSpecialAnimationFactory_jstatics
    ::f_NULL_SPECIAL_ANIMATION_FACTORY := NullSpecialAnimationFactory():jinit_NullSpecialAnimationFactory_0()
   RETURN Self

METHOD jm1() CLASS NullSpecialAnimationFactory
   NullSpecialAnimationFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS NullSpecialAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_NullSpecialAnimationFactory_0() CLASS NullSpecialAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NullSpecialAnimationFactory()
   RETURN Self

    
METHOD getFactoryInstance_0() CLASS NullSpecialAnimationFactory_jstatics
        RETURN NullSpecialAnimationFactory_jcls():f_NULL_SPECIAL_ANIMATION_FACTORY

    
METHOD getInstance_1(l_instanceId) CLASS NullSpecialAnimationFactory
        RETURN SpecialAnimation_jcls():getInstance_0()

    
METHOD getInstanceAnimation_1(l_animationInterface) CLASS NullSpecialAnimationFactory
        RETURN SpecialAnimation_jcls():getInstance_0()

    
METHOD setInitialScale_1(l_scaleProperties) CLASS NullSpecialAnimationFactory
    RETURN NIL



