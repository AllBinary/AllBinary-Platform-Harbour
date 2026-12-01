// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS PoolInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_PoolInterface_0()
   METHOD remove_1(l_key)
ENDCLASS

CREATE CLASS PoolInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PoolInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PoolInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PoolInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PoolInterface
   RETURN " CacheInterface " + ::JObject:jifaces()

METHOD jinit_PoolInterface_0() CLASS PoolInterface
   RETURN Self

    
METHOD remove_1(l_key) CLASS PoolInterface
   Break( JR_AbstractMethod( "remove" ) )
   RETURN NIL



