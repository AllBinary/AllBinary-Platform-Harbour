// Generated Code Do Not Modify
// package org.allbinary.logic.util.visitor
#include "hbclass.ch"

CREATE CLASS VisitorInterface INHERIT JObject
   METHOD jinit_VisitorInterface_0()
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS VisitorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VisitorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VisitorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VisitorInterface_jstatics
   RETURN Self

METHOD jinit_VisitorInterface_0() CLASS VisitorInterface
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS VisitorInterface
   Break( JR_AbstractMethod( "visit" ) )
   RETURN NIL



