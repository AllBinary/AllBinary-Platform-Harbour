// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS ColorUtil INHERIT JObject
   METHOD initFields_ColorUtil()
   METHOD jinit_ColorUtil_0()
   METHOD isGreyishOrWhiteLike_1(l_color)
   METHOD isDark_1(l_color)
ENDCLASS

CREATE CLASS ColorUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ColorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorUtil_jstatics
    ::f_instance := ColorUtil():jinit_ColorUtil_0()
   RETURN Self

METHOD initFields_ColorUtil() CLASS ColorUtil
   ColorUtil_jcls()
   RETURN Self

METHOD jinit_ColorUtil_0() CLASS ColorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ColorUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ColorUtil_jstatics
        RETURN ColorUtil_jcls():f_instance

    
METHOD isGreyishOrWhiteLike_1(l_color) CLASS ColorUtil
        IF ( ( ( Math_jcls():abs_1( JR_I32( l_color:getRed_0() - l_color:getGreen_0() ) ) > 20 ) .OR. ( Math_jcls():abs_1( JR_I32( l_color:getRed_0() - l_color:getBlue_0() ) ) > 20 ) ) .OR. ( Math_jcls():abs_1( JR_I32( l_color:getGreen_0() - l_color:getBlue_0() ) ) > 20 ) )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD isDark_1(l_color) CLASS ColorUtil
        IF ( ( ( l_color:getRed_0() < 0x77 ) .AND. ( l_color:getRed_0() < 0x77 ) ) .AND. ( l_color:getRed_0() < 0x77 ) )
            RETURN .T.
        ENDIF
        RETURN .F.



