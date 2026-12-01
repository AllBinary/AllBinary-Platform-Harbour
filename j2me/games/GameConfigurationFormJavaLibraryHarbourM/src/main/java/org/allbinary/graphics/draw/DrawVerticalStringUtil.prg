// Generated Code Do Not Modify
// package org.allbinary.graphics.draw
#include "hbclass.ch"

CREATE CLASS DrawVerticalStringUtil INHERIT JObject
   VAR f_EMPTY_STRING
   VAR f_anchor INIT 0
   VAR f_charHeight INIT 0
   VAR f_offsetY INIT 0
   VAR f_offsetXArray
   METHOD initFields_DrawVerticalStringUtil()
   METHOD jinit_DrawVerticalStringUtil_0()
   METHOD updateMeasurement_2(l_graphics, l_string)
   METHOD paintVerticle_5(l_graphics, l_string, l_x, l_y, l_anchor)
   METHOD drawCenterString_6(l_graphics, l_string, l_offset, l_length, l_x, l_y)
   METHOD drawCenterStrings_5(l_graphics, l_stringArray, l_maxWidth, l_x, l_y)
ENDCLASS

CREATE CLASS DrawVerticalStringUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DrawVerticalStringUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DrawVerticalStringUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DrawVerticalStringUtil_jstatics
    ::f_instance := DrawVerticalStringUtil():jinit_DrawVerticalStringUtil_0()
   RETURN Self

METHOD initFields_DrawVerticalStringUtil() CLASS DrawVerticalStringUtil
   DrawVerticalStringUtil_jcls()
    ::f_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
    ::f_offsetXArray := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY
   RETURN Self

METHOD jinit_DrawVerticalStringUtil_0() CLASS DrawVerticalStringUtil
   ::JObject:jinit_JObject_0()
   ::initFields_DrawVerticalStringUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS DrawVerticalStringUtil_jstatics
        RETURN DrawVerticalStringUtil_jcls():f_instance

    
METHOD updateMeasurement_2(l_graphics, l_string) CLASS DrawVerticalStringUtil
   LOCAL l_openGLFeatureUtil, l_font, l_size, l_aChar, l_offsetXArray, l_index, jvforN69186
        l_openGLFeatureUtil := OpenGLFeatureUtil_jcls():getInstance_0()
        l_font := l_graphics:getFont_0()
        Self:f_charHeight := l_font:getHeight_0()
        Self:f_offsetY := 0
        IF J2MEUtil_jcls():isHTML_0()
            Self:f_charHeight := JR_I32( Self:f_charHeight + 1 )
        ELSEIF l_openGLFeatureUtil:isAnyThreed_0()
            Self:f_charHeight := JR_I32( Self:f_charHeight + 2 )
            IF AndroidUtil_jcls():isAndroid_0()
            ELSE
                Self:f_offsetY := JR_I32( 2 + (JR_IDiv( JR_I32( Self:f_charHeight * 2 ), 3 )) )
            ENDIF
        ENDIF
        l_size := l_string:length_0()
        l_aChar := 0
        l_offsetXArray := JR_NewArray( l_size, 0 )
        l_index := JR_I32( l_size - 1 )
        jvforN69186 := .T.
        DO WHILE IIF( jvforN69186, ( jvforN69186 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_aChar := l_string:charAt_1( l_index )
            IF l_openGLFeatureUtil:isAnyThreed_0()
                l_offsetXArray[ l_index + 1 ] := JR_IDiv( l_font:charWidth_1( l_aChar ), 2 )
            ENDIF
        ENDDO
        Self:f_offsetXArray := l_offsetXArray
    RETURN NIL

    
METHOD paintVerticle_5(l_graphics, l_string, l_x, l_y, l_anchor) CLASS DrawVerticalStringUtil
   LOCAL l_size, l_aChar, l_index, jvforN69579
        l_size := l_string:length_0()
        l_aChar := 0
        l_index := JR_I32( l_size - 1 )
        jvforN69579 := .T.
        DO WHILE IIF( jvforN69579, ( jvforN69579 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_aChar := l_string:charAt_1( l_index )
            l_graphics:drawChar_4( l_aChar, JR_I32( l_x + Self:f_offsetXArray[ l_index + 1 ] ), JR_I32( JR_I32( l_y + (JR_I32( Self:f_charHeight * l_index )) ) + Self:f_offsetY ), l_anchor )
        ENDDO
    RETURN NIL

    
METHOD drawCenterString_6(l_graphics, l_string, l_offset, l_length, l_x, l_y) CLASS DrawVerticalStringUtil
   LOCAL l_width, jvcN70069, l_e
        l_width := (hb_bitShift( l_graphics:getFont_0():substringWidth_3( l_string, l_offset, l_length ), - hb_bitAnd( 1, 31 ) ))
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_graphics:drawSubstring_6( l_string, l_offset, l_length, JR_I32( l_x - l_width ), l_y, Self:f_anchor )
        RECOVER USING jvcN70069
            IF ValType( jvcN70069 ) != "C"
                jvcN70069 := JR_Caught( jvcN70069 )
                IF JR_InstanceOf( jvcN70069, "Exception" )
                l_e := jvcN70069
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"Exception: stringLength: " ):appendint_1( l_string:length_0() ):append_1( e" offset: " ):appendint_1( l_offset ):append_1( e" currentLength: " ):appendint_1( l_length ):toString_0(), Self, e"drawCenterString" )
                ELSE
                    Break( jvcN70069 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD drawCenterStrings_5(l_graphics, l_stringArray, l_maxWidth, l_x, l_y) CLASS DrawVerticalStringUtil
   LOCAL l_extraLines, l_index, jvforN70525, l_string, l_width, l_minTotalLines, l_linePortion, l_offset, l_currentLength, l_size
        l_extraLines := 0
        l_index := 0
        jvforN70525 := .T.
        DO WHILE IIF( jvforN70525, ( jvforN70525 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_stringArray ) ) )
            l_string := l_stringArray[ l_index + 1 ]
            IF ( ! JR_Eq( l_string, Self:f_EMPTY_STRING ) )
                l_width := l_graphics:getFont_0():stringWidth_1( l_string )
                l_minTotalLines := 1
                IF ( l_width > l_maxWidth )
                    l_minTotalLines := JR_I32( (JR_IDiv( l_width, l_maxWidth )) + 1 )
                ENDIF
                l_linePortion := JR_IDiv( l_string:length_0(), l_minTotalLines )
                l_offset := 0
                l_currentLength := l_linePortion
                l_size := l_string:length_0()
                DO WHILE ( l_offset < l_size )
                    IF ( JR_I32( l_offset + l_currentLength ) > l_size )
                        l_currentLength := JR_I32( l_size - l_offset )
                    ENDIF
                    IF ( JR_I32( l_offset + l_currentLength ) != l_size )
                        DO WHILE ( ( l_currentLength > 0 ) .AND. ( l_stringArray[ l_index + 1 ]:charAt_1( JR_I32( l_offset + l_currentLength ) ) != 32 ) )
                            l_currentLength--
                        ENDDO
                        IF ( l_currentLength <= 4 )
                            l_currentLength := l_linePortion
                        ENDIF
                    ENDIF
                    ::drawCenterString_6( l_graphics, l_string, l_offset, l_currentLength, l_x, JR_I32( l_y + (JR_I32( (JR_I32( l_index + ( l_extraLines++ ) )) * Self:f_charHeight )) ) )
                    l_offset := JR_I32( l_offset + l_currentLength )
                    l_currentLength := l_linePortion
                ENDDO
                l_extraLines--
            ENDIF
        ENDDO
    RETURN NIL



