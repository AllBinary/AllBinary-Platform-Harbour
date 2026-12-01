// Generated Code Do Not Modify
// package org.allbinary.graphics.font
#include "hbclass.ch"

CREATE CLASS UpdateMyFontProcessor INHERIT MyFontProcessor
   VAR f_updateMeasurementProcessor
   METHOD initFields_UpdateMyFontProcessor()
   METHOD jinit_UpdateMyFontProcessor_1(l_keyValueDrawCharArray)
   METHOD process_1(l_graphics)
ENDCLASS

CREATE CLASS UpdateMyFontProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateMyFontProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateMyFontProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateMyFontProcessor_jstatics
   RETURN Self

METHOD initFields_UpdateMyFontProcessor() CLASS UpdateMyFontProcessor
   UpdateMyFontProcessor_jcls()
   RETURN Self

    
METHOD jinit_UpdateMyFontProcessor_1(l_keyValueDrawCharArray) CLASS UpdateMyFontProcessor
   ::MyFontProcessor:jinit_MyFontProcessor_0()
   ::initFields_UpdateMyFontProcessor()
        Self:f_updateMeasurementProcessor := l_keyValueDrawCharArray
   RETURN Self

    
METHOD process_1(l_graphics) CLASS UpdateMyFontProcessor
        Self:f_updateMeasurementProcessor:updateMeasurement_1( l_graphics )
    RETURN NIL



