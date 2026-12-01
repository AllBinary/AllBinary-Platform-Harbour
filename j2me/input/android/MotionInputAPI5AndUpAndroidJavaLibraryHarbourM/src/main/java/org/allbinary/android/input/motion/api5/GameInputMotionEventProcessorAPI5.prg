// Generated Code Do Not Modify
// package org.allbinary.android.input.motion.api5
#include "hbclass.ch"

CREATE CLASS GameInputMotionEventProcessorAPI5 INHERIT BaseGameInputMotionEventProcessor
   VAR f_logUtil
   VAR f_displayInfo
   VAR f_motionRecognizerArray
   VAR f_TOTAL_MINUS_ONE INIT 0
   MESSAGE initFields_GameInputMotionEventProcessorAPI5 METHOD jm1()
   MESSAGE jinit_GameInputMotionEventProcessorAPI5_0 METHOD jm2()
   METHOD isValid_1(l_pointerId)
   METHOD process_1(l_motionEvent)
ENDCLASS

CREATE CLASS GameInputMotionEventProcessorAPI5_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInputMotionEventProcessorAPI5_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputMotionEventProcessorAPI5_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputMotionEventProcessorAPI5_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS GameInputMotionEventProcessorAPI5
   GameInputMotionEventProcessorAPI5_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS GameInputMotionEventProcessorAPI5_jstatics
        IF ( JR_Eq( GameInputMotionEventProcessorAPI5_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GameInputMotionEventProcessorAPI5_jcls():f_instance := GameInputMotionEventProcessorAPI5():jinit_GameInputMotionEventProcessorAPI5_0()
        ENDIF
        RETURN GameInputMotionEventProcessorAPI5_jcls():f_instance

    
METHOD jm2() CLASS GameInputMotionEventProcessorAPI5
   LOCAL l_size, l_index, jvforN69634
   ::BaseGameInputMotionEventProcessor:jinit_BaseGameInputMotionEventProcessor_0()
   ::initFields_GameInputMotionEventProcessorAPI5()
        l_size := GameInputMotionInfoAPI5_jcls():getInstance_0():f_MAX_POINTERS
        Self:f_motionRecognizerArray := JR_NewArray( l_size, NIL )
        Self:f_TOTAL_MINUS_ONE := l_size
        l_index := 0
        jvforN69634 := .T.
        DO WHILE IIF( jvforN69634, ( jvforN69634 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_motionRecognizerArray[ l_index + 1 ] := AllMotionRecognizer():jinit_AllMotionRecognizer_0()
        ENDDO
   RETURN Self

    
METHOD isValid_1(l_pointerId) CLASS GameInputMotionEventProcessorAPI5
   LOCAL l_message
        IF ( l_pointerId > Self:f_TOTAL_MINUS_ONE )
            l_message := e"Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: "
            ForcedLogUtil_jcls():log_2( ( l_message + JR_Str( l_pointerId ) ), Self )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD process_1(l_motionEvent) CLASS GameInputMotionEventProcessorAPI5
   LOCAL l_action, l_total, l_message, l_totalMinusOne, l_pointerIndex, jvforN71579, l_pointerId, l_scalableListener, l_x, l_y, jvforN70992, jvforN70413, jvcN69965, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_action := l_motionEvent:getAction_0()
            l_total := Len( Self:f_motionRecognizerArray )
            IF ( l_total > l_motionEvent:getPointerCount_0() )
                l_total := l_motionEvent:getPointerCount_0()
            ELSE
                l_message := e"Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): "
                ForcedLogUtil_jcls():log_2( ( l_message + JR_Str( l_motionEvent:getPointerCount_0() ) ), Self )
            ENDIF
            l_totalMinusOne := JR_I32( l_total - 1 )
            IF ( JR_Eq( l_action, MotionEvent_jcls():f_ACTION_DOWN ) )
                l_pointerIndex := l_totalMinusOne
                jvforN71579 := .T.
                DO WHILE IIF( jvforN71579, ( jvforN71579 := .F., .T. ), ( l_pointerIndex--, .T. ) ) .AND. ( ( l_pointerIndex >= 0 ) )
                    l_pointerId := l_motionEvent:getPointerId_1( l_pointerIndex )
                    IF ::isValid_1( l_pointerId )
                        l_scalableListener := Self:f_displayInfo:getScalableListener_0()
                        l_x := JR_D2I( (JR_FDiv( (( l_motionEvent:getX_1( l_pointerIndex ) - Self:f_displayInfo:getLeft_0() )), l_scalableListener:getRatio_1( Self:f_displayInfo:getRatio_0() ) )) )
                        l_y := JR_D2I( (JR_FDiv( (( l_motionEvent:getY_1( l_pointerIndex ) - Self:f_displayInfo:getTop_0() )), l_scalableListener:getRatio_1( Self:f_displayInfo:getRatio_0() ) )) )
                        Self:f_motionRecognizerArray[ l_pointerId + 1 ]:processStartMotionEvent_4( l_x, l_y, l_motionEvent:getDeviceId_0(), 0 )
                    ENDIF
                ENDDO
            ELSEIF ( ( JR_Eq( l_action, MotionEvent_jcls():f_ACTION_UP ) ) .OR. ( JR_Eq( l_action, MotionEvent_jcls():f_ACTION_CANCEL ) ) )
                l_pointerIndex := l_totalMinusOne
                jvforN70992 := .T.
                DO WHILE IIF( jvforN70992, ( jvforN70992 := .F., .T. ), ( l_pointerIndex--, .T. ) ) .AND. ( ( l_pointerIndex >= 0 ) )
                    l_pointerId := l_motionEvent:getPointerId_1( l_pointerIndex )
                    IF ::isValid_1( l_pointerId )
                        l_scalableListener := Self:f_displayInfo:getScalableListener_0()
                        l_x := JR_D2I( (JR_FDiv( (( l_motionEvent:getX_1( l_pointerIndex ) - Self:f_displayInfo:getLeft_0() )), l_scalableListener:getRatio_1( Self:f_displayInfo:getRatio_0() ) )) )
                        l_y := JR_D2I( (JR_FDiv( (( l_motionEvent:getY_1( l_pointerIndex ) - Self:f_displayInfo:getTop_0() )), l_scalableListener:getRatio_1( Self:f_displayInfo:getRatio_0() ) )) )
                        Self:f_motionRecognizerArray[ l_pointerId + 1 ]:processEndMotionEvent_4( l_x, l_y, l_motionEvent:getDeviceId_0(), 0 )
                    ENDIF
                ENDDO
            ELSEIF ( JR_Eq( l_action, MotionEvent_jcls():f_ACTION_MOVE ) )
                l_pointerIndex := l_totalMinusOne
                jvforN70413 := .T.
                DO WHILE IIF( jvforN70413, ( jvforN70413 := .F., .T. ), ( l_pointerIndex--, .T. ) ) .AND. ( ( l_pointerIndex >= 0 ) )
                    l_pointerId := l_motionEvent:getPointerId_1( l_pointerIndex )
                    IF ::isValid_1( l_pointerId )
                        l_scalableListener := Self:f_displayInfo:getScalableListener_0()
                        l_x := JR_D2I( (JR_FDiv( (( l_motionEvent:getX_1( l_pointerIndex ) - Self:f_displayInfo:getLeft_0() )), l_scalableListener:getRatio_1( Self:f_displayInfo:getRatio_0() ) )) )
                        l_y := JR_D2I( (JR_FDiv( (( l_motionEvent:getY_1( l_pointerIndex ) - Self:f_displayInfo:getTop_0() )), l_scalableListener:getRatio_1( Self:f_displayInfo:getRatio_0() ) )) )
                        Self:f_motionRecognizerArray[ l_pointerId + 1 ]:processDraggedMotionEvent_4( l_x, l_y, l_motionEvent:getDeviceId_0(), 0 )
                    ENDIF
                ENDDO
            ENDIF
        RECOVER USING jvcN69965
            IF ValType( jvcN69965 ) != "C"
                jvcN69965 := JR_Caught( jvcN69965 )
                IF JR_InstanceOf( jvcN69965, "Exception" )
                l_e := jvcN69965
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN69965 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



