// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic
#include "hbclass.ch"

CREATE CLASS CaptureWorkerUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_CaptureWorkerUtil()
   METHOD jinit_CaptureWorkerUtil_0()
ENDCLASS

CREATE CLASS CaptureWorkerUtil_jstatics
   METHOD jclinit()
   METHOD processProfileActionConditions_2(l_vector, l_frame)
ENDCLASS

FUNCTION CaptureWorkerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CaptureWorkerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CaptureWorkerUtil_jstatics
   RETURN Self

METHOD initFields_CaptureWorkerUtil() CLASS CaptureWorkerUtil
   CaptureWorkerUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CaptureWorkerUtil_0() CLASS CaptureWorkerUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CaptureWorkerUtil()
   RETURN Self

    
METHOD processProfileActionConditions_2(l_vector, l_frame) CLASS CaptureWorkerUtil_jstatics
   LOCAL l_logUtil, l_commonStrings, l_size, l_index, jvforN68292, l_profileActionConditionInterface
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_logUtil:putF_3( l_commonStrings:f_START, e"CaptureWorkerUtil", e"processProfileActionConditions" )
        l_size := l_vector:size_0()
        l_index := 0
        jvforN68292 := .T.
        DO WHILE IIF( jvforN68292, ( jvforN68292 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_profileActionConditionInterface := l_vector:get_1( l_index )
            IF l_profileActionConditionInterface:shouldProcess_1( l_frame )
                l_profileActionConditionInterface:process_1( l_frame )
            ELSE
            ENDIF
        ENDDO
    RETURN NIL



