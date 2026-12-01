// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS MESSAGES INHERIT JObject
   METHOD initFields_MESSAGES()
   METHOD jinit_MESSAGES_0()
ENDCLASS

CREATE CLASS MESSAGES_jstatics
   VAR f_CONTACTADMIN INIT e"Please contact the administrator."
   METHOD jclinit()
ENDCLASS

FUNCTION MESSAGES_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MESSAGES_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MESSAGES_jstatics
   RETURN Self

METHOD initFields_MESSAGES() CLASS MESSAGES
   MESSAGES_jcls()
   RETURN Self

    
METHOD jinit_MESSAGES_0() CLASS MESSAGES
   ::JObject:jinit_JObject_0()
   ::initFields_MESSAGES()
   RETURN Self



