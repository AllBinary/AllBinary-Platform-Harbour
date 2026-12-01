// Generated Code Do Not Modify
// package org.allbinary.logic.system.loader
#include "hbclass.ch"

CREATE CLASS WebappClassLoaderInfo INHERIT JObject
   METHOD initFields_WebappClassLoaderInfo()
   METHOD jinit_WebappClassLoaderInfo_0()
ENDCLASS

CREATE CLASS WebappClassLoaderInfo_jstatics
   VAR f_classLoader
   METHOD jclinit()
   METHOD setLoader_1(l_classLoader)
   METHOD getLoader_0()
ENDCLASS

FUNCTION WebappClassLoaderInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WebappClassLoaderInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WebappClassLoaderInfo_jstatics
    ::f_classLoader := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_WebappClassLoaderInfo() CLASS WebappClassLoaderInfo
   WebappClassLoaderInfo_jcls()
   RETURN Self

    
METHOD jinit_WebappClassLoaderInfo_0() CLASS WebappClassLoaderInfo
   ::JObject:jinit_JObject_0()
   ::initFields_WebappClassLoaderInfo()
   RETURN Self

    
METHOD setLoader_1(l_classLoader) CLASS WebappClassLoaderInfo_jstatics
        WebappClassLoaderInfo_jcls():f_classLoader := l_classLoader
    RETURN NIL

    
METHOD getLoader_0() CLASS WebappClassLoaderInfo_jstatics
        RETURN WebappClassLoaderInfo_jcls():f_classLoader



