// Generated Code Do Not Modify
// package org.allbinary.emulator.device
#include "hbclass.ch"

CREATE CLASS TrueTypeFontUtilBase INHERIT JObject
   METHOD initFields_TrueTypeFontUtilBase()
   METHOD jinit_TrueTypeFontUtilBase_1(l_scale)
   METHOD getAsTextureSize_1(l_textureSize)
   METHOD getCellSize_1(l_cellSize)
ENDCLASS

CREATE CLASS TrueTypeFontUtilBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TrueTypeFontUtilBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrueTypeFontUtilBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrueTypeFontUtilBase_jstatics
   RETURN Self

METHOD initFields_TrueTypeFontUtilBase() CLASS TrueTypeFontUtilBase
   TrueTypeFontUtilBase_jcls()
   RETURN Self

    
METHOD jinit_TrueTypeFontUtilBase_1(l_scale) CLASS TrueTypeFontUtilBase
   ::JObject:jinit_JObject_0()
   ::initFields_TrueTypeFontUtilBase()
   RETURN Self

    
METHOD getAsTextureSize_1(l_textureSize) CLASS TrueTypeFontUtilBase
        RETURN JR_I32( - ( 1 ) )

    
METHOD getCellSize_1(l_cellSize) CLASS TrueTypeFontUtilBase
        RETURN JR_I32( - ( 1 ) )



