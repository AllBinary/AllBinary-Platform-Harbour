// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture
#include "hbclass.ch"

CREATE CLASS MotionGestureToMotionGestureActi_f3df488e41 INHERIT JObject
   VAR f_list
   VAR f_motionGestureAction
   MESSAGE initFields_MotionGestureToMotion_6bfd546d15 METHOD jm1()
   MESSAGE jinit_MotionGestureToMotionGestu_622fe35baf METHOD jm2(l_list, l_commandAction)
   METHOD getMotionGesture_0()
   METHOD setMotionGestures_1(l_list)
   METHOD getCommandAction_0()
   MESSAGE setMotionGestureAction_1 METHOD jm3(l_commandAction)
   MESSAGE isMotionGestureArrayEquals_1 METHOD jm4(l_aList)
ENDCLASS

CREATE CLASS MotionGestureToMotionGestureActi_f3df488e41_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionGestureToMotionGestureActi_f3df488e41_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionGestureToMotionGestureActi_f3df488e41_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionGestureToMotionGestureActi_f3df488e41_jstatics
   RETURN Self

METHOD jm1() CLASS MotionGestureToMotionGestureActi_f3df488e41
   MotionGestureToMotionGestureActi_f3df488e41_jcls()
   RETURN Self

    
METHOD jm2(l_list, l_commandAction) CLASS MotionGestureToMotionGestureActi_f3df488e41
   ::JObject:jinit_JObject_0()
   ::initFields_MotionGestureToMotion_6bfd546d15()
        Self:f_list := l_list
        Self:f_motionGestureAction := l_commandAction
   RETURN Self

    
METHOD getMotionGesture_0() CLASS MotionGestureToMotionGestureActi_f3df488e41
        RETURN Self:f_list

    
METHOD setMotionGestures_1(l_list) CLASS MotionGestureToMotionGestureActi_f3df488e41
        Self:f_list := l_list
    RETURN NIL

    
METHOD getCommandAction_0() CLASS MotionGestureToMotionGestureActi_f3df488e41
        RETURN Self:f_motionGestureAction

    
METHOD jm3(l_commandAction) CLASS MotionGestureToMotionGestureActi_f3df488e41
        Self:f_motionGestureAction := l_commandAction
    RETURN NIL

    
METHOD jm4(l_aList) CLASS MotionGestureToMotionGestureActi_f3df488e41
   LOCAL l_size, l_i, jvforN67109
        l_size := l_aList:size_0()
        IF ( Self:f_list:size_0() != l_size )
            RETURN .F.
        ENDIF
        l_i := JR_I32( l_size - 1 )
        jvforN67109 := .T.
        DO WHILE IIF( jvforN67109, ( jvforN67109 := .F., .T. ), ( l_i--, .T. ) ) .AND. ( ( l_i >= 0 ) )
            IF ( ! JR_Eq( l_aList:f_objectArray[ l_i + 1 ], Self:f_list:f_objectArray[ l_i + 1 ] ) )
                RETURN .F.
            ENDIF
        ENDDO
        RETURN .T.



