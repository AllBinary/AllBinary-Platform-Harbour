// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS CacheableInterfaceFactoryInterface INHERIT JObject
   MESSAGE jinit_CacheableInterfaceFactoryInterface_0 METHOD jm1()
   METHOD getInstance_1(l_key)
ENDCLASS

CREATE CLASS CacheableInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CacheableInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CacheableInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CacheableInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS CacheableInterfaceFactoryInterface
   RETURN Self

    
METHOD getInstance_1(l_key) CLASS CacheableInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



