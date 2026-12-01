// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS SpriteSplitterUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonSeps
   VAR f_commonStrings
   VAR f_ANIMATIONS_LABELS
   VAR f_DIRECTIONAL_ANIMATIONS
   VAR f_HORIZONTAL_ANIMATIONS
   VAR f_HORIZONTAL_SPRITE
   VAR f_ROW_NAME
   VAR f__ROW
   METHOD initFields_SpriteSplitterUtil()
   METHOD jinit_SpriteSplitterUtil_0()
   METHOD process_9(l_imageProcessorInput, l_totalFrames, l_totalAnimations, l_widthReduction, l_heightReduction, l_increaseWidth, l_increaseHeight, l_spriteType, l_visitor)
ENDCLASS

CREATE CLASS SpriteSplitterUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SpriteSplitterUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterUtil_jstatics
    ::f_instance := SpriteSplitterUtil():jinit_SpriteSplitterUtil_0()
   RETURN Self

METHOD initFields_SpriteSplitterUtil() CLASS SpriteSplitterUtil
   SpriteSplitterUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_ANIMATIONS_LABELS := { e"Row Total:", e"Column Total:", e"Column Total:", e"Row Total:", e"Column Total:", e"Row Total:" }
    ::f_DIRECTIONAL_ANIMATIONS := e"Directional DLRU"
    ::f_HORIZONTAL_ANIMATIONS := e"Horizontal Animations"
    ::f_HORIZONTAL_SPRITE := e"Horizontal A=R=Y F=C=X"
    ::f_ROW_NAME := { e"idle", e"walk", e"attack", e"defeat" }
    ::f__ROW := e"_row"
   RETURN Self

METHOD jinit_SpriteSplitterUtil_0() CLASS SpriteSplitterUtil
   ::JObject:jinit_JObject_0()
   ::initFields_SpriteSplitterUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS SpriteSplitterUtil_jstatics
        RETURN SpriteSplitterUtil_jcls():f_instance

    
METHOD process_9(l_imageProcessorInput, l_totalFrames, l_totalAnimations, l_widthReduction, l_heightReduction, l_increaseWidth, l_increaseHeight, l_spriteType, l_visitor) CLASS SpriteSplitterUtil
   LOCAL l_bufferedImage, l_generatedBufferedImageArray, l_bufferedImageArray, l_index, jvforN70175, l_cellHeight, l_cellWidth, l_columns, l_rows, l_imageUtil, l_nameEnding, l_x, l_y, l_index2, jvforN73139, l_index3, jvforN73185, l_imageUnifierProperties, l_imageUnifierCell, jvforN74281, l_tempBufferedImageArray, jvforN74393, l_generatedBufferedImage, l_totalFrames2, jvforN70779, jvforN70825, jvforN71978, jvforN72090
        l_bufferedImage := NIL
        l_generatedBufferedImageArray := NIL
        l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
        l_index := 0
        jvforN70175 := .T.
        DO WHILE IIF( jvforN70175, ( jvforN70175 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
            l_bufferedImage := l_bufferedImageArray[ l_index + 1 ]
            Self:f_logUtil:putF_3( l_spriteType, Self, Self:f_commonStrings:f_RUN )
            IF ( JR_Eq( l_spriteType, Self:f_HORIZONTAL_SPRITE ) )
                l_cellHeight := JR_Div( l_bufferedImage:getHeight_0(), l_totalAnimations )
                l_cellWidth := JR_Div( l_bufferedImage:getWidth_0(), l_totalFrames )
                l_columns := l_totalFrames
                l_rows := l_totalAnimations
                l_generatedBufferedImageArray := JR_NewArray2( l_rows, l_columns, NIL )
                Self:f_logUtil:putF_3( ( ( ( e"Processing Individual Cells columns: " + JR_Str( l_columns ) ) + e" rows: " ) + JR_Str( l_rows ) ), Self, Self:f_commonStrings:f_RUN )
                Self:f_logUtil:putF_3( ( ( ( e"Processing Individual Cells cellHeight: " + JR_Str( l_cellHeight ) ) + e" cellWidth: " ) + JR_Str( l_cellWidth ) ), Self, Self:f_commonStrings:f_RUN )
                l_imageUtil := ImageUtil_jcls():getInstance_0()
                l_nameEnding := NIL
                l_x := 0
                l_y := 0
                l_index2 := 0
                jvforN73139 := .T.
                DO WHILE IIF( jvforN73139, ( jvforN73139 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_rows ) )
                    l_y := JR_I32( l_cellHeight * l_index2 )
                    l_index3 := 0
                    jvforN73185 := .T.
                    DO WHILE IIF( jvforN73185, ( jvforN73185 := .F., .T. ), ( l_index3++, .T. ) ) .AND. ( ( l_index3 < l_columns ) )
                        l_x := JR_I32( l_cellWidth * l_index3 )
                        l_generatedBufferedImageArray[ l_index2 + 1 ][ l_index3 + 1 ] := l_bufferedImage:getSubimage_4( JR_I32( l_x + l_widthReduction ), JR_I32( l_y + l_heightReduction ), JR_I32( l_cellWidth - (JR_I32( l_widthReduction * 2 )) ), JR_I32( l_cellHeight - (JR_I32( l_heightReduction * 2 )) ) )
                        IF ( ( l_increaseWidth != 0 ) .OR. ( l_increaseHeight != 0 ) )
                            l_generatedBufferedImageArray[ l_index2 + 1 ][ l_index3 + 1 ] := l_imageUtil:createBufferedImageAllowTranslate_5( l_generatedBufferedImageArray[ l_index2 + 1 ][ l_index3 + 1 ], JR_I32( l_cellWidth + l_increaseWidth ), JR_I32( l_cellHeight + l_increaseHeight ), .F., .T. )
                        ENDIF
                        l_nameEnding := StringMaker():jinit_StringMaker_0():appendint_1( l_index2 ):append_1( Self:f_commonSeps:f_UNDERSCORE ):appendint_1( l_index3 ):toString_0()
                        l_visitor:visit_3( l_generatedBufferedImageArray[ l_index2 + 1 ][ l_index3 + 1 ], l_nameEnding, l_index )
                    ENDDO
                ENDDO
                Self:f_logUtil:putF_3( e"Processing Rows from Cells", Self, Self:f_commonStrings:f_RUN )
                l_imageUnifierProperties := ImageUnifierProperties():jinit_ImageUnifierProperties_0()
                l_imageUnifierProperties:setRows_1( Integer_jcls():valueOf_1( 1 ) )
                l_imageUnifierProperties:setColumns_1( Integer_jcls():valueOf_1( l_columns ) )
                l_imageUnifierCell := ImageUnifierCell():jinit_ImageUnifierCell_2( Integer_jcls():valueOf_1( JR_I32( l_cellWidth - (JR_I32( 2 * l_widthReduction )) ) ), Integer_jcls():valueOf_1( JR_I32( l_cellHeight - (JR_I32( 2 * l_heightReduction )) ) ) )
                l_imageUnifierProperties:setImageUnifierCell_1( l_imageUnifierCell )
                l_index2 := 0
                jvforN74281 := .T.
                DO WHILE IIF( jvforN74281, ( jvforN74281 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_rows ) )
                    l_y := JR_I32( l_cellHeight * l_index2 )
                    l_tempBufferedImageArray := JR_NewArray( l_columns, NIL )
                    l_index3 := 0
                    jvforN74393 := .T.
                    DO WHILE IIF( jvforN74393, ( jvforN74393 := .F., .T. ), ( l_index3++, .T. ) ) .AND. ( ( l_index3 < l_columns ) )
                        l_tempBufferedImageArray[ l_index3 + 1 ] := l_generatedBufferedImageArray[ l_index2 + 1 ][ l_index3 + 1 ]
                        l_nameEnding := StringMaker():jinit_StringMaker_0():appendint_1( l_index2 ):append_1( Self:f_commonSeps:f_UNDERSCORE ):appendint_1( 1 ):append_1( Self:f__ROW ):toString_0()
                    ENDDO
                    l_generatedBufferedImage := ImageUnifierUtil_jcls():getInstance_0():getImage_2( l_tempBufferedImageArray, l_imageUnifierProperties )
                    l_visitor:visit_3( l_generatedBufferedImage, l_nameEnding, l_index )
                ENDDO
            ELSEIF ( JR_Eq( l_spriteType, ::f_HORIZONTAL_ANIMATIONS ) )
            ELSEIF ( JR_Eq( l_spriteType, Self:f_DIRECTIONAL_ANIMATIONS ) )
                l_totalFrames2 := 4
                l_cellHeight := JR_Div( l_bufferedImage:getHeight_0(), l_totalFrames2 )
                l_cellWidth := JR_Div( l_bufferedImage:getWidth_0(), l_totalAnimations )
                l_columns := l_totalAnimations
                l_rows := l_totalFrames2
                l_generatedBufferedImageArray := JR_NewArray2( l_rows, l_columns, NIL )
                Self:f_logUtil:putF_3( e"Processing Individual Cells for each Direction", Self, Self:f_commonStrings:f_RUN )
                l_nameEnding := NIL
                l_x := 0
                l_y := 0
                l_index2 := 0
                jvforN70779 := .T.
                DO WHILE IIF( jvforN70779, ( jvforN70779 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_rows ) )
                    l_y := JR_I32( l_cellHeight * l_index2 )
                    l_index3 := 0
                    jvforN70825 := .T.
                    DO WHILE IIF( jvforN70825, ( jvforN70825 := .F., .T. ), ( l_index3++, .T. ) ) .AND. ( ( l_index3 < l_columns ) )
                        l_x := JR_I32( l_cellWidth * l_index3 )
                        l_generatedBufferedImageArray[ l_index2 + 1 ][ l_index3 + 1 ] := l_bufferedImage:getSubimage_4( JR_I32( l_x + l_widthReduction ), JR_I32( l_y + l_heightReduction ), JR_I32( l_cellWidth - (JR_I32( l_widthReduction * 2 )) ), JR_I32( l_cellHeight - (JR_I32( l_heightReduction * 2 )) ) )
                        IF ( ( l_increaseWidth != 0 ) .OR. ( l_increaseHeight != 0 ) )
                            l_generatedBufferedImageArray[ l_index2 + 1 ][ l_index3 + 1 ] := ImageUtil_jcls():getInstance_0():createBufferedImageAllowTranslate_5( l_generatedBufferedImageArray[ l_index2 + 1 ][ l_index3 + 1 ], JR_I32( l_cellWidth + l_increaseWidth ), JR_I32( l_cellHeight + l_increaseHeight ), .F., .T. )
                        ENDIF
                        l_nameEnding := StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_DIRECTION_NAME[ l_index2 + 1 ] ):append_1( Self:f_commonSeps:f_UNDERSCORE ):appendint_1( l_index3 ):toString_0()
                        l_visitor:visit_3( l_generatedBufferedImageArray[ l_index2 + 1 ][ l_index3 + 1 ], l_nameEnding, l_index )
                    ENDDO
                ENDDO
                l_imageUnifierProperties := ImageUnifierProperties():jinit_ImageUnifierProperties_0()
                l_imageUnifierProperties:setRows_1( Integer_jcls():valueOf_1( 1 ) )
                l_imageUnifierProperties:setColumns_1( Integer_jcls():valueOf_1( l_columns ) )
                l_imageUnifierCell := ImageUnifierCell():jinit_ImageUnifierCell_2( ( Integer_jcls():valueOf_1( JR_I32( l_cellWidth - (JR_I32( 2 * l_widthReduction )) ) ) + l_increaseWidth ), Integer_jcls():valueOf_1( JR_I32( JR_I32( l_cellHeight - (JR_I32( 2 * l_heightReduction )) ) + l_increaseHeight ) ) )
                l_imageUnifierProperties:setImageUnifierCell_1( l_imageUnifierCell )
                Self:f_logUtil:putF_3( e"Processing Rows from Cells for each Direction", Self, Self:f_commonStrings:f_RUN )
                l_index2 := 0
                jvforN71978 := .T.
                DO WHILE IIF( jvforN71978, ( jvforN71978 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_rows ) )
                    l_y := JR_I32( l_cellHeight * l_index2 )
                    l_tempBufferedImageArray := JR_NewArray( l_columns, NIL )
                    l_index3 := 0
                    jvforN72090 := .T.
                    DO WHILE IIF( jvforN72090, ( jvforN72090 := .F., .T. ), ( l_index3++, .T. ) ) .AND. ( ( l_index3 < l_columns ) )
                        l_tempBufferedImageArray[ l_index3 + 1 ] := l_generatedBufferedImageArray[ l_index2 + 1 ][ l_index3 + 1 ]
                        l_nameEnding := StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_DIRECTION_NAME[ l_index2 + 1 ] ):append_1( Self:f_commonSeps:f_UNDERSCORE ):appendint_1( 1 ):append_1( Self:f__ROW ):toString_0()
                    ENDDO
                    l_generatedBufferedImage := ImageUnifierUtil_jcls():getInstance_0():getImage_2( l_tempBufferedImageArray, l_imageUnifierProperties )
                    l_visitor:visit_3( l_generatedBufferedImage, l_nameEnding, l_index )
                ENDDO
            ENDIF
        ENDDO
    RETURN NIL



