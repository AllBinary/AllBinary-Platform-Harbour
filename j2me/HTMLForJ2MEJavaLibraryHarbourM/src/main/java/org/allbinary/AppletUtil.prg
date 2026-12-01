// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS AppletUtil INHERIT JObject
   METHOD initFields_AppletUtil()
   METHOD jinit_AppletUtil_0()
ENDCLASS

CREATE CLASS AppletUtil_jstatics
   METHOD jclinit()
   METHOD isAppletLoader_1(l_anyType)
ENDCLASS

FUNCTION AppletUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AppletUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AppletUtil_jstatics
   RETURN Self

METHOD initFields_AppletUtil() CLASS AppletUtil
   AppletUtil_jcls()
   RETURN Self

    
METHOD jinit_AppletUtil_0() CLASS AppletUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AppletUtil()
   RETURN Self

    
METHOD isAppletLoader_1(l_anyType) CLASS AppletUtil_jstatics
        RETURN .F.



