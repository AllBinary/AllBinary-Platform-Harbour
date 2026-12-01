// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageArraySingletonAnimationInterfaceFactory INHERIT SingletonAnimationInterfaceFactory
   MESSAGE initFields_ImageArraySingletonAn_0d3e6758f9 METHOD jm1()
   MESSAGE jinit_ImageArraySingletonAnimati_963b709564 METHOD jm2(l_imageArray)
ENDCLASS

CREATE CLASS ImageArraySingletonAnimationInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageArraySingletonAnimationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArraySingletonAnimationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArraySingletonAnimationInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ImageArraySingletonAnimationInterfaceFactory
   ImageArraySingletonAnimationInterfaceFactory_jcls()
   RETURN Self

    
METHOD jm2(l_imageArray) CLASS ImageArraySingletonAnimationInterfaceFactory
        ::SingletonAnimationInterfaceFactory:jinit_SingletonAnimationInterfaceFactory_1( ImageArrayAnimation():jinit_ImageArrayAnimation_2( l_imageArray, AnimationBehavior_jcls():getInstance_0() ) )
        ::initFields_ImageArraySingletonAn_0d3e6758f9()
   RETURN Self



