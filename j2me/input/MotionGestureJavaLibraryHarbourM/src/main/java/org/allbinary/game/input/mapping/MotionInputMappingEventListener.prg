// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping
#include "hbclass.ch"

CREATE CLASS MotionInputMappingEventListener INHERIT JObject
   MESSAGE initFields_MotionInputMappingEventListener METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MotionInputMappingEventListener_0 METHOD jm2()
   METHOD onEvent_1(l_eventObject)
   METHOD onInputMappingEvent_1(l_inputMappingEvent)
ENDCLASS

CREATE CLASS MotionInputMappingEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionInputMappingEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionInputMappingEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionInputMappingEventListener_jstatics
   RETURN Self

METHOD jm1() CLASS MotionInputMappingEventListener
   MotionInputMappingEventListener_jcls()
   RETURN Self

METHOD jifaces() CLASS MotionInputMappingEventListener
   RETURN " InputMappingEventListenerInterface " + ::JObject:jifaces()

METHOD jm2() CLASS MotionInputMappingEventListener
   ::JObject:jinit_JObject_0()
   ::initFields_MotionInputMappingEventListener()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS MotionInputMappingEventListener
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onInputMappingEvent_1(l_inputMappingEvent) CLASS MotionInputMappingEventListener
        GameKeyCompleteMotionGestureInpu_515ae38ca8_jcls():getInstance_0():updateAll_0()
        BasicTouchInputFactory_jcls():getInstance_0():updateAll_1( l_inputMappingEvent:getInputToGameKeyMapping_0() )
    RETURN NIL



