// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS AbeHttpRequestInfoData INHERIT JObject
   VAR f_HTTP_USER_AGENT
   VAR f_REMOTE_ADDRESS
   VAR f_REMOTE_HOST
   VAR f_REMOTE_HOST_BY_ADDRESS
   VAR f_REMOTE_PORT
   VAR f_REQUEST_FILE_PATH
   METHOD initFields_AbeHttpRequestInfoData()
   METHOD jinit_AbeHttpRequestInfoData_0()
ENDCLASS

CREATE CLASS AbeHttpRequestInfoData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbeHttpRequestInfoData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeHttpRequestInfoData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeHttpRequestInfoData_jstatics
    ::f_instance := AbeHttpRequestInfoData():jinit_AbeHttpRequestInfoData_0()
   RETURN Self

METHOD initFields_AbeHttpRequestInfoData() CLASS AbeHttpRequestInfoData
   AbeHttpRequestInfoData_jcls()
    ::f_HTTP_USER_AGENT := e"HTTP_USER_AGENT"
    ::f_REMOTE_ADDRESS := e"REMOTE_ADDRESS"
    ::f_REMOTE_HOST := e"REMOTE_HOST"
    ::f_REMOTE_HOST_BY_ADDRESS := e"REMOTE_HOST_BY_ADDRESS"
    ::f_REMOTE_PORT := e"REMOTE_PORT"
    ::f_REQUEST_FILE_PATH := e"REQUEST_FILE_PATH"
   RETURN Self

    
METHOD getInstance_0() CLASS AbeHttpRequestInfoData_jstatics
        RETURN AbeHttpRequestInfoData_jcls():f_instance

    
METHOD jinit_AbeHttpRequestInfoData_0() CLASS AbeHttpRequestInfoData
   ::JObject:jinit_JObject_0()
   ::initFields_AbeHttpRequestInfoData()
   RETURN Self



