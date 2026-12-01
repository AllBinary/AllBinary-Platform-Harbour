// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS NoCacheableFactory INHERIT JObject
   METHOD initFields_NoCacheableFactory()
   METHOD jifaces()
   METHOD jinit_NoCacheableFactory_0()
   METHOD getInstance_1(l_key)
ENDCLASS

CREATE CLASS NoCacheableFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoCacheableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoCacheableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoCacheableFactory_jstatics
   RETURN Self

METHOD initFields_NoCacheableFactory() CLASS NoCacheableFactory
   NoCacheableFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS NoCacheableFactory
   RETURN " CacheableInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_NoCacheableFactory_0() CLASS NoCacheableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NoCacheableFactory()
   RETURN Self

    
METHOD getInstance_1(l_key) CLASS NoCacheableFactory
        Break( JR_Throwable( Exception():jinit_Exception_1( e"This Factory Does Not" ) ) )



