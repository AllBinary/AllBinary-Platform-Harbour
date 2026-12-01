// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS CacheableInterface INHERIT JObject
   METHOD jinit_CacheableInterface_0()
   METHOD getKey_0()
ENDCLASS

CREATE CLASS CacheableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CacheableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CacheableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CacheableInterface_jstatics
   RETURN Self

METHOD jinit_CacheableInterface_0() CLASS CacheableInterface
   RETURN Self

    
METHOD getKey_0() CLASS CacheableInterface
   Break( JR_AbstractMethod( "getKey" ) )
   RETURN NIL



