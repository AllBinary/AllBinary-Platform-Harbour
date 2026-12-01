// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request.session
#include "hbclass.ch"

CREATE CLASS WeblisketSessionData INHERIT JObject
   METHOD initFields_WeblisketSessionData()
   METHOD jinit_WeblisketSessionData_0()
ENDCLASS

CREATE CLASS WeblisketSessionData_jstatics
   VAR f_INVALIDATESESSION INIT e"SESSION_INVALIDATE_SESSION"
   VAR f_ATTEMPTS INIT e"SESSION_ATTEMPTS"
   VAR f_TIMEOUT INIT e"SESSION_TIMEOUT"
   VAR f_REMOVABLEUSERNAME INIT e"SESSION_REMOVABLE_USER_NAME"
   VAR f_REMOVABLEPASSWORD INIT e"SESSION_REMOVABLE_PASSWORD"
   VAR f_REMOVABLENEWPASSWORD INIT e"SESSION_REMOVABLE_NEW_PASSWORD"
   VAR f_REMOVABLEREENTERNEWPASSWORD INIT e"SESSION_REMOVABLE_REENTER_NEW_PASSWORD"
   VAR f_AUTHENTICATED INIT e"SESSION_AUTHENTICATED"
   METHOD jclinit()
ENDCLASS

FUNCTION WeblisketSessionData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WeblisketSessionData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WeblisketSessionData_jstatics
   RETURN Self

METHOD initFields_WeblisketSessionData() CLASS WeblisketSessionData
   WeblisketSessionData_jcls()
   RETURN Self

    
METHOD jinit_WeblisketSessionData_0() CLASS WeblisketSessionData
   ::JObject:jinit_JObject_0()
   ::initFields_WeblisketSessionData()
   RETURN Self



