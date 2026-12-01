// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http
#include "hbclass.ch"

CREATE CLASS AcceptableResponse INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_AcceptableResponse()
   METHOD jinit_AcceptableResponse_3(l_candidate, l_tagName, l_index)
ENDCLASS

CREATE CLASS AcceptableResponse_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AcceptableResponse_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AcceptableResponse_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AcceptableResponse_jstatics
   RETURN Self

METHOD initFields_AcceptableResponse() CLASS AcceptableResponse
   AcceptableResponse_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AcceptableResponse_3(l_candidate, l_tagName, l_index) CLASS AcceptableResponse
   LOCAL l_acceptableResponseUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AcceptableResponse()
        Self:f_logUtil:putF_3( l_tagName, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        l_acceptableResponseUtil := AcceptableResponseUtil_jcls():getInstance_0()
        l_acceptableResponseUtil:f_candidateVector:addAt_2( l_index, l_candidate )
        l_acceptableResponseUtil:f_tagNameVector:addAt_2( l_index, l_tagName )
   RETURN Self



