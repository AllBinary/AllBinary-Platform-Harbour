// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS HttpRequestUtil INHERIT JObject
   METHOD initFields_HttpRequestUtil()
   METHOD jinit_HttpRequestUtil_0()
   METHOD getLastSeparatorIndex_1(l_requestPath)
   METHOD generateFileName_1(l_requestPath)
ENDCLASS

CREATE CLASS HttpRequestUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HttpRequestUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HttpRequestUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HttpRequestUtil_jstatics
    ::f_instance := HttpRequestUtil():jinit_HttpRequestUtil_0()
   RETURN Self

METHOD initFields_HttpRequestUtil() CLASS HttpRequestUtil
   HttpRequestUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS HttpRequestUtil_jstatics
        RETURN HttpRequestUtil_jcls():f_instance

    
METHOD jinit_HttpRequestUtil_0() CLASS HttpRequestUtil
   ::JObject:jinit_JObject_0()
   ::initFields_HttpRequestUtil()
   RETURN Self

    
METHOD getLastSeparatorIndex_1(l_requestPath) CLASS HttpRequestUtil
   LOCAL l_beginIndex
        l_beginIndex := l_requestPath:lastIndexOf_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        IF ( l_beginIndex < 0 )
            l_beginIndex := l_requestPath:lastIndexOf_1( e"\\" )
        ENDIF
        RETURN l_beginIndex

    
METHOD generateFileName_1(l_requestPath) CLASS HttpRequestUtil
   LOCAL l_beginIndex
        l_beginIndex := ::getLastSeparatorIndex_1( l_requestPath )
        IF ( l_beginIndex < 0 )
            RETURN l_requestPath
        ELSE
            RETURN l_requestPath:substring_1( JR_I32( l_beginIndex + 1 ) )
        ENDIF
    RETURN NIL



