// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp
#include "hbclass.ch"

CREATE CLASS EmailData INHERIT JObject
   METHOD initFields_EmailData()
   METHOD jinit_EmailData_0()
ENDCLASS

CREATE CLASS EmailData_jstatics
   VAR f_SERVER INIT e"EMAIL_SERVER"
   VAR f_NAME INIT e"EMAIL_NAME"
   VAR f_FROM INIT e"EMAIL_FROM"
   VAR f_TO INIT e"EMAIL_TO"
   VAR f_CC INIT e"EMAIL_CC"
   VAR f_BCC INIT e"EMAIL_BCC"
   VAR f_SUBJECT INIT e"EMAIL_SUBJECT"
   VAR f_CONTENT INIT e"EMAIL_CONTENT"
   METHOD jclinit()
ENDCLASS

FUNCTION EmailData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailData_jstatics
   RETURN Self

METHOD initFields_EmailData() CLASS EmailData
   EmailData_jcls()
   RETURN Self

    
METHOD jinit_EmailData_0() CLASS EmailData
   ::JObject:jinit_JObject_0()
   ::initFields_EmailData()
   RETURN Self



