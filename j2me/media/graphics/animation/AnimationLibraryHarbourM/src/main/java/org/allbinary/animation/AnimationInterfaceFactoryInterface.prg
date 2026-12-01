// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS AnimationInterfaceFactoryInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_AnimationInterfaceFactoryInterface_0 METHOD jm1()
   METHOD getInstance_1(l_instanceId)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS AnimationInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnimationInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AnimationInterfaceFactoryInterface
   RETURN " BasicAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm1() CLASS AnimationInterfaceFactoryInterface
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS AnimationInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD setInitialScale_1(l_scaleProperties) CLASS AnimationInterfaceFactoryInterface
   Break( JR_AbstractMethod( "setInitialScale" ) )
   RETURN NIL



