// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS AppletUtil INHERIT JObject
   METHOD initFields_AppletUtil()
   METHOD jinit_AppletUtil_0()
ENDCLASS

CREATE CLASS AppletUtil_jstatics
   VAR f_applet INIT .F.
   METHOD jclinit()
   METHOD setApplet_0()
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

    
METHOD setApplet_0() CLASS AppletUtil_jstatics
        AppletUtil_jcls():f_applet := .T.
    RETURN NIL

    
METHOD isAppletLoader_1(l_anyType) CLASS AppletUtil_jstatics
        RETURN AppletUtil_jcls():f_applet



