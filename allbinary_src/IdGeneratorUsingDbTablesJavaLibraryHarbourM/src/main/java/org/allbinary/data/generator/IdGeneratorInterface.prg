// Generated Code Do Not Modify
// package org.allbinary.data.generator
#include "hbclass.ch"

CREATE CLASS IdGeneratorInterface INHERIT JObject
   METHOD jinit_IdGeneratorInterface_0()
   METHOD getNext_0()
ENDCLASS

CREATE CLASS IdGeneratorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IdGeneratorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IdGeneratorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IdGeneratorInterface_jstatics
   RETURN Self

METHOD jinit_IdGeneratorInterface_0() CLASS IdGeneratorInterface
   RETURN Self

    
METHOD getNext_0() CLASS IdGeneratorInterface
   Break( JR_AbstractMethod( "getNext" ) )
   RETURN NIL



