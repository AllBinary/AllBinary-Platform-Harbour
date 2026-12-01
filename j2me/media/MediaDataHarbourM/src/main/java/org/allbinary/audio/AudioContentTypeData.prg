// Generated Code Do Not Modify
// package org.allbinary.audio
#include "hbclass.ch"

CREATE CLASS AudioContentTypeData INHERIT JObject
   VAR f_name
   METHOD initFields_AudioContentTypeData()
   METHOD jinit_AudioContentTypeData_1(l_name)
   METHOD getName_0()
ENDCLASS

CREATE CLASS AudioContentTypeData_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AudioContentTypeData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AudioContentTypeData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AudioContentTypeData_jstatics
   RETURN Self

METHOD initFields_AudioContentTypeData() CLASS AudioContentTypeData
   AudioContentTypeData_jcls()
   RETURN Self

    
METHOD jinit_AudioContentTypeData_1(l_name) CLASS AudioContentTypeData
   ::JObject:jinit_JObject_0()
   ::initFields_AudioContentTypeData()
        Self:f_name := l_name
   RETURN Self

    
METHOD getName_0() CLASS AudioContentTypeData
        RETURN Self:f_name



