// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS MotionEventFactory INHERIT JObject
   VAR f_source
   VAR f_id INIT 0
   METHOD initFields_MotionEventFactory()
   METHOD jifaces()
   METHOD jinit_MotionEventFactory_2(l_source, l_id)
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS MotionEventFactory_jstatics
   VAR f_index INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION MotionEventFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionEventFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionEventFactory_jstatics
   RETURN Self

METHOD initFields_MotionEventFactory() CLASS MotionEventFactory
   MotionEventFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS MotionEventFactory
   RETURN " AllBinaryEventObjectFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_MotionEventFactory_2(l_source, l_id) CLASS MotionEventFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MotionEventFactory()
        Self:f_source := l_source
        Self:f_id := l_id
        MotionEventFactory_jcls():f_index := TouchMotionGestureFactory_jcls():getInstance_0():f_LAST_MOTION:getId_0()
   RETURN Self

    
METHOD getInstance_0() CLASS MotionEventFactory
   LOCAL l_inputFactory, l_input
        l_inputFactory := InputFactory_jcls():getInstance_0()
        l_input := l_inputFactory:getInstanceById_1( ( MotionEventFactory_jcls():f_index++ ) )
        IF ( JR_Eq( l_input, l_inputFactory:f_NO_INPUT ) )
            RETURN MotionGestureEvent():jinit_MotionGestureEvent_3( Self:f_source, Self:f_id, TouchMotionGestureFactory_jcls():getInstance_0():f_NO_MOTION )
        ELSE
            RETURN MotionGestureEvent():jinit_MotionGestureEvent_3( Self:f_source, Self:f_id, l_input )
        ENDIF
    RETURN NIL



