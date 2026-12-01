// Generated Code Do Not Modify
// package org.allbinary.animation.text
#include "hbclass.ch"

CREATE CLASS CustomTextBoxIndexedAnimation INHERIT IndexedAnimation
   VAR f_customTextBox
   VAR f_lastText
   VAR f_hasChanged INIT .F.
   VAR f_textChangeListener
   MESSAGE initFields_CustomTextBoxIndexedAnimation METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CustomTextBoxIndexedAnimation_1 METHOD jm2(l_customTextBox)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD setBackgroundBasicColorP_1(l_basicColor)
   METHOD setTextWithOnMeasure_2(l_text, l_textChangeListener)
   METHOD updateMeasurement_1(l_graphics)
   METHOD setText_1(l_text)
   METHOD getText_0()
   METHOD onEventRaw_3(l_keyCode, l_deviceId, l_repeated)
   METHOD getFontHeight_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
   METHOD getWidth_0()
ENDCLASS

CREATE CLASS CustomTextBoxIndexedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomTextBoxIndexedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomTextBoxIndexedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomTextBoxIndexedAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS CustomTextBoxIndexedAnimation
   CustomTextBoxIndexedAnimation_jcls()
    ::f_lastText := StringUtil_jcls():getInstance_0():f_INIT_STRING
    ::f_hasChanged := .T.
    ::f_textChangeListener := TextChangeListener_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CustomTextBoxIndexedAnimation
   RETURN " RawKeyEventListener UpdateMyFontInterface TextInterface " + ::IndexedAnimation:jifaces()

    
METHOD jm2(l_customTextBox) CLASS CustomTextBoxIndexedAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( AnimationBehavior_jcls():getInstance_0() )
        ::initFields_CustomTextBoxIndexedAnimation()
        Self:f_customTextBox := l_customTextBox
   RETURN Self

    
METHOD setBasicColorP_1(l_basicColor) CLASS CustomTextBoxIndexedAnimation
        Self:f_customTextBox:getTextFieldItem_0():setForegroundBasicColorP_1( l_basicColor )
    RETURN NIL

    
METHOD setBackgroundBasicColorP_1(l_basicColor) CLASS CustomTextBoxIndexedAnimation
        Self:f_customTextBox:getTextFieldItem_0():setBackgroundBasicColorP_1( l_basicColor )
    RETURN NIL

    
METHOD setTextWithOnMeasure_2(l_text, l_textChangeListener) CLASS CustomTextBoxIndexedAnimation
        ::setText_1( l_text )
        Self:f_textChangeListener := l_textChangeListener
    RETURN NIL

    
METHOD updateMeasurement_1(l_graphics) CLASS CustomTextBoxIndexedAnimation
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_textChangeListener:onMeasure_0()
        Self:f_textChangeListener := TextChangeListener_jcls():getInstance_0()
    RETURN NIL

    
METHOD setText_1(l_text) CLASS CustomTextBoxIndexedAnimation
        IF ( ! JR_Eq( Self:f_lastText, l_text ) )
            Self:f_hasChanged := .T.
            Self:f_lastText := l_text
            Self:f_customTextBox:getTextFieldItem_0():setString_1( l_text )
        ENDIF
    RETURN NIL

    
METHOD getText_0() CLASS CustomTextBoxIndexedAnimation
        RETURN Self:f_customTextBox:getTextFieldItem_0():getString_0()

    
METHOD onEventRaw_3(l_keyCode, l_deviceId, l_repeated) CLASS CustomTextBoxIndexedAnimation
        Self:f_customTextBox:onEventRaw_3( l_keyCode, l_deviceId, l_repeated )
    RETURN NIL

    
METHOD getFontHeight_0() CLASS CustomTextBoxIndexedAnimation
        RETURN Self:f_customTextBox:getTextFieldItem_0():getFontHeight_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CustomTextBoxIndexedAnimation
        Self:f_customTextBox:paintXY_3( l_graphics, l_x, l_y )
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS CustomTextBoxIndexedAnimation
    RETURN NIL

    
METHOD getWidth_0() CLASS CustomTextBoxIndexedAnimation
        RETURN ::IndexedAnimation:getWidth_0()



