// Generated Code Do Not Modify
// package org.allbinary.vector
#include "hbclass.ch"

CREATE CLASS VectorInterface INHERIT JObject
   METHOD jinit_VectorInterface_0()
   METHOD getPoints_1(l_frame)
   METHOD setPoints_1(l_currentPoints)
ENDCLASS

CREATE CLASS VectorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorInterface_jstatics
   RETURN Self

METHOD jinit_VectorInterface_0() CLASS VectorInterface
   RETURN Self

    
METHOD getPoints_1(l_frame) CLASS VectorInterface
   Break( JR_AbstractMethod( "getPoints" ) )
   RETURN NIL

    
METHOD setPoints_1(l_currentPoints) CLASS VectorInterface
   Break( JR_AbstractMethod( "setPoints" ) )
   RETURN NIL



