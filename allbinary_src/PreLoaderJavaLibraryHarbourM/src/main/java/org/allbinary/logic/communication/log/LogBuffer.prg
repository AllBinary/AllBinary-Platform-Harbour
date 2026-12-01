// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogBuffer INHERIT JObject
   VAR f_logUtil
   VAR f_logEntryVector
   METHOD initFields_LogBuffer()
   METHOD jinit_LogBuffer_0()
   METHOD add_1(l_log)
   METHOD logAll_0()
ENDCLASS

CREATE CLASS LogBuffer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogBuffer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogBuffer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogBuffer_jstatics
   RETURN Self

METHOD initFields_LogBuffer() CLASS LogBuffer
   LogBuffer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_LogBuffer_0() CLASS LogBuffer
   ::JObject:jinit_JObject_0()
   ::initFields_LogBuffer()
        Self:f_logEntryVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD add_1(l_log) CLASS LogBuffer
        Self:f_logEntryVector:add_1( l_log )
    RETURN NIL

    
METHOD logAll_0() CLASS LogBuffer
   LOCAL l_size, l_index, jvforN68532, l_log
        l_size := Self:f_logEntryVector:size_0()
        l_index := 0
        jvforN68532 := .T.
        DO WHILE IIF( jvforN68532, ( jvforN68532 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_log := Self:f_logEntryVector:get_1( l_index )
            Self:f_logUtil:putL_1( l_log )
        ENDDO
    RETURN NIL



