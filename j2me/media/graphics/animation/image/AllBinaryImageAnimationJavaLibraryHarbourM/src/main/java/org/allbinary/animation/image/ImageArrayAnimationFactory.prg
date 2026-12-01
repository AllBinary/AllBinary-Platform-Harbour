// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageArrayAnimationFactory INHERIT JObject
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   VAR f_imageArray
   VAR f_animationBehaviorFactory
   MESSAGE initFields_ImageArrayAnimationFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_ImageArrayAnimationFactory_4(l_imageArray, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS ImageArrayAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageArrayAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArrayAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArrayAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ImageArrayAnimationFactory
   ImageArrayAnimationFactory_jcls()
    ::f_dx := 0
    ::f_dy := 0
   RETURN Self

METHOD jifaces() CLASS ImageArrayAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_ImageArrayAnimationFactory_4(l_imageArray, l_dx, l_dy, l_animationBehaviorFactory) CLASS ImageArrayAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ImageArrayAnimationFactory()
        Self:f_imageArray := l_imageArray
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
        Self:f_dx := l_dx
        Self:f_dy := l_dy
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS ImageArrayAnimationFactory
        IF ( ( Self:f_dx != 0 ) .OR. ( Self:f_dy != 0 ) )
            RETURN AdjustedImageArrayAnimation():jinit_AdjustedImageArrayAnimation_4( Self:f_imageArray, Self:f_dx, Self:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN ImageArrayAnimation():jinit_ImageArrayAnimation_2( Self:f_imageArray, AnimationBehavior_jcls():getInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD setInitialScale_1(l_scaleProperties) CLASS ImageArrayAnimationFactory
    RETURN NIL



