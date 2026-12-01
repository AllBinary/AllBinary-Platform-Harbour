// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS PointsCompositeInterface INHERIT JObject
   METHOD jinit_PointsCompositeInterface_0()
   METHOD getPointsInterface_0()
ENDCLASS

CREATE CLASS PointsCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PointsCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointsCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointsCompositeInterface_jstatics
   RETURN Self

METHOD jinit_PointsCompositeInterface_0() CLASS PointsCompositeInterface
   RETURN Self

    
METHOD getPointsInterface_0() CLASS PointsCompositeInterface
   Break( JR_AbstractMethod( "getPointsInterface" ) )
   RETURN NIL



