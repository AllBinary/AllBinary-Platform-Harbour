// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS SimultaneousCompoundIndexedAnima_d0a554e22f INHERIT CompoundAnimationInterfaceFactory
   MESSAGE initFields_SimultaneousCompoundI_ab004c6cdb METHOD jm1()
   MESSAGE jinit_SimultaneousCompoundIndexe_b687c62fc7 METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory)
   METHOD createArray_1(l_size)
   METHOD createAnimation_1(l_animationArray)
ENDCLASS

CREATE CLASS SimultaneousCompoundIndexedAnima_d0a554e22f_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimultaneousCompoundIndexedAnima_d0a554e22f_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimultaneousCompoundIndexedAnima_d0a554e22f_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimultaneousCompoundIndexedAnima_d0a554e22f_jstatics
   RETURN Self

METHOD jm1() CLASS SimultaneousCompoundIndexedAnima_d0a554e22f
   SimultaneousCompoundIndexedAnima_d0a554e22f_jcls()
   RETURN Self

    
METHOD jm2(l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory) CLASS SimultaneousCompoundIndexedAnima_d0a554e22f
        ::CompoundAnimationInterfaceFactory:jinit_CompoundAnimationInterfaceFactory_2( l_basicAnimationInterfaceFactory_22c2b1fd3f, l_animationBehaviorFactory )
        ::initFields_SimultaneousCompoundI_ab004c6cdb()
   RETURN Self

    
METHOD createArray_1(l_size) CLASS SimultaneousCompoundIndexedAnima_d0a554e22f
        RETURN JR_NewArray( l_size, NIL )

    
METHOD createAnimation_1(l_animationArray) CLASS SimultaneousCompoundIndexedAnima_d0a554e22f
        RETURN SimultaneousCompoundIndexedAnimation():jinit_SimultaneousCompoundIndexedAnimation_2( l_animationArray, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )



