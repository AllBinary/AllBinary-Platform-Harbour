// Generated Code Do Not Modify
// package org.allbinary.graphics.draw
#include "hbclass.ch"

CREATE CLASS DrawStringUtil INHERIT JObject
   VAR f_EMPTY_STRING
   VAR f_anchor INIT 0
   METHOD initFields_DrawStringUtil()
   METHOD jinit_DrawStringUtil_0()
   METHOD drawCenterString_6(l_graphics, l_string, l_offset, l_length, l_x, l_y)
   METHOD drawCenterStrings_6(l_graphics, l_stringArray, l_maxWidth, l_charHeight, l_x, l_y)
ENDCLASS

CREATE CLASS DrawStringUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DrawStringUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DrawStringUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DrawStringUtil_jstatics
    ::f_instance := DrawStringUtil():jinit_DrawStringUtil_0()
   RETURN Self

METHOD initFields_DrawStringUtil() CLASS DrawStringUtil
   DrawStringUtil_jcls()
    ::f_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

METHOD jinit_DrawStringUtil_0() CLASS DrawStringUtil
   ::JObject:jinit_JObject_0()
   ::initFields_DrawStringUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS DrawStringUtil_jstatics
        RETURN DrawStringUtil_jcls():f_instance

    
METHOD drawCenterString_6(l_graphics, l_string, l_offset, l_length, l_x, l_y) CLASS DrawStringUtil
   LOCAL l_width, jvcN68672, l_e
        l_width := (hb_bitShift( l_graphics:getFont_0():substringWidth_3( l_string, l_offset, l_length ), - hb_bitAnd( 1, 31 ) ))
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_graphics:drawSubstring_6( l_string, l_offset, l_length, JR_I32( l_x - l_width ), l_y, Self:f_anchor )
        RECOVER USING jvcN68672
            IF ValType( jvcN68672 ) != "C"
                jvcN68672 := JR_Caught( jvcN68672 )
                IF JR_InstanceOf( jvcN68672, "Exception" )
                l_e := jvcN68672
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"Exception: stringLength: " ):appendint_1( l_string:length_0() ):append_1( e" offset: " ):appendint_1( l_offset ):append_1( e" currentLength: " ):appendint_1( l_length ):toString_0(), Self, e"drawCenterString" )
                ELSE
                    Break( jvcN68672 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD drawCenterStrings_6(l_graphics, l_stringArray, l_maxWidth, l_charHeight, l_x, l_y) CLASS DrawStringUtil
   LOCAL l_extraLines, l_index, jvforN69128, l_string, l_width, l_minTotalLines, l_linePortion, l_offset, l_currentLength, l_size
        l_extraLines := 0
        l_index := 0
        jvforN69128 := .T.
        DO WHILE IIF( jvforN69128, ( jvforN69128 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_stringArray ) ) )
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
                    ::drawCenterString_6( l_graphics, l_string, l_offset, l_currentLength, l_x, JR_I32( l_y + (JR_I32( (JR_I32( l_index + ( l_extraLines++ ) )) * l_charHeight )) ) )
                    l_offset := JR_I32( l_offset + l_currentLength )
                    l_currentLength := l_linePortion
                ENDDO
                l_extraLines--
            ENDIF
        ENDDO
    RETURN NIL



