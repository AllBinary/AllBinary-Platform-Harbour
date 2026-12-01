// Generated Code Do Not Modify
// package org.allbinary.logic.math.vector
#include "hbclass.ch"

CREATE CLASS MathVectorInterface INHERIT JObject
   METHOD jinit_MathVectorInterface_0()
   METHOD getDirection_0()
   METHOD getMagnitude_0()
   METHOD getResult_0()
ENDCLASS

CREATE CLASS MathVectorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MathVectorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MathVectorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MathVectorInterface_jstatics
   RETURN Self

METHOD jinit_MathVectorInterface_0() CLASS MathVectorInterface
   RETURN Self

    
METHOD getDirection_0() CLASS MathVectorInterface
   Break( JR_AbstractMethod( "getDirection" ) )
   RETURN NIL

    
METHOD getMagnitude_0() CLASS MathVectorInterface
   Break( JR_AbstractMethod( "getMagnitude" ) )
   RETURN NIL

    
METHOD getResult_0() CLASS MathVectorInterface
   Break( JR_AbstractMethod( "getResult" ) )
   RETURN NIL



