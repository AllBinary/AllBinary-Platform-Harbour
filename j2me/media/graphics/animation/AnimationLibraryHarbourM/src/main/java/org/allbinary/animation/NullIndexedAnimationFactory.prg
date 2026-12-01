// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS NullIndexedAnimationFactory INHERIT JObject
   VAR f_NULL_ANIMATION
   MESSAGE initFields_NullIndexedAnimationFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_NullIndexedAnimationFactory_0()
   METHOD getInstance_1(l_instanceId)
   METHOD getInstanceAnimation_1(l_animationInterface)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS NullIndexedAnimationFactory_jstatics
   VAR f_NULL_INDEXED_ANIMATION_ARRAY
   VAR f_NULL_INDEXED_ANIMATION_FACTORY
   METHOD jclinit()
   METHOD getFactoryInstance_0()
ENDCLASS

FUNCTION NullIndexedAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullIndexedAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullIndexedAnimationFactory_jstatics
    ::f_NULL_INDEXED_ANIMATION_ARRAY := JR_NewArray( 0, NIL )
    ::f_NULL_INDEXED_ANIMATION_FACTORY := NullIndexedAnimationFactory():jinit_NullIndexedAnimationFactory_0()
   RETURN Self

METHOD jm1() CLASS NullIndexedAnimationFactory
   NullIndexedAnimationFactory_jcls()
    ::f_NULL_ANIMATION := NullIndexedAnimationInner():jinit_NullIndexedAnimationInner_0()
   RETURN Self

METHOD jifaces() CLASS NullIndexedAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_NullIndexedAnimationFactory_0() CLASS NullIndexedAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NullIndexedAnimationFactory()
   RETURN Self

    
METHOD getFactoryInstance_0() CLASS NullIndexedAnimationFactory_jstatics
        RETURN NullIndexedAnimationFactory_jcls():f_NULL_INDEXED_ANIMATION_FACTORY

    
METHOD getInstance_1(l_instanceId) CLASS NullIndexedAnimationFactory
        RETURN Self:f_NULL_ANIMATION

    
METHOD getInstanceAnimation_1(l_animationInterface) CLASS NullIndexedAnimationFactory
        RETURN Self:f_NULL_ANIMATION

    
METHOD setInitialScale_1(l_scaleProperties) CLASS NullIndexedAnimationFactory
    RETURN NIL



