// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS SimultaneousCompoundRotationAnim_e53bd0cfcc INHERIT CompoundAnimationInterfaceFactory
   MESSAGE initFields_SimultaneousCompoundR_563fca9aa0 METHOD jm1()
   MESSAGE jinit_SimultaneousCompoundRotati_482add3b7a METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory)
   METHOD createArray_1(l_size)
   METHOD createAnimation_1(l_animationInterfaceArray)
ENDCLASS

CREATE CLASS SimultaneousCompoundRotationAnim_e53bd0cfcc_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimultaneousCompoundRotationAnim_e53bd0cfcc_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimultaneousCompoundRotationAnim_e53bd0cfcc_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimultaneousCompoundRotationAnim_e53bd0cfcc_jstatics
   RETURN Self

METHOD jm1() CLASS SimultaneousCompoundRotationAnim_e53bd0cfcc
   SimultaneousCompoundRotationAnim_e53bd0cfcc_jcls()
   RETURN Self

    
METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory) CLASS SimultaneousCompoundRotationAnim_e53bd0cfcc
        ::CompoundAnimationInterfaceFactory:jinit_CompoundAnimationInterfaceFactory_2( l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory )
        ::initFields_SimultaneousCompoundR_563fca9aa0()
        IF ( JR_Eq( l_animationBehaviorFactory, AnimationBehaviorFactory_jcls():getInstance_0() ) )
            ForcedLogUtil_jcls():log_2( e"Using default AnimationBehaviorFactory with IndexedAnimationFactory", Self )
        ENDIF
   RETURN Self

    
METHOD createArray_1(l_size) CLASS SimultaneousCompoundRotationAnim_e53bd0cfcc
        RETURN JR_NewArray( l_size, NIL )

    
METHOD createAnimation_1(l_animationInterfaceArray) CLASS SimultaneousCompoundRotationAnim_e53bd0cfcc
        RETURN SimultaneousCompoundRotationAnimation():jinit_SimultaneousCompoundRotati_fb39d05209( l_animationInterfaceArray, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )



