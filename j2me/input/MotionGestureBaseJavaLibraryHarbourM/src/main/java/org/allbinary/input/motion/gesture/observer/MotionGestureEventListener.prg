// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS MotionGestureEventListener INHERIT JObject
   METHOD jifaces()
   METHOD jinit_MotionGestureEventListener_0()
   METHOD onPressedMotionGestureEvent_1(l_ev)
   METHOD onUpMotionGestureEvent_1(l_ev)
   METHOD onDownMotionGestureEvent_1(l_ev)
   METHOD onLeftMotionGestureEvent_1(l_ev)
   METHOD onRightMotionGestureEvent_1(l_ev)
   MESSAGE onDiagonalDownRightMotionGestureEvent_1 METHOD jm1(l_ev)
   MESSAGE onDiagonalDownLeftMotionGestureEvent_1 METHOD jm2(l_ev)
   MESSAGE onDiagonalUpRightMotionGestureEvent_1 METHOD jm3(l_ev)
   METHOD onDiagonalUpLeftMotionGestureEvent_1(l_ev)
   METHOD released_1(l_ev)
ENDCLASS

CREATE CLASS MotionGestureEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionGestureEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionGestureEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionGestureEventListener_jstatics
   RETURN Self

METHOD jifaces() CLASS MotionGestureEventListener
   RETURN " BaseMotionGestureEventListener " + ::JObject:jifaces()

METHOD jinit_MotionGestureEventListener_0() CLASS MotionGestureEventListener
   RETURN Self

    
METHOD onPressedMotionGestureEvent_1(l_ev) CLASS MotionGestureEventListener
   Break( JR_AbstractMethod( "onPressedMotionGestureEvent" ) )
   RETURN NIL

    
METHOD onUpMotionGestureEvent_1(l_ev) CLASS MotionGestureEventListener
   Break( JR_AbstractMethod( "onUpMotionGestureEvent" ) )
   RETURN NIL

    
METHOD onDownMotionGestureEvent_1(l_ev) CLASS MotionGestureEventListener
   Break( JR_AbstractMethod( "onDownMotionGestureEvent" ) )
   RETURN NIL

    
METHOD onLeftMotionGestureEvent_1(l_ev) CLASS MotionGestureEventListener
   Break( JR_AbstractMethod( "onLeftMotionGestureEvent" ) )
   RETURN NIL

    
METHOD onRightMotionGestureEvent_1(l_ev) CLASS MotionGestureEventListener
   Break( JR_AbstractMethod( "onRightMotionGestureEvent" ) )
   RETURN NIL

    
METHOD jm1(l_ev) CLASS MotionGestureEventListener
   Break( JR_AbstractMethod( "onDiagonalDownRightMotionGestureEvent" ) )
   RETURN NIL

    
METHOD jm2(l_ev) CLASS MotionGestureEventListener
   Break( JR_AbstractMethod( "onDiagonalDownLeftMotionGestureEvent" ) )
   RETURN NIL

    
METHOD jm3(l_ev) CLASS MotionGestureEventListener
   Break( JR_AbstractMethod( "onDiagonalUpRightMotionGestureEvent" ) )
   RETURN NIL

    
METHOD onDiagonalUpLeftMotionGestureEvent_1(l_ev) CLASS MotionGestureEventListener
   Break( JR_AbstractMethod( "onDiagonalUpLeftMotionGestureEvent" ) )
   RETURN NIL

    
METHOD released_1(l_ev) CLASS MotionGestureEventListener
   Break( JR_AbstractMethod( "released" ) )
   RETURN NIL



