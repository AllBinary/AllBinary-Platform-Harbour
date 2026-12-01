// Generated Code Do Not Modify
// package org.allbinary.game.paint.help
#include "hbclass.ch"

CREATE CLASS UpdateMyFontProperties INHERIT JObject
   VAR f_actionStringArray
   VAR f_keymappingBeginWidthArray
   VAR f_actionStringDeltaXArray
   VAR f_inputDeltaXArray
   VAR f_sepArray
   VAR f_sepWidthArray
   VAR f_charHeight INIT 0
   METHOD initFields_UpdateMyFontProperties()
   METHOD jinit_UpdateMyFontProperties_0()
ENDCLASS

CREATE CLASS UpdateMyFontProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateMyFontProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateMyFontProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateMyFontProperties_jstatics
   RETURN Self

METHOD initFields_UpdateMyFontProperties() CLASS UpdateMyFontProperties
   UpdateMyFontProperties_jcls()
    ::f_actionStringArray := StringUtil_jcls():getInstance_0():getArrayInstance_0()
    ::f_keymappingBeginWidthArray := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY
    ::f_actionStringDeltaXArray := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY
    ::f_inputDeltaXArray := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY
    ::f_sepArray := StringUtil_jcls():getInstance_0():f_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS
    ::f_sepWidthArray := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY
   RETURN Self

METHOD jinit_UpdateMyFontProperties_0() CLASS UpdateMyFontProperties
   ::JObject:jinit_JObject_0()
   ::initFields_UpdateMyFontProperties()
   RETURN Self



