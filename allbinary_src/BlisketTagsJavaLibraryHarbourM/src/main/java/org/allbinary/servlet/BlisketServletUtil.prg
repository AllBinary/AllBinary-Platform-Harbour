// Generated Code Do Not Modify
// package org.allbinary.servlet
#include "hbclass.ch"

CREATE CLASS BlisketServletUtil INHERIT JObject
   METHOD initFields_BlisketServletUtil()
   METHOD jinit_BlisketServletUtil_0()
   METHOD init_1(l_request)
ENDCLASS

CREATE CLASS BlisketServletUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BlisketServletUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BlisketServletUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BlisketServletUtil_jstatics
    ::f_instance := BlisketServletUtil():jinit_BlisketServletUtil_0()
   RETURN Self

METHOD initFields_BlisketServletUtil() CLASS BlisketServletUtil
   BlisketServletUtil_jcls()
   RETURN Self

METHOD jinit_BlisketServletUtil_0() CLASS BlisketServletUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BlisketServletUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS BlisketServletUtil_jstatics
        RETURN BlisketServletUtil_jcls():f_instance

    
METHOD init_1(l_request) CLASS BlisketServletUtil
   LOCAL l_urlGlobals
        l_urlGlobals := AppUrlGlobals():jinit_AppUrlGlobals_0()
        l_urlGlobals:setWebappPath_1( l_request:getServletContext_0():getRealPath_1( AbPathData_jcls():getInstance_0():f_SEPARATOR ) )
        URLGLOBALS_jcls():init_1( l_urlGlobals )
        WebappClassLoaderInfo_jcls():setLoader_1( JR_GetClass( Self ):getClassLoader_0() )
    RETURN NIL



