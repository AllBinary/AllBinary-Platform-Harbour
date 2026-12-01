// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS AutomaticCacheInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_AutomaticCacheInterface_0()
   METHOD get_1(l_key)
ENDCLASS

CREATE CLASS AutomaticCacheInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AutomaticCacheInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AutomaticCacheInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AutomaticCacheInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AutomaticCacheInterface
   RETURN " CacheInterface " + ::JObject:jifaces()

METHOD jinit_AutomaticCacheInterface_0() CLASS AutomaticCacheInterface
   RETURN Self

    
METHOD get_1(l_key) CLASS AutomaticCacheInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL



