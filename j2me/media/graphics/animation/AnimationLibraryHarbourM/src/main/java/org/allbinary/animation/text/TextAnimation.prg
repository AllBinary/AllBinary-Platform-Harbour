// Generated Code Do Not Modify
// package org.allbinary.animation.text
#include "hbclass.ch"

CREATE CLASS TextAnimation INHERIT IndexedAnimation
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_textArrayP
   VAR f_anchor INIT 0
   VAR f_fontHeight INIT 0
   VAR f_offsetY INIT 0
   VAR f_textChangeListener
   METHOD initFields_TextAnimation()
   METHOD jifaces()
   METHOD jinit_TextAnimation_2(l_text, l_animationBehavior)
   METHOD updateMeasurement_1(l_graphics)
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintXYNoUpdate_3(l_graphics, l_x, l_y)
   METHOD setTextWithOnMeasure_2(l_text, l_textChangeListener)
   METHOD setText_1(l_text)
   METHOD getTextArray_0()
   METHOD getFontHeight_0()
ENDCLASS

CREATE CLASS TextAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TextAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TextAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TextAnimation_jstatics
   RETURN Self

METHOD initFields_TextAnimation() CLASS TextAnimation
   TextAnimation_jcls()
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_textArrayP := StringUtil_jcls():getInstance_0():f_ONE_EMPTY_STRING_ARRAY
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
    ::f_fontHeight := 0
    ::f_offsetY := 0
    ::f_textChangeListener := TextChangeListener_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TextAnimation
   RETURN " UpdateMyFontInterface " + ::IndexedAnimation:jifaces()

    
METHOD jinit_TextAnimation_2(l_text, l_animationBehavior) CLASS TextAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_TextAnimation()
        ::setText_1( l_text )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS TextAnimation
   LOCAL l_font, l_adjustedFontHeight
        l_font := l_graphics:getFont_0()
        Self:f_fontHeight := l_font:getHeight_0()
        l_adjustedFontHeight := JR_D2I( ( - ( (( JR_D( Self:f_fontHeight ) * 2.00 )) ) ) )
        Self:f_offsetY := IIF( SWTJOGLProcessor_jcls():getInstance_0():isJOGL_0(), l_adjustedFontHeight, 0 )
        Self:f_textChangeListener:onMeasure_0()
        Self:f_textChangeListener := TextChangeListener_jcls():getInstance_0()
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD nextFrame_0() CLASS TextAnimation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS TextAnimation
        Self:f_myFontProcessor:process_1( l_graphics )
        ::paintXYNoUpdate_3( l_graphics, l_x, l_y )
    RETURN NIL

    
METHOD paintXYNoUpdate_3(l_graphics, l_x, l_y) CLASS TextAnimation
   LOCAL l_size, l_index, jvforN77371
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
        l_size := Len( Self:f_textArrayP )
        l_index := 0
        jvforN77371 := .T.
        DO WHILE IIF( jvforN77371, ( jvforN77371 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_graphics:drawString_4( Self:f_textArrayP[ l_index + 1 ], l_x, JR_I32( JR_I32( l_y + Self:f_offsetY ) + (JR_I32( l_index * Self:f_fontHeight )) ), Self:f_anchor )
        ENDDO
    RETURN NIL

    
METHOD setTextWithOnMeasure_2(l_text, l_textChangeListener) CLASS TextAnimation
        ::setText_1( l_text )
        Self:f_textChangeListener := l_textChangeListener
    RETURN NIL

    
METHOD setText_1(l_text) CLASS TextAnimation
   LOCAL l_list, l_index, l_startIndex, l_endIndex, l_textArray, l_size, jvforN78446
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        IF ( l_text:length_0() > 0 )
            l_index := 0
            l_startIndex := 0
            l_endIndex := 0
            DO WHILE ( l_index >= 0 )
                l_startIndex := l_index
                l_index := l_text:indexOf_2( 10, l_startIndex )
                l_endIndex := l_index
                IF ( l_index < 0 )
                    l_endIndex := l_text:length_0()
                ENDIF
                l_list:add_1( l_text:substring_2( l_startIndex, l_endIndex ) )
                IF ( l_index < 0 )
                    EXIT
                ENDIF
                l_index++
            ENDDO
        ENDIF
        IF ( l_list:size_0() > 0 )
            l_textArray := JR_NewArray( l_list:size_0(), NIL )
            l_size := l_list:size_0()
            l_index := 0
            jvforN78446 := .T.
            DO WHILE IIF( jvforN78446, ( jvforN78446 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_textArray[ l_index + 1 ] := l_list:get_1( l_index )
            ENDDO
            Self:f_textArrayP := l_textArray
        ELSE
            Self:f_textArrayP := StringUtil_jcls():getInstance_0():f_ONE_EMPTY_STRING_ARRAY
        ENDIF
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD getTextArray_0() CLASS TextAnimation
        RETURN Self:f_textArrayP

    
METHOD getFontHeight_0() CLASS TextAnimation
        RETURN Self:f_fontHeight



