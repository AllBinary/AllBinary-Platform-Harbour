// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS RequestMapInterface INHERIT JObject
   METHOD jinit_RequestMapInterface_0()
   METHOD getRequestHashMap_0()
ENDCLASS

CREATE CLASS RequestMapInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RequestMapInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RequestMapInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RequestMapInterface_jstatics
   RETURN Self

METHOD jinit_RequestMapInterface_0() CLASS RequestMapInterface
   RETURN Self

    
METHOD getRequestHashMap_0() CLASS RequestMapInterface
   Break( JR_AbstractMethod( "getRequestHashMap" ) )
   RETURN NIL



