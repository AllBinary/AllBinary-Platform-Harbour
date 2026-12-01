// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS TrackballGameInputMotionEventProcessor INHERIT MotionEventProcessor
   VAR f_logUtil
   VAR f_listener
   VAR f_commonStrings
   MESSAGE initFields_TrackballGameInputMot_5a638dc9cd METHOD jm1()
   MESSAGE jinit_TrackballGameInputMotionEv_61ab1c0ff7 METHOD jm2()
   METHOD process_1(l_motionEvent)
ENDCLASS

CREATE CLASS TrackballGameInputMotionEventProcessor_jstatics
   VAR f_PROCESSOR
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TrackballGameInputMotionEventProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrackballGameInputMotionEventProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrackballGameInputMotionEventProcessor_jstatics
    ::f_PROCESSOR := TrackballGameInputMotionEventProcessor():jinit_TrackballGameInputMotionEv_61ab1c0ff7()
   RETURN Self

METHOD jm1() CLASS TrackballGameInputMotionEventProcessor
   TrackballGameInputMotionEventProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_listener := SingleKeyPressGameKeyFromMotionG_09e1f754e1():jinit_SingleKeyPressGameKeyFromM_fc27c9520d()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS TrackballGameInputMotionEventProcessor_jstatics
        RETURN TrackballGameInputMotionEventProcessor_jcls():f_PROCESSOR

    
METHOD jm2() CLASS TrackballGameInputMotionEventProcessor
   ::MotionEventProcessor:jinit_MotionEventProcessor_0()
   ::initFields_TrackballGameInputMot_5a638dc9cd()
   RETURN Self

    
METHOD process_1(l_motionEvent) CLASS TrackballGameInputMotionEventProcessor
   LOCAL l_x, l_y, jvcN68677, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_x := l_motionEvent:getX_0()
            l_y := l_motionEvent:getY_0()
            IF ( l_x < 0.0 )
                Self:f_listener:onCompleteMotionGestureInputEvent_1( LeftTrackballInputToGameKeyEventAction_jcls():getInstance_0() )
            ELSEIF ( l_x > 0.0 )
                Self:f_listener:onCompleteMotionGestureInputEvent_1( RightTrackballInputToGameKeyEventAction_jcls():getInstance_0() )
            ENDIF
            IF ( l_y < 0.0 )
                Self:f_listener:onCompleteMotionGestureInputEvent_1( UpTrackballInputToGameKeyEventAction_jcls():getInstance_0() )
            ELSEIF ( l_y > 0.0 )
                Self:f_listener:onCompleteMotionGestureInputEvent_1( DownTrackballInputToGameKeyEventAction_jcls():getInstance_0() )
            ENDIF
        RECOVER USING jvcN68677
            IF ValType( jvcN68677 ) != "C"
                jvcN68677 := JR_Caught( jvcN68677 )
                IF JR_InstanceOf( jvcN68677, "Exception" )
                l_e := jvcN68677
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN68677 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



