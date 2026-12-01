// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS CacheInterface INHERIT JObject
   METHOD jinit_CacheInterface_0()
   METHOD add_1(l_cacheableInterface)
   METHOD addArray_1(l_cacheableInterfaces)
   METHOD clear_0()
ENDCLASS

CREATE CLASS CacheInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CacheInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CacheInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CacheInterface_jstatics
   RETURN Self

METHOD jinit_CacheInterface_0() CLASS CacheInterface
   RETURN Self

    
METHOD add_1(l_cacheableInterface) CLASS CacheInterface
   Break( JR_AbstractMethod( "add" ) )
   RETURN NIL

    
METHOD addArray_1(l_cacheableInterfaces) CLASS CacheInterface
   Break( JR_AbstractMethod( "addArray" ) )
   RETURN NIL

    
METHOD clear_0() CLASS CacheInterface
   Break( JR_AbstractMethod( "clear" ) )
   RETURN NIL



