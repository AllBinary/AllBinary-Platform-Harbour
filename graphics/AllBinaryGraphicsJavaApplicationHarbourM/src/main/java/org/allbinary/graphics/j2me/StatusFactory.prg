// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me
#include "hbclass.ch"

CREATE CLASS StatusFactory INHERIT JObject
   VAR f_logUtil
   VAR f_SETSTATUS
   VAR f_STATUS_LABEL
   METHOD initFields_StatusFactory()
   METHOD jinit_StatusFactory_0()
   METHOD setStatusNoLog_1(l_status)
   METHOD setStatus_1(l_status)
ENDCLASS

CREATE CLASS StatusFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StatusFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StatusFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StatusFactory_jstatics
    ::f_instance := StatusFactory():jinit_StatusFactory_0()
   RETURN Self

METHOD initFields_StatusFactory() CLASS StatusFactory
   StatusFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_SETSTATUS := e"setStatus"
    ::f_STATUS_LABEL := e"Status: "
   RETURN Self

METHOD jinit_StatusFactory_0() CLASS StatusFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StatusFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS StatusFactory_jstatics
        RETURN StatusFactory_jcls():f_instance

    
METHOD setStatusNoLog_1(l_status) CLASS StatusFactory
        MyFrame_jcls():f_statusJLabel:setText_1( l_status )
    RETURN NIL

    
METHOD setStatus_1(l_status) CLASS StatusFactory
        ::setStatusNoLog_1( l_status )
        Self:f_logUtil:putF_3( ( Self:f_STATUS_LABEL + l_status ), Self, Self:f_SETSTATUS )
    RETURN NIL



