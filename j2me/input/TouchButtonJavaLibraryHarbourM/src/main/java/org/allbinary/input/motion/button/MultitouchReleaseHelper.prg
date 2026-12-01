// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS MultitouchReleaseHelper INHERIT ReleaseHelper
   METHOD initFields_MultitouchReleaseHelper()
   METHOD jinit_MultitouchReleaseHelper_1(l_touchButtonRecognizer)
   METHOD release_2(l_touchButtonInput, l_deviceId)
ENDCLASS

CREATE CLASS MultitouchReleaseHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultitouchReleaseHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultitouchReleaseHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultitouchReleaseHelper_jstatics
   RETURN Self

METHOD initFields_MultitouchReleaseHelper() CLASS MultitouchReleaseHelper
   MultitouchReleaseHelper_jcls()
   RETURN Self

    
METHOD jinit_MultitouchReleaseHelper_1(l_touchButtonRecognizer) CLASS MultitouchReleaseHelper
        ::ReleaseHelper:jinit_ReleaseHelper_1( l_touchButtonRecognizer )
        ::initFields_MultitouchReleaseHelper()
   RETURN Self

    
METHOD release_2(l_touchButtonInput, l_deviceId) CLASS MultitouchReleaseHelper
   LOCAL l_cancelTouchButtonInput, l_nextTouchButtonInput, l_gameKeyEvent, l_index, jvforN67296
        l_cancelTouchButtonInput := CancelTouchButtonInputFactory_jcls():getInstance_0():getCancel_1( l_touchButtonInput )
        l_nextTouchButtonInput := NIL
        l_gameKeyEvent := NIL
        l_index := JR_I32( Self:f_touchButtonRecognizer:f_currentlyPressedTouchButtonSingleton:size_0() - 1 )
        jvforN67296 := .T.
        DO WHILE IIF( jvforN67296, ( jvforN67296 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_nextTouchButtonInput := Self:f_touchButtonRecognizer:f_currentlyPressedTouchButtonSingleton:get_1( l_index )
            IF ( JR_Eq( l_cancelTouchButtonInput, l_nextTouchButtonInput ) )
                l_gameKeyEvent := l_nextTouchButtonInput:getGameKeyEvent_0()
                Self:f_touchButtonRecognizer:f_upGameKeyEventHandler:fireEvent_1( l_gameKeyEvent )
                Self:f_touchButtonRecognizer:f_upGameKeyEventHandler:getInstanceForDevice_1( l_deviceId ):fireEvent_1( l_gameKeyEvent )
                Self:f_touchButtonRecognizer:f_currentlyPressedTouchButtonSingleton:removeAt_1( l_index )
            ENDIF
        ENDDO
    RETURN NIL



