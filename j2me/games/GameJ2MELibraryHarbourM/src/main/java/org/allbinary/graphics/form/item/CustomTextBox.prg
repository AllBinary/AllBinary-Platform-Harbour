// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS CustomTextBox INHERIT GameCommandCanvas
   VAR f_textFieldItem
   VAR f_inputFactory
   METHOD initFields_CustomTextBox()
   METHOD jifaces()
   METHOD jinit_CustomTextBox_8(l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD submit_0()
   METHOD onEventRaw_3(l_keyCode, l_deviceId, l_repeated)
   METHOD keyPressed_1(l_keyCode)
   METHOD keyReleased_1(l_keyCode)
   METHOD keyRepeated_1(l_keyCode)
   METHOD keyPressedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId)
   METHOD paint_1(l_graphics)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD getTextFieldItem_0()
ENDCLASS

CREATE CLASS CustomTextBox_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomTextBox_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomTextBox_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomTextBox_jstatics
   RETURN Self

METHOD initFields_CustomTextBox() CLASS CustomTextBox
   CustomTextBox_jcls()
    ::f_inputFactory := InputFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CustomTextBox
   RETURN " RawKeyEventListener " + ::GameCommandCanvas:jifaces()

    
METHOD jinit_CustomTextBox_8(l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor) CLASS CustomTextBox
   LOCAL l_stringUtil, l_textFieldItem
        ::GameCommandCanvas:jinit_GameCommandCanvas_4( l_cmdListener, l_label, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_CustomTextBox()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_textFieldItem := ABTextFieldItem():jinit_ABTextFieldItem_10( Self, TextItemVisitor():jinit_TextItemVisitor_0(), l_stringUtil:f_EMPTY_STRING, l_stringUtil:f_EMPTY_STRING, l_maxSize, 0, l_stringUtil:f_EMPTY_STRING, l_font, l_backgroundBasicColor, l_foregroundBasicColor )
        l_textFieldItem:setString_1( l_text )
        Self:f_textFieldItem := l_textFieldItem
        ::setTitle_1( l_label )
   RETURN Self

    
METHOD submit_0() CLASS CustomTextBox
    RETURN NIL

    
METHOD onEventRaw_3(l_keyCode, l_deviceId, l_repeated) CLASS CustomTextBox
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_START ):appendint_1( l_keyCode ):toString_0(), Self, e"onEvent" )
        ::keyPressedByDevice_2( l_keyCode, l_deviceId )
    RETURN NIL

    
METHOD keyPressed_1(l_keyCode) CLASS CustomTextBox
        ::keyPressedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyReleased_1(l_keyCode) CLASS CustomTextBox
        ::keyReleasedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyRepeated_1(l_keyCode) CLASS CustomTextBox
        ::keyRepeatedByDevice_2( l_keyCode, 0 )
    RETURN NIL

    
METHOD keyPressedByDevice_2(l_keyCode, l_deviceId) CLASS CustomTextBox
   LOCAL l_platformKeyFactory, l_input, jvcN84482, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):appendint_1( l_keyCode ):toString_0(), Self, Self:f_gameInputStrings:f_KEY_PRESSED )
            l_platformKeyFactory := PlatformKeyFactory_jcls():getInstance_0()
            l_input := Self:f_inputFactory:getInstanceById_1( l_keyCode )
            IF l_platformKeyFactory:isSubmission_1( l_input )
                ::submit_0()
            ELSE
                Self:f_textFieldItem:keyPressed_1( l_keyCode )
            ENDIF
        RECOVER USING jvcN84482
            IF ValType( jvcN84482 ) != "C"
                jvcN84482 := JR_Caught( jvcN84482 )
                IF JR_InstanceOf( jvcN84482, "Exception" )
                l_e := jvcN84482
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_KEY_PRESSED, l_e )
                ELSE
                    Break( jvcN84482 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId) CLASS CustomTextBox
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS CustomTextBox
        l_graphics:setColor_1( Self:f_backgroundColor )
        l_graphics:fillRect_4( 0, 0, Self:f_displayInfo:getLastWidth_0(), Self:f_displayInfo:getLastHeight_0() )
        l_graphics:setColor_1( Self:f_foregroundColor )
        IF ( ! J2MEUtil_jcls():isJ2ME_0() )
            l_graphics:drawString_4( ::getTitle_0(), 8, 1, 0 )
        ENDIF
        ::paintXY_3( l_graphics, 8, JR_I32( l_graphics:getFont_0():getHeight_0() + 2 ) )
        ::GameCommandCanvas:paint_1( l_graphics )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CustomTextBox
        Self:f_textFieldItem:paintXY_3( l_graphics, l_x, l_y )
    RETURN NIL

    
METHOD getTextFieldItem_0() CLASS CustomTextBox
        RETURN Self:f_textFieldItem



