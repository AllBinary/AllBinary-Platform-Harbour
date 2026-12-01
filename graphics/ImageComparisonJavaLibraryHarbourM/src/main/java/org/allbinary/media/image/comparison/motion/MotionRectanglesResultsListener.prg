// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS MotionRectanglesResultsListener INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_MotionRectanglesResultsListener_0 METHOD jm1()
   MESSAGE onMotionRectanglesImageCompariso_0136180a9c METHOD jm2(l_motionRectanglesImageCompariso_3e67701576)
ENDCLASS

CREATE CLASS MotionRectanglesResultsListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionRectanglesResultsListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionRectanglesResultsListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionRectanglesResultsListener_jstatics
   RETURN Self

METHOD jifaces() CLASS MotionRectanglesResultsListener
   RETURN " BasicEventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS MotionRectanglesResultsListener
   RETURN Self

    
METHOD jm2(l_motionRectanglesImageCompariso_3e67701576) CLASS MotionRectanglesResultsListener
   Break( JR_AbstractMethod( "onMotionRectanglesImageCompariso_13fafeb16a" ) )
   RETURN NIL



