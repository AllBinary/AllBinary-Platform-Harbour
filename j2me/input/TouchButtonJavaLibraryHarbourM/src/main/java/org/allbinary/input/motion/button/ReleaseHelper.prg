// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS ReleaseHelper INHERIT JObject
   VAR f_touchButtonRecognizer
   METHOD initFields_ReleaseHelper()
   METHOD jinit_ReleaseHelper_1(l_touchButtonRecognizer)
   METHOD release_2(l_touchButtonInput, l_deviceId)
ENDCLASS

CREATE CLASS ReleaseHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ReleaseHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ReleaseHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ReleaseHelper_jstatics
   RETURN Self

METHOD initFields_ReleaseHelper() CLASS ReleaseHelper
   ReleaseHelper_jcls()
   RETURN Self

    
METHOD jinit_ReleaseHelper_1(l_touchButtonRecognizer) CLASS ReleaseHelper
   ::JObject:jinit_JObject_0()
   ::initFields_ReleaseHelper()
        Self:f_touchButtonRecognizer := l_touchButtonRecognizer
   RETURN Self

    
METHOD release_2(l_touchButtonInput, l_deviceId) CLASS ReleaseHelper
   LOCAL l_nextTouchButtonInput, l_gameKeyEvent, l_index, jvforN67212
        l_nextTouchButtonInput := NIL
        l_gameKeyEvent := NIL
        l_index := JR_I32( Self:f_touchButtonRecognizer:f_currentlyPressedTouchButtonSingleton:size_0() - 1 )
        jvforN67212 := .T.
        DO WHILE IIF( jvforN67212, ( jvforN67212 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_nextTouchButtonInput := Self:f_touchButtonRecognizer:f_currentlyPressedTouchButtonSingleton:get_1( l_index )
            l_gameKeyEvent := l_nextTouchButtonInput:getGameKeyEvent_0()
            Self:f_touchButtonRecognizer:f_upGameKeyEventHandler:fireEvent_1( l_gameKeyEvent )
            Self:f_touchButtonRecognizer:f_upGameKeyEventHandler:getInstanceForDevice_1( l_deviceId ):fireEvent_1( l_gameKeyEvent )
            Self:f_touchButtonRecognizer:f_currentlyPressedTouchButtonSingleton:removeAt_1( l_index )
        ENDDO
    RETURN NIL



