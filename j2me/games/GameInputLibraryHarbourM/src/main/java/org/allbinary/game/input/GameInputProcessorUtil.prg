// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameInputProcessorUtil INHERIT JObject
   METHOD initFields_GameInputProcessorUtil()
   METHOD jinit_GameInputProcessorUtil_0()
ENDCLASS

CREATE CLASS GameInputProcessorUtil_jstatics
   METHOD jclinit()
   METHOD init_1(l_inputProcessorArray)
ENDCLASS

FUNCTION GameInputProcessorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputProcessorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputProcessorUtil_jstatics
   RETURN Self

METHOD initFields_GameInputProcessorUtil() CLASS GameInputProcessorUtil
   GameInputProcessorUtil_jcls()
   RETURN Self

METHOD jinit_GameInputProcessorUtil_0() CLASS GameInputProcessorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GameInputProcessorUtil()
   RETURN Self

    
METHOD init_1(l_inputProcessorArray) CLASS GameInputProcessorUtil_jstatics
   LOCAL l_noInputProcessor, l_total, l_index, jvforN66601, l_inputProcessorCanBeNull
        l_noInputProcessor := GameInputProcessor_jcls():getInstance_0()
        l_total := InputFactory_jcls():getInstance_0():f_MAX
        l_index := 0
        jvforN66601 := .T.
        DO WHILE IIF( jvforN66601, ( jvforN66601 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_total ) )
            l_inputProcessorCanBeNull := l_inputProcessorArray[ l_index + 1 ]
            IF ( l_inputProcessorCanBeNull == NIL )
                l_inputProcessorArray[ l_index + 1 ] := l_noInputProcessor
            ENDIF
        ENDDO
    RETURN NIL



