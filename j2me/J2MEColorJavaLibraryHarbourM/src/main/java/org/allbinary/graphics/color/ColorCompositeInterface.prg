// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS ColorCompositeInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_ColorCompositeInterface_0()
   METHOD getBasicColorP_0()
ENDCLASS

CREATE CLASS ColorCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorCompositeInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ColorCompositeInterface
   RETURN " BasicColorCompositeSetterInterface " + ::JObject:jifaces()

METHOD jinit_ColorCompositeInterface_0() CLASS ColorCompositeInterface
   RETURN Self

    
METHOD getBasicColorP_0() CLASS ColorCompositeInterface
   Break( JR_AbstractMethod( "getBasicColorP" ) )
   RETURN NIL



