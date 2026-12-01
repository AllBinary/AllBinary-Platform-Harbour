// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS BasicColorSetUtil INHERIT JObject
   METHOD initFields_BasicColorSetUtil()
   METHOD jinit_BasicColorSetUtil_0()
   METHOD setBasicColorP_2(l_graphics, l_basicColor)
   METHOD setBasicColorP3_3(l_graphics, l_basicColor, l_value)
ENDCLASS

CREATE CLASS BasicColorSetUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicColorSetUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicColorSetUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicColorSetUtil_jstatics
    ::f_instance := BasicColorSetUtil():jinit_BasicColorSetUtil_0()
   RETURN Self

METHOD initFields_BasicColorSetUtil() CLASS BasicColorSetUtil
   BasicColorSetUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicColorSetUtil_jstatics
        RETURN BasicColorSetUtil_jcls():f_instance

    
METHOD jinit_BasicColorSetUtil_0() CLASS BasicColorSetUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BasicColorSetUtil()
   RETURN Self

    
METHOD setBasicColorP_2(l_graphics, l_basicColor) CLASS BasicColorSetUtil
        l_graphics:setColor_1( l_basicColor:intValue_0() )
    RETURN NIL

    
METHOD setBasicColorP3_3(l_graphics, l_basicColor, l_value) CLASS BasicColorSetUtil
        l_graphics:setColor_1( l_value )
    RETURN NIL



