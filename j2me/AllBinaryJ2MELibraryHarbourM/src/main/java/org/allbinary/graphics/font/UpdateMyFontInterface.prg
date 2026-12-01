// Generated Code Do Not Modify
// package org.allbinary.graphics.font
#include "hbclass.ch"

CREATE CLASS UpdateMyFontInterface INHERIT JObject
   METHOD jinit_UpdateMyFontInterface_0()
   METHOD updateMeasurement_1(l_graphics)
ENDCLASS

CREATE CLASS UpdateMyFontInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateMyFontInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateMyFontInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateMyFontInterface_jstatics
   RETURN Self

METHOD jinit_UpdateMyFontInterface_0() CLASS UpdateMyFontInterface
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS UpdateMyFontInterface
   Break( JR_AbstractMethod( "updateMeasurement" ) )
   RETURN NIL



