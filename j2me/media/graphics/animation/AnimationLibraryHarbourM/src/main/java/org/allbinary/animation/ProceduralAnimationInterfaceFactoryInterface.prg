// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS ProceduralAnimationInterfaceFactoryInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ProceduralAnimationInterfa_a3250a1d3c METHOD jm1()
   MESSAGE getInstanceAnimation_1 METHOD jm2(l_animationInterface)
ENDCLASS

CREATE CLASS ProceduralAnimationInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProceduralAnimationInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProceduralAnimationInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProceduralAnimationInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ProceduralAnimationInterfaceFactoryInterface
   RETURN " BasicAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ProceduralAnimationInterfaceFactoryInterface
   RETURN Self

    
METHOD jm2(l_animationInterface) CLASS ProceduralAnimationInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getInstanceAnimation" ) )
   RETURN NIL



