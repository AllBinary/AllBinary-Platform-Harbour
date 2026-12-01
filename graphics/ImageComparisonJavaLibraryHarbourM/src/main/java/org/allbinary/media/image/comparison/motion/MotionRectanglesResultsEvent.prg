// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS MotionRectanglesResultsEvent INHERIT AllBinaryEventObject
   VAR f_frame
   VAR f_motionRectangles
   MESSAGE initFields_MotionRectanglesResultsEvent METHOD jm1()
   MESSAGE jinit_MotionRectanglesResultsEvent_3 METHOD jm2(l_anyType, l_frame, l_motionRectangles)
   METHOD getMotionRectangles_0()
   METHOD setMotionRectangles_1(l_motionRectangles)
   METHOD getFrame_0()
ENDCLASS

CREATE CLASS MotionRectanglesResultsEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionRectanglesResultsEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionRectanglesResultsEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionRectanglesResultsEvent_jstatics
   RETURN Self

METHOD jm1() CLASS MotionRectanglesResultsEvent
   MotionRectanglesResultsEvent_jcls()
   RETURN Self

    
METHOD jm2(l_anyType, l_frame, l_motionRectangles) CLASS MotionRectanglesResultsEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_MotionRectanglesResultsEvent()
        Self:f_frame := l_frame
        ::setMotionRectangles_1( l_motionRectangles )
   RETURN Self

    
METHOD getMotionRectangles_0() CLASS MotionRectanglesResultsEvent
        RETURN Self:f_motionRectangles

    
METHOD setMotionRectangles_1(l_motionRectangles) CLASS MotionRectanglesResultsEvent
        Self:f_motionRectangles := l_motionRectangles
    RETURN NIL

    
METHOD getFrame_0() CLASS MotionRectanglesResultsEvent
        RETURN Self:f_frame



