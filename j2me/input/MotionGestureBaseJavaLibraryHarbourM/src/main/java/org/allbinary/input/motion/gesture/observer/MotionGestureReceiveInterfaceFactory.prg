// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS MotionGestureReceiveInterfaceFactory INHERIT JObject
   MESSAGE initFields_MotionGestureReceiveI_46b7d25492 METHOD jm1()
   MESSAGE jinit_MotionGestureReceiveInterfaceFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS MotionGestureReceiveInterfaceFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MotionGestureReceiveInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionGestureReceiveInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionGestureReceiveInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS MotionGestureReceiveInterfaceFactory
   MotionGestureReceiveInterfaceFactory_jcls()
   RETURN Self

METHOD jm2() CLASS MotionGestureReceiveInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MotionGestureReceiveI_46b7d25492()
   RETURN Self

    
METHOD getInstance_0() CLASS MotionGestureReceiveInterfaceFactory_jstatics
   LOCAL l_configuration
        l_configuration := MotionGestureConfigurationFactory_jcls():getInstance_0()
        IF ( ! l_configuration:isExecutingActionsAllowed_0() )
            RETURN NullCompleteMotionGestureReceiver():jinit_NullCompleteMotionGestureReceiver_0()
        ELSE
            RETURN ResolveCompleteMotionGestureListener():jinit_ResolveCompleteMotionGestureListener_0()
        ENDIF
    RETURN NIL



