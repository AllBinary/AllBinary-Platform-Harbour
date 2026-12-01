// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS NamedInterface INHERIT JObject
   METHOD jinit_NamedInterface_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS NamedInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NamedInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NamedInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NamedInterface_jstatics
   RETURN Self

METHOD jinit_NamedInterface_0() CLASS NamedInterface
   RETURN Self

    
METHOD getName_0() CLASS NamedInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL



