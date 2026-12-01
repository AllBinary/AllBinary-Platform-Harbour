// Generated Code Do Not Modify
// package org.allbinary.game.input.motion.action
#include "hbclass.ch"

CREATE CLASS GameKeyCompleteMotionGestureInpu_515ae38ca8 INHERIT JObject
   VAR f_logUtil
   VAR f_eventList
   MESSAGE initFields_GameKeyCompleteMotion_c978ef6b7c METHOD jm1()
   MESSAGE jinit_GameKeyCompleteMotionGestu_4f30b85c54 METHOD jm2()
   METHOD add_1(l_gameKeyCompleteMotionGestureInputEvent)
   METHOD updateAll_0()
ENDCLASS

CREATE CLASS GameKeyCompleteMotionGestureInpu_515ae38ca8_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION GameKeyCompleteMotionGestureInpu_515ae38ca8_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyCompleteMotionGestureInpu_515ae38ca8_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyCompleteMotionGestureInpu_515ae38ca8_jstatics
    ::f_SINGLETON := GameKeyCompleteMotionGestureInpu_515ae38ca8():jinit_GameKeyCompleteMotionGestu_4f30b85c54()
   RETURN Self

METHOD jm1() CLASS GameKeyCompleteMotionGestureInpu_515ae38ca8
   GameKeyCompleteMotionGestureInpu_515ae38ca8_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_eventList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jm2() CLASS GameKeyCompleteMotionGestureInpu_515ae38ca8
   ::JObject:jinit_JObject_0()
   ::initFields_GameKeyCompleteMotion_c978ef6b7c()
   RETURN Self

    
METHOD jm1() CLASS GameKeyCompleteMotionGestureInpu_515ae38ca8_jstatics
        RETURN GameKeyCompleteMotionGestureInpu_515ae38ca8_jcls():f_SINGLETON

    
METHOD add_1(l_gameKeyCompleteMotionGestureInputEvent) CLASS GameKeyCompleteMotionGestureInpu_515ae38ca8
        Self:f_eventList:add_1( l_gameKeyCompleteMotionGestureInputEvent )
    RETURN NIL

    
METHOD updateAll_0() CLASS GameKeyCompleteMotionGestureInpu_515ae38ca8
   LOCAL l_index, jvforN68538, l_gameKeyCompleteMotionGestureInputEvent
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):appendint_1( Self:f_eventList:size_0() ):toString_0(), Self, e"updateAll" )
        l_index := JR_I32( Self:f_eventList:size_0() - 1 )
        jvforN68538 := .T.
        DO WHILE IIF( jvforN68538, ( jvforN68538 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_gameKeyCompleteMotionGestureInputEvent := Self:f_eventList:f_objectArray[ l_index + 1 ]
            l_gameKeyCompleteMotionGestureInputEvent:update_0()
        ENDDO
    RETURN NIL



