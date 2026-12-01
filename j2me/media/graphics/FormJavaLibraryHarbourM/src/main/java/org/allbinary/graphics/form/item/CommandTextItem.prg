// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS CommandTextItem INHERIT ABTextItem
   VAR f_command
   METHOD initFields_CommandTextItem()
   METHOD jinit_CommandTextItem_5(l_command, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD isFocusable_0()
   METHOD getCommand_0()
ENDCLASS

CREATE CLASS CommandTextItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CommandTextItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommandTextItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommandTextItem_jstatics
   RETURN Self

METHOD initFields_CommandTextItem() CLASS CommandTextItem
   CommandTextItem_jcls()
   RETURN Self

    
METHOD jinit_CommandTextItem_5(l_command, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor) CLASS CommandTextItem
        ::ABTextItem:jinit_ABTextItem_5( l_command:getLabel_0(), l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_CommandTextItem()
        Self:f_command := l_command
   RETURN Self

    
METHOD isFocusable_0() CLASS CommandTextItem
        RETURN .T.

    
METHOD getCommand_0() CLASS CommandTextItem
        RETURN Self:f_command



