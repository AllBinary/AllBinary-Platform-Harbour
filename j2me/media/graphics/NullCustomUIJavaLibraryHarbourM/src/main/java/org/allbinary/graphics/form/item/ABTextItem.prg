// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS ABTextItem INHERIT AllBinaryCustomCustomItem
   METHOD initFields_ABTextItem()
   METHOD jifaces()
   METHOD jinit_ABTextItem_5(l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD keyPressed_1(l_keyCode)
   METHOD paintUnselected_3(l_graphics, l_x, l_y)
   METHOD getLabelStringComponent_0()
   METHOD getMinimumWidth_0()
   METHOD getMinimumHeight_0()
   METHOD getLabel_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS ABTextItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABTextItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABTextItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABTextItem_jstatics
   RETURN Self

METHOD initFields_ABTextItem() CLASS ABTextItem
   ABTextItem_jcls()
   RETURN Self

METHOD jifaces() CLASS ABTextItem
   RETURN " ABCustomItemInterface " + ::AllBinaryCustomCustomItem:jifaces()

    
METHOD jinit_ABTextItem_5(l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor) CLASS ABTextItem
        ::AllBinaryCustomCustomItem:jinit_AllBinaryCustomCustomItem_3( l_label, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_ABTextItem()
   RETURN Self

    
METHOD keyPressed_1(l_keyCode) CLASS ABTextItem
    RETURN NIL

    
METHOD paintUnselected_3(l_graphics, l_x, l_y) CLASS ABTextItem
    RETURN NIL

    
METHOD getLabelStringComponent_0() CLASS ABTextItem
        RETURN ABStringComponent_jcls():f_NULL_STRING_COMPONENT

    
METHOD getMinimumWidth_0() CLASS ABTextItem
        RETURN ::AllBinaryCustomCustomItem:getMinimumWidth_0()

    
METHOD getMinimumHeight_0() CLASS ABTextItem
        RETURN ::AllBinaryCustomCustomItem:getMinimumHeight_0()

    
METHOD getLabel_0() CLASS ABTextItem
        RETURN ::AllBinaryCustomCustomItem:getLabel_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS ABTextItem
        ::AllBinaryCustomCustomItem:paintXY_3( l_graphics, l_x, l_y )
    RETURN NIL



