// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS ResolveCompleteMotionGestureListener INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_ResolveCompleteMotion_9aca721c73 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ResolveCompleteMotionGestureListener_0 METHOD jm2()
   METHOD onMotionGestureCompleted_1(l_list)
ENDCLASS

CREATE CLASS ResolveCompleteMotionGestureListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResolveCompleteMotionGestureListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResolveCompleteMotionGestureListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResolveCompleteMotionGestureListener_jstatics
   RETURN Self

METHOD jm1() CLASS ResolveCompleteMotionGestureListener
   ResolveCompleteMotionGestureListener_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ResolveCompleteMotionGestureListener
   RETURN " CompleteMotionGestureListenerInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS ResolveCompleteMotionGestureListener
   LOCAL l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_ResolveCompleteMotion_9aca721c73()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( e"MotionGesture to CompleteMotionGesture Reciever", Self, l_commonStrings:f_CONSTRUCTOR )
        CompleteMotionGestureInputEventHandler_jcls():getInstance_0():addListener_1( GameKeyFromMotionGestureEventListener():jinit_GameKeyFromMotionGestureEv_dca86907b9() )
   RETURN Self

    
METHOD onMotionGestureCompleted_1(l_list) CLASS ResolveCompleteMotionGestureListener
   LOCAL l_configuration, l_commandActionsList, l_size, l_index, jvforN69527, l_association, l_completeMotionGestureInputEvent
        l_configuration := MotionGestureConfigurationFactory_jcls():getInstance_0()
        l_commandActionsList := l_configuration:getAssociateCommandActionsList_0()
        l_size := l_commandActionsList:size_0()
        l_index := JR_I32( l_size - 1 )
        jvforN69527 := .T.
        DO WHILE IIF( jvforN69527, ( jvforN69527 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_association := l_commandActionsList:f_objectArray[ l_index + 1 ]
            IF ( l_association:isMotionGestureArrayEquals_1( l_list ) == .T. )
                l_completeMotionGestureInputEvent := l_association:getCommandAction_0()
                CompleteMotionGestureInputEventHandler_jcls():getInstance_0():fireEvent_1( l_completeMotionGestureInputEvent )
                EXIT
            ENDIF
        ENDDO
    RETURN NIL



