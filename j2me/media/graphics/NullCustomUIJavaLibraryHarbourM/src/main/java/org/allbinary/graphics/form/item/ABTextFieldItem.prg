// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ABTextFieldItem INHERIT ABTextItem
   VAR f_font
   METHOD initFields_ABTextFieldItem()
   METHOD jinit_ABTextFieldItem_10(l_canvas, l_visitor, l_label, l_value, l_maxSize, l_layout, l_altText, l_font, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD getLabel_0()
   METHOD setLabel_1(l_label)
   METHOD getString_0()
   METHOD setString_1(l_string)
   METHOD setFocus_1(l_state)
   METHOD getFontHeight_0()
   METHOD setBackgroundBasicColorP_1(l_basicColor)
   METHOD setForegroundBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS ABTextFieldItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABTextFieldItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABTextFieldItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABTextFieldItem_jstatics
   RETURN Self

METHOD initFields_ABTextFieldItem() CLASS ABTextFieldItem
   ABTextFieldItem_jcls()
   RETURN Self

    
METHOD jinit_ABTextFieldItem_10(l_canvas, l_visitor, l_label, l_value, l_maxSize, l_layout, l_altText, l_font, l_backgroundBasicColor, l_foregroundBasicColor) CLASS ABTextFieldItem
        ::ABTextItem:jinit_ABTextItem_5( l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_ABTextFieldItem()
        Self:f_font := l_font
   RETURN Self

    
METHOD getLabel_0() CLASS ABTextFieldItem
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD setLabel_1(l_label) CLASS ABTextFieldItem
    RETURN NIL

    
METHOD getString_0() CLASS ABTextFieldItem
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD setString_1(l_string) CLASS ABTextFieldItem
    RETURN NIL

    
METHOD setFocus_1(l_state) CLASS ABTextFieldItem
    RETURN NIL

    
METHOD getFontHeight_0() CLASS ABTextFieldItem
        RETURN Self:f_font:getHeight_0()

    
METHOD setBackgroundBasicColorP_1(l_basicColor) CLASS ABTextFieldItem
    RETURN NIL

    
METHOD setForegroundBasicColorP_1(l_basicColor) CLASS ABTextFieldItem
    RETURN NIL



