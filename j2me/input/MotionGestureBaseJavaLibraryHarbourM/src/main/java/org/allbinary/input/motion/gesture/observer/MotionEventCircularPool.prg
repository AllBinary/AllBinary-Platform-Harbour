// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS MotionEventCircularPool INHERIT JObject
   VAR f_MIN INIT 0
   VAR f_eventPool
   METHOD initFields_MotionEventCircularPool()
   METHOD jinit_MotionEventCircularPool_1(l_id)
   METHOD getInstance_1(l_motionGestureInput)
ENDCLASS

CREATE CLASS MotionEventCircularPool_jstatics
   METHOD jclinit()
   METHOD createPool_1(l_id)
ENDCLASS

FUNCTION MotionEventCircularPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionEventCircularPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionEventCircularPool_jstatics
   RETURN Self

METHOD initFields_MotionEventCircularPool() CLASS MotionEventCircularPool
   MotionEventCircularPool_jcls()
    ::f_MIN := TouchMotionGestureFactory_jcls():getInstance_0():f_LAST_MOTION:getId_0()
    ::f_eventPool := AllBinaryEventCircularPool():jinit_AllBinaryEventCircularPool_1( JR_I32( (JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 1 )) - Self:f_MIN ) )
   RETURN Self

    
METHOD createPool_1(l_id) CLASS MotionEventCircularPool_jstatics
        RETURN MotionEventCircularPool():jinit_MotionEventCircularPool_1( l_id )

    
METHOD jinit_MotionEventCircularPool_1(l_id) CLASS MotionEventCircularPool
   ::JObject:jinit_JObject_0()
   ::initFields_MotionEventCircularPool()
        Self:f_eventPool:initAllBinaryEventCircularPool_1( MotionEventFactory():jinit_MotionEventFactory_2( Self:f_eventPool, l_id ) )
   RETURN Self

    
METHOD getInstance_1(l_motionGestureInput) CLASS MotionEventCircularPool
        RETURN Self:f_eventPool:getInstance_1( JR_I32( l_motionGestureInput:getId_0() - Self:f_MIN ) )



