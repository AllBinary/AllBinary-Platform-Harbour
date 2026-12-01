// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorAnimationFactoryInterface INHERIT JObject
   MESSAGE jinit_VectorAnimationFactoryInterface_0 METHOD jm1()
   METHOD getInstance_2(l_points, l_basicColor)
ENDCLASS

CREATE CLASS VectorAnimationFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorAnimationFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorAnimationFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorAnimationFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS VectorAnimationFactoryInterface
   RETURN Self

    
METHOD getInstance_2(l_points, l_basicColor) CLASS VectorAnimationFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



