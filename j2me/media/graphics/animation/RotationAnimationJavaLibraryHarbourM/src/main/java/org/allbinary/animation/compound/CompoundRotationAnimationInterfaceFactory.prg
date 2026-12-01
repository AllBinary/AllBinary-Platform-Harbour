// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS CompoundRotationAnimationInterfaceFactory INHERIT CompoundAnimationInterfaceFactory
   MESSAGE initFields_CompoundRotationAnima_607968f15b METHOD jm1()
   MESSAGE jinit_CompoundRotationAnimationI_4fcbce11f5 METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory)
   METHOD createArray_1(l_size)
   METHOD createAnimation_1(l_animationInterfaceArray)
ENDCLASS

CREATE CLASS CompoundRotationAnimationInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompoundRotationAnimationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompoundRotationAnimationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompoundRotationAnimationInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CompoundRotationAnimationInterfaceFactory
   CompoundRotationAnimationInterfaceFactory_jcls()
   RETURN Self

    
METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory) CLASS CompoundRotationAnimationInterfaceFactory
        ::CompoundAnimationInterfaceFactory:jinit_CompoundAnimationInterfaceFactory_2( l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory )
        ::initFields_CompoundRotationAnima_607968f15b()
        IF ( JR_Eq( l_animationBehaviorFactory, AnimationBehaviorFactory_jcls():getInstance_0() ) )
            ForcedLogUtil_jcls():log_2( e"Using default AnimationBehaviorFactory with IndexedAnimationFactory", Self )
        ENDIF
   RETURN Self

    
METHOD createArray_1(l_size) CLASS CompoundRotationAnimationInterfaceFactory
        RETURN JR_NewArray( l_size, NIL )

    
METHOD createAnimation_1(l_animationInterfaceArray) CLASS CompoundRotationAnimationInterfaceFactory
        RETURN CompoundRotationAnimation():jinit_CompoundRotationAnimation_2( l_animationInterfaceArray, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )



