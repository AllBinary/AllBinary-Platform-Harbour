// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS PointsInterface INHERIT JObject
   METHOD jinit_PointsInterface_0()
   METHOD getPoints_0()
   METHOD addPoints_1(l_vector)
ENDCLASS

CREATE CLASS PointsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PointsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointsInterface_jstatics
   RETURN Self

METHOD jinit_PointsInterface_0() CLASS PointsInterface
   RETURN Self

    
METHOD getPoints_0() CLASS PointsInterface
   Break( JR_AbstractMethod( "getPoints" ) )
   RETURN NIL

    
METHOD addPoints_1(l_vector) CLASS PointsInterface
   Break( JR_AbstractMethod( "addPoints" ) )
   RETURN NIL



