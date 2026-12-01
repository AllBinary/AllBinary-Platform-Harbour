// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS BasicMenuInputProcessor INHERIT PlayerGameInput
   VAR f_motionGestureEventList
   VAR f_canvas
   METHOD initFields_BasicMenuInputProcessor()
   METHOD jifaces()
   METHOD jinit_BasicMenuInputProcessor_3(l_gameKeyEventList, l_playerInputId, l_gameCanvas)
   METHOD onMotionGestureEvent_1(l_motionGestureEvent)
   METHOD onScrolledMotionGestureEvent_1(l_motionGestureEvent)
   METHOD setCanvas_1(l_canvas)
   METHOD getCanvas_0()
   METHOD processInputList_0()
ENDCLASS

CREATE CLASS BasicMenuInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicMenuInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicMenuInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicMenuInputProcessor_jstatics
   RETURN Self

METHOD initFields_BasicMenuInputProcessor() CLASS BasicMenuInputProcessor
   BasicMenuInputProcessor_jcls()
    ::f_motionGestureEventList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_canvas := NullCanvas_jcls():f_NULL_CANVAS
   RETURN Self

METHOD jifaces() CLASS BasicMenuInputProcessor
   RETURN " BaseMotionGestureEventListener " + ::PlayerGameInput:jifaces()

    
METHOD jinit_BasicMenuInputProcessor_3(l_gameKeyEventList, l_playerInputId, l_gameCanvas) CLASS BasicMenuInputProcessor
        ::PlayerGameInput:jinit_PlayerGameInput_3( l_gameKeyEventList, BasicArrayListD():jinit_BasicArrayListD_0(), l_playerInputId )
        ::initFields_BasicMenuInputProcessor()
        Self:f_canvas := l_gameCanvas
   RETURN Self

    
METHOD onMotionGestureEvent_1(l_motionGestureEvent) CLASS BasicMenuInputProcessor
        Self:f_motionGestureEventList:add_1( l_motionGestureEvent )
    RETURN NIL

    
METHOD onScrolledMotionGestureEvent_1(l_motionGestureEvent) CLASS BasicMenuInputProcessor
    RETURN NIL

    
METHOD setCanvas_1(l_canvas) CLASS BasicMenuInputProcessor
        Self:f_canvas := l_canvas
    RETURN NIL

    
METHOD getCanvas_0() CLASS BasicMenuInputProcessor
        RETURN Self:f_canvas

    
METHOD processInputList_0() CLASS BasicMenuInputProcessor
        RETURN JR_I32( - ( 1 ) )



