// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS MotionGestureEvent INHERIT AllBinaryEventObject
   VAR f_motionGesture
   VAR f_id INIT 0
   VAR f_previousPoint
   VAR f_currentPoint
   VAR f_commonLabels
   METHOD initFields_MotionGestureEvent()
   METHOD jinit_MotionGestureEvent_3(l_source, l_id, l_motionGesture)
   METHOD getMotionGesture_0()
   METHOD setMotionGesture_1(l_motionGesture)
   METHOD getPreviousPoint_0()
   METHOD setPreviousPoint_1(l_previousPoint)
   METHOD getCurrentPoint_0()
   METHOD setCurrentPoint_1(l_currentPoint)
   METHOD toString_0()
   METHOD getId_0()
ENDCLASS

CREATE CLASS MotionGestureEvent_jstatics
   VAR f_PREVIOUS INIT e" Previous: "
   VAR f_HASHCODE INIT e" hashcode: "
   METHOD jclinit()
ENDCLASS

FUNCTION MotionGestureEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionGestureEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionGestureEvent_jstatics
   RETURN Self

METHOD initFields_MotionGestureEvent() CLASS MotionGestureEvent
   MotionGestureEvent_jcls()
    ::f_motionGesture := TouchMotionGestureFactory_jcls():getInstance_0():f_NO_MOTION
    ::f_previousPoint := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
    ::f_currentPoint := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
    ::f_commonLabels := CommonLabels_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_MotionGestureEvent_3(l_source, l_id, l_motionGesture) CLASS MotionGestureEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_source )
        ::initFields_MotionGestureEvent()
        Self:f_id := l_id
        ::setMotionGesture_1( l_motionGesture )
   RETURN Self

    
METHOD getMotionGesture_0() CLASS MotionGestureEvent
        RETURN Self:f_motionGesture

    
METHOD setMotionGesture_1(l_motionGesture) CLASS MotionGestureEvent
        Self:f_motionGesture := l_motionGesture
    RETURN NIL

    
METHOD getPreviousPoint_0() CLASS MotionGestureEvent
        RETURN Self:f_previousPoint

    
METHOD setPreviousPoint_1(l_previousPoint) CLASS MotionGestureEvent
        Self:f_previousPoint := l_previousPoint
    RETURN NIL

    
METHOD getCurrentPoint_0() CLASS MotionGestureEvent
        RETURN Self:f_currentPoint

    
METHOD setCurrentPoint_1(l_currentPoint) CLASS MotionGestureEvent
        Self:f_currentPoint := l_currentPoint
    RETURN NIL

    
METHOD toString_0() CLASS MotionGestureEvent
   LOCAL l_stringBuffer, l_stringUtil
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_stringBuffer:append_1( l_stringUtil:toString_1( Self:f_motionGesture ) )
        l_stringBuffer:append_1( Self:f_commonLabels:f_CURRENT )
        l_stringBuffer:append_1( l_stringUtil:toString_1( Self:f_currentPoint ) )
        l_stringBuffer:append_1( MotionGestureEvent_jcls():f_PREVIOUS )
        l_stringBuffer:append_1( l_stringUtil:toString_1( Self:f_previousPoint ) )
        l_stringBuffer:append_1( MotionGestureEvent_jcls():f_HASHCODE )
        l_stringBuffer:appendint_1( TsUtil_jcls():getInstance_0():hashCode_1( Self ) )
        RETURN l_stringBuffer:toString_0()

    
METHOD getId_0() CLASS MotionGestureEvent
        RETURN Self:f_id



