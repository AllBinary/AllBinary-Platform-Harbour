// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS AllBinaryCustomCustomItem INHERIT ABCustomItem
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   METHOD initFields_AllBinaryCustomCustomItem()
   METHOD jifaces()
   METHOD jinit_AllBinaryCustomCustomItem_3(l_label, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD updateMeasurement_1(l_graphics)
ENDCLASS

CREATE CLASS AllBinaryCustomCustomItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryCustomCustomItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryCustomCustomItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryCustomCustomItem_jstatics
   RETURN Self

METHOD initFields_AllBinaryCustomCustomItem() CLASS AllBinaryCustomCustomItem
   AllBinaryCustomCustomItem_jcls()
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
   RETURN Self

METHOD jifaces() CLASS AllBinaryCustomCustomItem
   RETURN " UpdateMyFontInterface " + ::ABCustomItem:jifaces()

    
METHOD jinit_AllBinaryCustomCustomItem_3(l_label, l_backgroundBasicColor, l_foregroundBasicColor) CLASS AllBinaryCustomCustomItem
        ::ABCustomItem:jinit_ABCustomItem_3( l_label, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_AllBinaryCustomCustomItem()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS AllBinaryCustomCustomItem
    RETURN NIL



