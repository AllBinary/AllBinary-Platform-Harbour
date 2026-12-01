// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS RotationAnimationInterfaceCompositeInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_RotationAnimationInterface_01f4996e60 METHOD jm1()
   MESSAGE getRotationAnimationInterface_0 METHOD jm2()
   METHOD setFrame_1(l_index)
ENDCLASS

CREATE CLASS RotationAnimationInterfaceCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationAnimationInterfaceCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationAnimationInterfaceCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationAnimationInterfaceCompositeInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS RotationAnimationInterfaceCompositeInterface
   RETURN " IndexedAnimationInterfaceCompositeInterface " + ::JObject:jifaces()

METHOD jm1() CLASS RotationAnimationInterfaceCompositeInterface
   RETURN Self

    
METHOD jm2() CLASS RotationAnimationInterfaceCompositeInterface
   Break( JR_AbstractMethod( "getRotationAnimationInterface" ) )
   RETURN NIL

    
METHOD setFrame_1(l_index) CLASS RotationAnimationInterfaceCompositeInterface
   Break( JR_AbstractMethod( "setFrame" ) )
   RETURN NIL



