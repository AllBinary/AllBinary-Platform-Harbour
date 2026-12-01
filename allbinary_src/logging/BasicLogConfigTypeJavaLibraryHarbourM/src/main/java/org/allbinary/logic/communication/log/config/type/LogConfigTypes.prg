// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config.type
#include "hbclass.ch"

CREATE CLASS LogConfigTypes INHERIT JObject
   METHOD initFields_LogConfigTypes()
   METHOD jinit_LogConfigTypes_0()
ENDCLASS

CREATE CLASS LogConfigTypes_jstatics
   VAR f_LOGGING
   METHOD jclinit()
ENDCLASS

FUNCTION LogConfigTypes_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogConfigTypes_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogConfigTypes_jstatics
    ::f_LOGGING := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD initFields_LogConfigTypes() CLASS LogConfigTypes
   LogConfigTypes_jcls()
   RETURN Self

    
METHOD jinit_LogConfigTypes_0() CLASS LogConfigTypes
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfigTypes()
   RETURN Self



