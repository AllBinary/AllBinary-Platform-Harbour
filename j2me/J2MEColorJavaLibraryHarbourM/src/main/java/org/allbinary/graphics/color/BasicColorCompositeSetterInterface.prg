// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS BasicColorCompositeSetterInterface INHERIT JObject
   MESSAGE jinit_BasicColorCompositeSetterInterface_0 METHOD jm1()
   METHOD setBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS BasicColorCompositeSetterInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicColorCompositeSetterInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicColorCompositeSetterInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicColorCompositeSetterInterface_jstatics
   RETURN Self

METHOD jm1() CLASS BasicColorCompositeSetterInterface
   RETURN Self

    
METHOD setBasicColorP_1(l_basicColor) CLASS BasicColorCompositeSetterInterface
   Break( JR_AbstractMethod( "setBasicColorP" ) )
   RETURN NIL



