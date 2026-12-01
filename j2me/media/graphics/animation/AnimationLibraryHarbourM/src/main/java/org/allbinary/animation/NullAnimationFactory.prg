// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS NullAnimationFactory INHERIT JObject
   VAR f_NULL_ANIMATION
   VAR f_EMPTY_ARRAY
   METHOD initFields_NullAnimationFactory()
   METHOD jifaces()
   METHOD jinit_NullAnimationFactory_0()
   METHOD getInstance_1(l_instanceId)
   METHOD getInstanceAnimation_1(l_animationInterface)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS NullAnimationFactory_jstatics
   VAR f_NULL_NOT_FOR_USE_ANIMATION_FACTORY
   VAR f_NULL_ANIMATION_FACTORY
   METHOD jclinit()
   METHOD getFactoryInstance_0()
ENDCLASS

FUNCTION NullAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullAnimationFactory_jstatics
    ::f_NULL_NOT_FOR_USE_ANIMATION_FACTORY := NullAnimationFactory():jinit_NullAnimationFactory_0()
    ::f_NULL_ANIMATION_FACTORY := NullAnimationFactory():jinit_NullAnimationFactory_0()
   RETURN Self

METHOD initFields_NullAnimationFactory() CLASS NullAnimationFactory
   NullAnimationFactory_jcls()
    ::f_NULL_ANIMATION := NullAnimationFactory_NullAnimati_735d42108c():jinit_NullAnimationFactory_NullA_0ec3ba0e78()
    ::f_EMPTY_ARRAY := JR_NewArray( 0, NIL )
   RETURN Self

METHOD jifaces() CLASS NullAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_NullAnimationFactory_0() CLASS NullAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NullAnimationFactory()
   RETURN Self

    
METHOD getFactoryInstance_0() CLASS NullAnimationFactory_jstatics
        RETURN NullAnimationFactory_jcls():f_NULL_ANIMATION_FACTORY

    
METHOD getInstance_1(l_instanceId) CLASS NullAnimationFactory
        RETURN Self:f_NULL_ANIMATION

    
METHOD getInstanceAnimation_1(l_animationInterface) CLASS NullAnimationFactory
        RETURN Self:f_NULL_ANIMATION

    
METHOD setInitialScale_1(l_scaleProperties) CLASS NullAnimationFactory
    RETURN NIL


CREATE CLASS NullAnimationFactory_NullAnimati_735d42108c INHERIT Animation
   MESSAGE initFields_NullAnimationFactory__8e406b6260 METHOD jm1()
   MESSAGE jinit_NullAnimationFactory_NullA_0ec3ba0e78 METHOD jm2()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS NullAnimationFactory_NullAnimati_735d42108c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullAnimationFactory_NullAnimati_735d42108c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullAnimationFactory_NullAnimati_735d42108c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullAnimationFactory_NullAnimati_735d42108c_jstatics
   RETURN Self

METHOD jm1() CLASS NullAnimationFactory_NullAnimati_735d42108c
   NullAnimationFactory_NullAnimati_735d42108c_jcls()
   RETURN Self

        
METHOD jm2() CLASS NullAnimationFactory_NullAnimati_735d42108c
            ::Animation:jinit_Animation_0(  )
            ::initFields_NullAnimationFactory__8e406b6260()
   RETURN Self

        
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS NullAnimationFactory_NullAnimati_735d42108c
        RETURN NIL



