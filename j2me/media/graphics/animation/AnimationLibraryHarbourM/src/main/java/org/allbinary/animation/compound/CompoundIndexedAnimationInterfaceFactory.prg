// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS CompoundIndexedAnimationInterfaceFactory INHERIT CompoundAnimationInterfaceFactory
   MESSAGE initFields_CompoundIndexedAnimat_8a4c7ad2c0 METHOD jm1()
   MESSAGE jinit_CompoundIndexedAnimationIn_8d7c731dec METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory)
   METHOD createArray_1(l_size)
   METHOD createAnimation_1(l_animationArray)
ENDCLASS

CREATE CLASS CompoundIndexedAnimationInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompoundIndexedAnimationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompoundIndexedAnimationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompoundIndexedAnimationInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CompoundIndexedAnimationInterfaceFactory
   CompoundIndexedAnimationInterfaceFactory_jcls()
   RETURN Self

    
METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory) CLASS CompoundIndexedAnimationInterfaceFactory
        ::CompoundAnimationInterfaceFactory:jinit_CompoundAnimationInterfaceFactory_2( l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory )
        ::initFields_CompoundIndexedAnimat_8a4c7ad2c0()
   RETURN Self

    
METHOD createArray_1(l_size) CLASS CompoundIndexedAnimationInterfaceFactory
        RETURN JR_NewArray( l_size, NIL )

    
METHOD createAnimation_1(l_animationArray) CLASS CompoundIndexedAnimationInterfaceFactory
        RETURN CompoundIndexedAnimation():jinit_CompoundIndexedAnimation_2( l_animationArray, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )



