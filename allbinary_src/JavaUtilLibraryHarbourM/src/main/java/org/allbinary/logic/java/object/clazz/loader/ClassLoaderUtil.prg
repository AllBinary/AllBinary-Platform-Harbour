// Generated Code Do Not Modify
// package org.allbinary.logic.java.anyType.clazz.loader
#include "hbclass.ch"

CREATE CLASS ClassLoaderUtil INHERIT JObject
   METHOD initFields_ClassLoaderUtil()
   METHOD jinit_ClassLoaderUtil_0()
ENDCLASS

CREATE CLASS ClassLoaderUtil_jstatics
   METHOD jclinit()
   METHOD getName_1(l_anyType)
ENDCLASS

FUNCTION ClassLoaderUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ClassLoaderUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ClassLoaderUtil_jstatics
   RETURN Self

METHOD initFields_ClassLoaderUtil() CLASS ClassLoaderUtil
   ClassLoaderUtil_jcls()
   RETURN Self

    
METHOD jinit_ClassLoaderUtil_0() CLASS ClassLoaderUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ClassLoaderUtil()
   RETURN Self

    
METHOD getName_1(l_anyType) CLASS ClassLoaderUtil_jstatics
   LOCAL l_classLoader
        l_classLoader := JR_GetClass( l_anyType ):getClassLoader_0()
        IF ( l_classLoader != NIL )
            RETURN ( e"ClassLoader: " + JR_GetClass( l_classLoader ):getName_0() )
        ENDIF
        Break( JR_Throwable( Exception():jinit_Exception_1( e"Unable to get ClassLoader" ) ) )



