// Generated Code Do Not Modify
// package org.allbinary.graphics.font
#include "hbclass.ch"

CREATE CLASS FontDebugBase INHERIT JObject
   VAR f_SET_FONT
   METHOD initFields_FontDebugBase()
   METHOD jinit_FontDebugBase_0()
   METHOD debugMetrics_4(l_currentFont, l_convertedTextSize, l_displayMetrics, l_stringBuffer)
   METHOD debugDpi_2(l_densityDpi, l_stringBuffer)
   METHOD debugDimension_4(l_currentFont, l_convertedTextSize, l_longestDimensionTotalPixels, l_stringBuffer)
ENDCLASS

CREATE CLASS FontDebugBase_jstatics
   VAR f_instanceBase
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FontDebugBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FontDebugBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FontDebugBase_jstatics
    ::f_instanceBase := FontDebugBase():jinit_FontDebugBase_0()
   RETURN Self

METHOD initFields_FontDebugBase() CLASS FontDebugBase
   FontDebugBase_jcls()
    ::f_SET_FONT := e"setFont"
   RETURN Self

METHOD jinit_FontDebugBase_0() CLASS FontDebugBase
   ::JObject:jinit_JObject_0()
   ::initFields_FontDebugBase()
   RETURN Self

    
METHOD getInstance_0() CLASS FontDebugBase_jstatics
        RETURN FontDebugBase_jcls():f_instanceBase

    
METHOD debugMetrics_4(l_currentFont, l_convertedTextSize, l_displayMetrics, l_stringBuffer) CLASS FontDebugBase
    RETURN NIL

    
METHOD debugDpi_2(l_densityDpi, l_stringBuffer) CLASS FontDebugBase
    RETURN NIL

    
METHOD debugDimension_4(l_currentFont, l_convertedTextSize, l_longestDimensionTotalPixels, l_stringBuffer) CLASS FontDebugBase
    RETURN NIL



