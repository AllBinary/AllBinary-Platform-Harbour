// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS AnimationInterfaceCompositeInterface INHERIT JObject
   MESSAGE jinit_AnimationInterfaceCompositeInterface_0 METHOD jm1()
   METHOD getAnimationInterface_0()
ENDCLASS

CREATE CLASS AnimationInterfaceCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnimationInterfaceCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationInterfaceCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationInterfaceCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AnimationInterfaceCompositeInterface
   RETURN Self

    
METHOD getAnimationInterface_0() CLASS AnimationInterfaceCompositeInterface
   Break( JR_AbstractMethod( "getAnimationInterface" ) )
   RETURN NIL



