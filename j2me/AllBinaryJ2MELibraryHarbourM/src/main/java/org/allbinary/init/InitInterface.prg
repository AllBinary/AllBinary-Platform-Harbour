// Generated Code Do Not Modify
// package org.allbinary.init
#include "hbclass.ch"

CREATE CLASS InitInterface INHERIT JObject
   METHOD jinit_InitInterface_0()
   METHOD init_0()
ENDCLASS

CREATE CLASS InitInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitInterface_jstatics
   RETURN Self

METHOD jinit_InitInterface_0() CLASS InitInterface
   RETURN Self

    
METHOD init_0() CLASS InitInterface
   Break( JR_AbstractMethod( "init" ) )
   RETURN NIL



