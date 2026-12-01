// Generated Code Do Not Modify
// package org.allbinary.animation.text
#include "hbclass.ch"

CREATE CLASS CustomTextBox2 INHERIT CustomTextBox
   METHOD initFields_CustomTextBox2()
   METHOD jinit_CustomTextBox2_8(l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor)
ENDCLASS

CREATE CLASS CustomTextBox2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomTextBox2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomTextBox2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomTextBox2_jstatics
   RETURN Self

METHOD initFields_CustomTextBox2() CLASS CustomTextBox2
   CustomTextBox2_jcls()
   RETURN Self

    
METHOD jinit_CustomTextBox2_8(l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor) CLASS CustomTextBox2
        ::CustomTextBox:jinit_CustomTextBox_8( l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_CustomTextBox2()
        ::getTextFieldItem_0():setFocus_1( .T. )
   RETURN Self



