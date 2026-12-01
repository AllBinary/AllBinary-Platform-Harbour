// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS SelectableTextItem INHERIT ABTextItem
   METHOD initFields_SelectableTextItem()
   METHOD jinit_SelectableTextItem_5(l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD isFocusable_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS SelectableTextItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectableTextItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectableTextItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectableTextItem_jstatics
   RETURN Self

METHOD initFields_SelectableTextItem() CLASS SelectableTextItem
   SelectableTextItem_jcls()
   RETURN Self

    
METHOD jinit_SelectableTextItem_5(l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor) CLASS SelectableTextItem
        ::ABTextItem:jinit_ABTextItem_5( l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_SelectableTextItem()
   RETURN Self

    
METHOD isFocusable_0() CLASS SelectableTextItem
        RETURN .T.

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS SelectableTextItem
   LOCAL l_stringComponent
        Self:f_myFontProcessor:process_1( l_graphics )
        l_stringComponent := ::getLabelStringComponent_0()
        IF ( l_stringComponent != NIL )
            l_graphics:setColor_1( l_stringComponent:getForegroundBasicColor_0():intValue_0() )
        ENDIF
        l_graphics:drawString_4( ::getLabel_0(), JR_I32( l_x + 2 ), l_y, 0 )
    RETURN NIL



