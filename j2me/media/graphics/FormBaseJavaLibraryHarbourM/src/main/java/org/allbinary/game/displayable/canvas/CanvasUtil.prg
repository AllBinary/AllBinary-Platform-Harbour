// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS CanvasUtil INHERIT JObject
   METHOD initFields_CanvasUtil()
   METHOD jinit_CanvasUtil_0()
ENDCLASS

CREATE CLASS CanvasUtil_jstatics
   METHOD jclinit()
   METHOD getKeyName_1(l_key)
ENDCLASS

FUNCTION CanvasUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasUtil_jstatics
   RETURN Self

METHOD initFields_CanvasUtil() CLASS CanvasUtil
   CanvasUtil_jcls()
   RETURN Self

    
METHOD jinit_CanvasUtil_0() CLASS CanvasUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasUtil()
   RETURN Self

    
METHOD getKeyName_1(l_key) CLASS CanvasUtil_jstatics
   LOCAL l_commonPhoneStrings
        l_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
        IF ( JR_Eq( l_key, Canvas_jcls():f_UP ) )
            RETURN l_commonPhoneStrings:f_UP
        ELSEIF ( JR_Eq( l_key, Canvas_jcls():f_DOWN ) )
            RETURN l_commonPhoneStrings:f_DOWN
        ELSEIF ( JR_Eq( l_key, Canvas_jcls():f_RIGHT ) )
            RETURN l_commonPhoneStrings:f_RIGHT
        ELSEIF ( JR_Eq( l_key, Canvas_jcls():f_LEFT ) )
            RETURN l_commonPhoneStrings:f_LEFT
        ELSEIF ( JR_Eq( l_key, Canvas_jcls():f_FIRE ) )
            RETURN l_commonPhoneStrings:f_FIRE
        ENDIF
        RETURN e"UNKNOWN KEY"



