// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS BasicAnimationInterfaceFactoryInterface INHERIT JObject
   MESSAGE jinit_BasicAnimationInterfaceFac_e64ce0b759 METHOD jm1()
ENDCLASS

CREATE CLASS BasicAnimationInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicAnimationInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicAnimationInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicAnimationInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS BasicAnimationInterfaceFactoryInterface
   RETURN Self



