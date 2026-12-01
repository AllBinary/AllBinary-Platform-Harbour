// Generated Code Do Not Modify
// package org.allbinary.content
#include "hbclass.ch"

CREATE CLASS CommandUriAction INHERIT JObject
   VAR f_logUtil
   METHOD initFields_CommandUriAction()
   METHOD jinit_CommandUriAction_0()
   METHOD add_2(l_command, l_url)
   METHOD process_1(l_command)
ENDCLASS

CREATE CLASS CommandUriAction_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CommandUriAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommandUriAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommandUriAction_jstatics
    ::f_instance := CommandUriAction():jinit_CommandUriAction_0()
   RETURN Self

METHOD initFields_CommandUriAction() CLASS CommandUriAction
   CommandUriAction_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_CommandUriAction_0() CLASS CommandUriAction
   ::JObject:jinit_JObject_0()
   ::initFields_CommandUriAction()
   RETURN Self

    
METHOD getInstance_0() CLASS CommandUriAction_jstatics
        RETURN CommandUriAction_jcls():f_instance

    
METHOD add_2(l_command, l_url) CLASS CommandUriAction
    RETURN NIL

    
METHOD process_1(l_command) CLASS CommandUriAction
    RETURN NIL



