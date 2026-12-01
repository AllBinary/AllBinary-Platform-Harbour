// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http
#include "hbclass.ch"

CREATE CLASS AcceptableResponseUtil INHERIT JObject
   VAR f_candidateVector
   VAR f_tagNameVector
   METHOD initFields_AcceptableResponseUtil()
   METHOD jinit_AcceptableResponseUtil_0()
   METHOD get_1(l_index)
   METHOD getTagName_1(l_index)
   METHOD size_0()
ENDCLASS

CREATE CLASS AcceptableResponseUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AcceptableResponseUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AcceptableResponseUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AcceptableResponseUtil_jstatics
    ::f_instance := AcceptableResponseUtil():jinit_AcceptableResponseUtil_0()
        TsUtil_jcls():getInstance_0():hashCode_1( AcceptableResponseFactory_jcls():getInstance_0():f_HTML )
   RETURN Self

METHOD initFields_AcceptableResponseUtil() CLASS AcceptableResponseUtil
   AcceptableResponseUtil_jcls()
    ::f_candidateVector := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_tagNameVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_AcceptableResponseUtil_0() CLASS AcceptableResponseUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AcceptableResponseUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AcceptableResponseUtil_jstatics
        RETURN AcceptableResponseUtil_jcls():f_instance

    
    
METHOD get_1(l_index) CLASS AcceptableResponseUtil
        RETURN Self:f_candidateVector:get_1( l_index )

    
METHOD getTagName_1(l_index) CLASS AcceptableResponseUtil
        RETURN Self:f_tagNameVector:get_1( l_index )

    
METHOD size_0() CLASS AcceptableResponseUtil
        RETURN Self:f_candidateVector:size_0()



