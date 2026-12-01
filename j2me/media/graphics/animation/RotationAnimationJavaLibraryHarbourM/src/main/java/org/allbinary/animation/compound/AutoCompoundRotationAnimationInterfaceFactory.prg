// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS AutoCompoundRotationAnimationInt_dd3e0af618 INHERIT CompoundAnimationInterfaceFactory
   MESSAGE initFields_AutoCompoundRotationA_555c16d4ec METHOD jm1()
   MESSAGE jinit_AutoCompoundRotationAnimat_6ee7ab29c6 METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory)
   METHOD createArray_1(l_size)
   METHOD createAnimation_1(l_animationInterfaceArray)
ENDCLASS

CREATE CLASS AutoCompoundRotationAnimationInt_dd3e0af618_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AutoCompoundRotationAnimationInt_dd3e0af618_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AutoCompoundRotationAnimationInt_dd3e0af618_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AutoCompoundRotationAnimationInt_dd3e0af618_jstatics
   RETURN Self

METHOD jm1() CLASS AutoCompoundRotationAnimationInt_dd3e0af618
   AutoCompoundRotationAnimationInt_dd3e0af618_jcls()
   RETURN Self

    
METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory) CLASS AutoCompoundRotationAnimationInt_dd3e0af618
        ::CompoundAnimationInterfaceFactory:jinit_CompoundAnimationInterfaceFactory_2( l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory )
        ::initFields_AutoCompoundRotationA_555c16d4ec()
   RETURN Self

    
METHOD createArray_1(l_size) CLASS AutoCompoundRotationAnimationInt_dd3e0af618
        RETURN JR_NewArray( l_size, NIL )

    
METHOD createAnimation_1(l_animationInterfaceArray) CLASS AutoCompoundRotationAnimationInt_dd3e0af618
        RETURN AutoCompoundRotationAnimation():jinit_AutoCompoundRotationAnimation_2( l_animationInterfaceArray, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )



