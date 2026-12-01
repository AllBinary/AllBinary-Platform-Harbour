// Generated Code Do Not Modify
// package org.allbinary.animation.resource
#include "hbclass.ch"

CREATE CLASS ResourceAnimationInterfaceFactoryInterface INHERIT JObject
   MESSAGE jinit_ResourceAnimationInterface_1fac4447cd METHOD jm1()
   MESSAGE getBasicAnimationInterfaceFactoryInstance_1 METHOD jm2(l_resource)
ENDCLASS

CREATE CLASS ResourceAnimationInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResourceAnimationInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResourceAnimationInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResourceAnimationInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ResourceAnimationInterfaceFactoryInterface
   RETURN Self

    
METHOD jm2(l_resource) CLASS ResourceAnimationInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getBasicAnimationInterfaceFactoryInstance" ) )
   RETURN NIL



