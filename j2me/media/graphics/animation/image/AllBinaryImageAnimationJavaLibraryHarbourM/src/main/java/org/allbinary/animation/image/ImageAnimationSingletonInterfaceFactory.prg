// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageAnimationSingletonInterfaceFactory INHERIT SingletonAnimationInterfaceFactory
   MESSAGE initFields_ImageAnimationSinglet_9e54f4cd82 METHOD jm1()
   MESSAGE jinit_ImageAnimationSingletonInt_89724d3e1d METHOD jm2(l_animationInterface, l_width, l_height)
ENDCLASS

CREATE CLASS ImageAnimationSingletonInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageAnimationSingletonInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageAnimationSingletonInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageAnimationSingletonInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ImageAnimationSingletonInterfaceFactory
   ImageAnimationSingletonInterfaceFactory_jcls()
   RETURN Self

    
METHOD jm2(l_animationInterface, l_width, l_height) CLASS ImageAnimationSingletonInterfaceFactory
        ::SingletonAnimationInterfaceFactory:jinit_SingletonAnimationInterfaceFactory_1( ImageAnimation():jinit_ImageAnimation_2( AnimationFrameToImageUtil_jcls():getInstance_0():getInstanceWH_3( l_width, l_height, l_animationInterface ), AnimationBehavior_jcls():getInstance_0() ) )
        ::initFields_ImageAnimationSinglet_9e54f4cd82()
   RETURN Self



