// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS NullCompleteMotionGestureReceiver INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_NullCompleteMotionGestureReceiver METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_NullCompleteMotionGestureReceiver_0 METHOD jm2()
   METHOD onMotionGestureCompleted_1(l_list)
ENDCLASS

CREATE CLASS NullCompleteMotionGestureReceiver_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullCompleteMotionGestureReceiver_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullCompleteMotionGestureReceiver_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullCompleteMotionGestureReceiver_jstatics
   RETURN Self

METHOD jm1() CLASS NullCompleteMotionGestureReceiver
   NullCompleteMotionGestureReceiver_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NullCompleteMotionGestureReceiver
   RETURN " CompleteMotionGestureListenerInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS NullCompleteMotionGestureReceiver
   LOCAL l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_NullCompleteMotionGestureReceiver()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( e"Null Gesture Reciever", Self, l_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD onMotionGestureCompleted_1(l_list) CLASS NullCompleteMotionGestureReceiver
    RETURN NIL



