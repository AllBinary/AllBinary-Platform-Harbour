// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include "hbclass.ch"

CREATE CLASS BaseScalable INHERIT JObject
   METHOD initFields_BaseScalable()
   METHOD jifaces()
   METHOD jinit_BaseScalable_0()
   METHOD getRatio_1(l_ratio)
   METHOD getLeft_1(l_xOffset)
   METHOD getTop_1(l_yOffset)
   METHOD scale_1(l_ratio)
ENDCLASS

CREATE CLASS BaseScalable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseScalable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseScalable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseScalable_jstatics
   RETURN Self

METHOD initFields_BaseScalable() CLASS BaseScalable
   BaseScalable_jcls()
   RETURN Self

METHOD jifaces() CLASS BaseScalable
   RETURN " ScalableListener " + ::JObject:jifaces()

METHOD jinit_BaseScalable_0() CLASS BaseScalable
   ::JObject:jinit_JObject_0()
   ::initFields_BaseScalable()
   RETURN Self

    
METHOD getRatio_1(l_ratio) CLASS BaseScalable
        RETURN 1.0

    
METHOD getLeft_1(l_xOffset) CLASS BaseScalable
        RETURN JR_I32( - ( 1 ) )

    
METHOD getTop_1(l_yOffset) CLASS BaseScalable
        RETURN JR_I32( - ( 1 ) )

    
METHOD scale_1(l_ratio) CLASS BaseScalable
    RETURN NIL



