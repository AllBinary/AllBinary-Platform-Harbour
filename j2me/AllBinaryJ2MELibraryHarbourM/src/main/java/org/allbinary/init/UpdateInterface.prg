// Generated Code Do Not Modify
// package org.allbinary.init
#include "hbclass.ch"

CREATE CLASS UpdateInterface INHERIT JObject
   METHOD jinit_UpdateInterface_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS UpdateInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateInterface_jstatics
   RETURN Self

METHOD jinit_UpdateInterface_0() CLASS UpdateInterface
   RETURN Self

    
METHOD update_0() CLASS UpdateInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



