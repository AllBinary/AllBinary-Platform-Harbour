// Generated Code Do Not Modify
// package org.allbinary.game.resource
#include "hbclass.ch"

CREATE CLASS RectangleResourceFactoryInterface INHERIT JObject
   MESSAGE jinit_RectangleResourceFactoryInterface_0 METHOD jm1()
   METHOD getRectangle_1(l_resource)
   METHOD getRectangleArrayOfArrays_1(l_resource)
ENDCLASS

CREATE CLASS RectangleResourceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RectangleResourceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RectangleResourceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RectangleResourceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS RectangleResourceFactoryInterface
   RETURN Self

    
METHOD getRectangle_1(l_resource) CLASS RectangleResourceFactoryInterface
   Break( JR_AbstractMethod( "getRectangle" ) )
   RETURN NIL

    
METHOD getRectangleArrayOfArrays_1(l_resource) CLASS RectangleResourceFactoryInterface
   Break( JR_AbstractMethod( "getRectangleArrayOfArrays" ) )
   RETURN NIL



