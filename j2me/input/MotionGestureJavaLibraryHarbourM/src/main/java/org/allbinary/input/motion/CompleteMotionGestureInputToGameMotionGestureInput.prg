// Generated Code Do Not Modify
// package org.allbinary.input.motion
#include "hbclass.ch"

CREATE CLASS CompleteMotionGestureInputToGame_73b7a9af99 INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_CompleteMotionGesture_9fe61bf545 METHOD jm1()
   MESSAGE jinit_CompleteMotionGestureInput_95100f6fef METHOD jm2()
   METHOD init_0()
ENDCLASS

CREATE CLASS CompleteMotionGestureInputToGame_73b7a9af99_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION CompleteMotionGestureInputToGame_73b7a9af99_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompleteMotionGestureInputToGame_73b7a9af99_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompleteMotionGestureInputToGame_73b7a9af99_jstatics
    ::f_instance := CompleteMotionGestureInputToGame_73b7a9af99():jinit_CompleteMotionGestureInput_95100f6fef()
   RETURN Self

METHOD jm1() CLASS CompleteMotionGestureInputToGame_73b7a9af99
   CompleteMotionGestureInputToGame_73b7a9af99_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS CompleteMotionGestureInputToGame_73b7a9af99
   ::JObject:jinit_JObject_0()
   ::initFields_CompleteMotionGesture_9fe61bf545()
   RETURN Self

    
METHOD jm1() CLASS CompleteMotionGestureInputToGame_73b7a9af99_jstatics
        RETURN CompleteMotionGestureInputToGame_73b7a9af99_jcls():f_instance

    
METHOD init_0() CLASS CompleteMotionGestureInputToGame_73b7a9af99
   LOCAL l_commonStrings, l_motionGestureConfiguration, l_touchMotionGestureFactory, l_list, jvcN69681, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            PreLogUtil_jcls():put_3( e"Compound Motion Gestures", Self, l_commonStrings:f_INIT )
            l_motionGestureConfiguration := MotionGestureConfigurationFactory_jcls():getInstance_0()
            l_touchMotionGestureFactory := TouchMotionGestureFactory_jcls():getInstance_0()
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:add_1( l_touchMotionGestureFactory:f_DIAGONAL_DOWN_LEFT )
            l_motionGestureConfiguration:addMotionGestureAction_2( l_list, DiagonalDownLeftTouchInputToGame_32a8f4c66c_jcls():getInstance_0() )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:add_1( l_touchMotionGestureFactory:f_DIAGONAL_DOWN_RIGHT )
            l_motionGestureConfiguration:addMotionGestureAction_2( l_list, DiagonalDownRightTouchInputToGam_57a136b109_jcls():getInstance_0() )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:add_1( l_touchMotionGestureFactory:f_DIAGONAL_UP_LEFT )
            l_motionGestureConfiguration:addMotionGestureAction_2( l_list, DiagonalUpLeftTouchInputToGameKeyEventAction_jcls():getInstance_0() )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:add_1( l_touchMotionGestureFactory:f_DIAGONAL_UP_RIGHT )
            l_motionGestureConfiguration:addMotionGestureAction_2( l_list, DiagonalUpRightTouchInputToGameK_ca741f9df0_jcls():getInstance_0() )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:add_1( l_touchMotionGestureFactory:f_LEFT )
            l_motionGestureConfiguration:addMotionGestureAction_2( l_list, LeftTouchInputToGameKeyEventAction_jcls():getInstance_0() )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:add_1( l_touchMotionGestureFactory:f_RIGHT )
            l_motionGestureConfiguration:addMotionGestureAction_2( l_list, RightTouchInputToGameKeyEventAction_jcls():getInstance_0() )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:add_1( l_touchMotionGestureFactory:f_DOWN )
            l_motionGestureConfiguration:addMotionGestureAction_2( l_list, DownTouchInputToGameKeyEventAction_jcls():getInstance_0() )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:add_1( l_touchMotionGestureFactory:f_UP )
            l_motionGestureConfiguration:addMotionGestureAction_2( l_list, UpTouchInputToGameKeyEventAction_jcls():getInstance_0() )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_list:add_1( l_touchMotionGestureFactory:f_RELEASED )
            l_motionGestureConfiguration:addMotionGestureAction_2( l_list, ReleaseTouchInputToGameKeyEventAction_jcls():getInstance_0() )
        RECOVER USING jvcN69681
            IF ValType( jvcN69681 ) != "C"
                jvcN69681 := JR_Caught( jvcN69681 )
                IF JR_InstanceOf( jvcN69681, "Exception" )
                l_e := jvcN69681
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN69681 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



