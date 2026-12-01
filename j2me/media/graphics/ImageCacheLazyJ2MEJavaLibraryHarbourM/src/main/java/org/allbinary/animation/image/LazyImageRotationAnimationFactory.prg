// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS LazyImageRotationAnimationFactory INHERIT JObject
   VAR f_layoutIndex INIT 0
   VAR f_animationInterfaceFactoryInterface
   VAR f_scaleProperties
   MESSAGE initFields_LazyImageRotationAnimationFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_LazyImageRotationAnimationFactory_3 METHOD jm2(l_layoutIndex, l_associatedLazyAnimationId, l_animationInterfaceFactoryInterface)
   METHOD getInstance_1(l_instanceId)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS LazyImageRotationAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LazyImageRotationAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LazyImageRotationAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LazyImageRotationAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS LazyImageRotationAnimationFactory
   LazyImageRotationAnimationFactory_jcls()
    ::f_scaleProperties := ScaleProperties_jcls():f_instance
   RETURN Self

METHOD jifaces() CLASS LazyImageRotationAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_layoutIndex, l_associatedLazyAnimationId, l_animationInterfaceFactoryInterface) CLASS LazyImageRotationAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LazyImageRotationAnimationFactory()
        Self:f_layoutIndex := l_layoutIndex
        Self:f_animationInterfaceFactoryInterface := l_animationInterfaceFactoryInterface
        ImageCacheFactory_jcls():getInstance_0():f_hasAnyLazyAnimationFactories := .T.
        IF ( JR_Eq( Self:f_animationInterfaceFactoryInterface:f_animationBehaviorFactory, AnimationBehaviorFactory_jcls():getInstance_0() ) )
            ForcedLogUtil_jcls():log_2( e"Using default AnimationBehaviorFactory with IndexedAnimationFactory", Self )
        ENDIF
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS LazyImageRotationAnimationFactory
        IF Self:f_animationInterfaceFactoryInterface:getImage_0():isReady_0()
            Self:f_animationInterfaceFactoryInterface:setInitialScale_1( Self:f_scaleProperties )
            RETURN Self:f_animationInterfaceFactoryInterface:getInstance_1( l_instanceId )
        ELSE
            RETURN LazyImageRotationAnimation():jinit_LazyImageRotationAnimation_5( Self:f_layoutIndex, l_instanceId, Self:f_scaleProperties, Self:f_animationInterfaceFactoryInterface, Self:f_animationInterfaceFactoryInterface:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD setInitialScale_1(l_scaleProperties) CLASS LazyImageRotationAnimationFactory
        Self:f_scaleProperties := l_scaleProperties
    RETURN NIL



