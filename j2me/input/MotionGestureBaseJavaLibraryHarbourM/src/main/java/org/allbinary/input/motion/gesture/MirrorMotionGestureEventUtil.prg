// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture
#include "hbclass.ch"

CREATE CLASS MirrorMotionGestureEventUtil INHERIT JObject
   VAR f_motionEventCircularPool
   MESSAGE initFields_MirrorMotionGestureEventUtil METHOD jm1()
   MESSAGE jinit_MirrorMotionGestureEventUtil_0 METHOD jm2()
   METHOD mirrorVerticle_2(l_motionGestureEvent, l_halfWidth)
   METHOD getNewX_2(l_x, l_halfWidth)
ENDCLASS

CREATE CLASS MirrorMotionGestureEventUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MirrorMotionGestureEventUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorMotionGestureEventUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorMotionGestureEventUtil_jstatics
    ::f_instance := MirrorMotionGestureEventUtil():jinit_MirrorMotionGestureEventUtil_0()
   RETURN Self

METHOD jm1() CLASS MirrorMotionGestureEventUtil
   MirrorMotionGestureEventUtil_jcls()
   RETURN Self

    
METHOD jm2() CLASS MirrorMotionGestureEventUtil
   ::JObject:jinit_JObject_0()
   ::initFields_MirrorMotionGestureEventUtil()
        Self:f_motionEventCircularPool := MotionEventCircularPool_jcls():createPool_1( Integer_jcls():f_MAX_VALUE )
   RETURN Self

    
METHOD mirrorVerticle_2(l_motionGestureEvent, l_halfWidth) CLASS MirrorMotionGestureEventUtil
   LOCAL l_event, l_previousNewX, l_currentNewX, l_pointFactory, l_mirroredPreviousPoint, l_mirroredCurrentPoint
        l_event := Self:f_motionEventCircularPool:getInstance_1( l_motionGestureEvent:getMotionGesture_0() )
        l_previousNewX := ::getNewX_2( l_motionGestureEvent:getPreviousPoint_0():getX_0(), l_halfWidth )
        l_currentNewX := ::getNewX_2( l_motionGestureEvent:getCurrentPoint_0():getX_0(), l_halfWidth )
        l_pointFactory := PointFactory_jcls():getInstance_0()
        l_mirroredPreviousPoint := l_pointFactory:createXY_2( l_previousNewX, l_motionGestureEvent:getPreviousPoint_0():getY_0() )
        l_mirroredCurrentPoint := l_pointFactory:createXY_2( l_currentNewX, l_motionGestureEvent:getCurrentPoint_0():getY_0() )
        l_event:setPreviousPoint_1( l_mirroredPreviousPoint )
        l_event:setCurrentPoint_1( l_mirroredCurrentPoint )
        RETURN l_event

    
METHOD getNewX_2(l_x, l_halfWidth) CLASS MirrorMotionGestureEventUtil
   LOCAL l_newX
        l_newX := 0
        IF ( l_x > l_halfWidth )
            l_newX := JR_I32( l_halfWidth - (JR_I32( l_x - l_halfWidth )) )
        ELSE
            l_newX := JR_I32( l_halfWidth + (JR_I32( l_halfWidth - l_x )) )
        ENDIF
        RETURN l_newX

    
METHOD getInstance_0() CLASS MirrorMotionGestureEventUtil_jstatics
        RETURN MirrorMotionGestureEventUtil_jcls():f_instance



