// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS IdentifierInterface INHERIT JObject
   METHOD jinit_IdentifierInterface_0()
   METHOD getId_0()
ENDCLASS

CREATE CLASS IdentifierInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IdentifierInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IdentifierInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IdentifierInterface_jstatics
   RETURN Self

METHOD jinit_IdentifierInterface_0() CLASS IdentifierInterface
   RETURN Self

    
METHOD getId_0() CLASS IdentifierInterface
   Break( JR_AbstractMethod( "getId" ) )
   RETURN NIL



