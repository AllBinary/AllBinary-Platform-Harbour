// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS NullRotationAnimationFactory INHERIT JObject
   VAR f_NULL_ROTATION_ANIMATION_ARRAY
   VAR f_NULL_ANIMATION
   MESSAGE initFields_NullRotationAnimationFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_NullRotationAnimationFactory_0 METHOD jm2()
   METHOD getInstance_1(l_instanceId)
   METHOD getInstanceAnimation_1(l_animationInterface)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS NullRotationAnimationFactory_jstatics
   VAR f_NULL_ROTATION_ANIMATION_FACTORY
   METHOD jclinit()
   METHOD getFactoryInstance_0()
ENDCLASS

FUNCTION NullRotationAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullRotationAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullRotationAnimationFactory_jstatics
    ::f_NULL_ROTATION_ANIMATION_FACTORY := NullRotationAnimationFactory():jinit_NullRotationAnimationFactory_0()
   RETURN Self

METHOD jm1() CLASS NullRotationAnimationFactory
   NullRotationAnimationFactory_jcls()
    ::f_NULL_ROTATION_ANIMATION_ARRAY := JR_NewArray( 0, NIL )
    ::f_NULL_ANIMATION := NullRotationAnimation2():jinit_NullRotationAnimation2_0()
   RETURN Self

METHOD jifaces() CLASS NullRotationAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS NullRotationAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NullRotationAnimationFactory()
   RETURN Self

    
METHOD getFactoryInstance_0() CLASS NullRotationAnimationFactory_jstatics
        RETURN NullRotationAnimationFactory_jcls():f_NULL_ROTATION_ANIMATION_FACTORY

    
METHOD getInstance_1(l_instanceId) CLASS NullRotationAnimationFactory
        RETURN Self:f_NULL_ANIMATION

    
METHOD getInstanceAnimation_1(l_animationInterface) CLASS NullRotationAnimationFactory
        RETURN Self:f_NULL_ANIMATION

    
METHOD setInitialScale_1(l_scaleProperties) CLASS NullRotationAnimationFactory
    RETURN NIL



