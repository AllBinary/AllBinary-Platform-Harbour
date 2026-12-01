// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer
#include "hbclass.ch"

CREATE CLASS CompleteMotionGestureListenerInterface INHERIT JObject
   MESSAGE jinit_CompleteMotionGestureListe_256789bc66 METHOD jm1()
   MESSAGE onMotionGestureCompleted_1 METHOD jm2(l_list)
ENDCLASS

CREATE CLASS CompleteMotionGestureListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompleteMotionGestureListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompleteMotionGestureListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompleteMotionGestureListenerInterface_jstatics
   RETURN Self

METHOD jm1() CLASS CompleteMotionGestureListenerInterface
   RETURN Self

    
METHOD jm2(l_list) CLASS CompleteMotionGestureListenerInterface
   Break( JR_AbstractMethod( "onMotionGestureCompleted" ) )
   RETURN NIL



