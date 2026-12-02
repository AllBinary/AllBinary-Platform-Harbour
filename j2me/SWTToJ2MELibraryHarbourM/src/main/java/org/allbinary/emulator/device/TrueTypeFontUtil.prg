// Generated Code Do Not Modify
// package org.allbinary.emulator.device
#include "hbclass.ch"

CREATE CLASS TrueTypeFontUtil INHERIT TrueTypeFontUtilBase
   VAR f_preResourceImageUtil
   VAR f_widthFloatArray
   VAR f_fontImage
   VAR f_widthScale INIT 0.0
   METHOD initFields_TrueTypeFontUtil()
   METHOD jinit_TrueTypeFontUtil_0()
   METHOD getFontBitmapGL_4(l_gl, l_filename, l_cellSize, l_basicColor)
   METHOD saveFontAtlasAsFile_0()
   METHOD getFontBitmap_3(l_filename, l_cellSize, l_basicColor)
   METHOD getFontWidths_2(l_filename, l_fontSize)
ENDCLASS

CREATE CLASS TrueTypeFontUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TrueTypeFontUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrueTypeFontUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrueTypeFontUtil_jstatics
    ::f_instance := TrueTypeFontUtil():jinit_TrueTypeFontUtil_0()
   RETURN Self

METHOD initFields_TrueTypeFontUtil() CLASS TrueTypeFontUtil
   TrueTypeFontUtil_jcls()
    ::f_preResourceImageUtil := PreResourceImageUtil_jcls():getInstance_0()
    ::f_fontImage := OpenGLESImage_jcls():f_NULL_OPENGL_IMAGE
   RETURN Self

    
METHOD getInstance_0() CLASS TrueTypeFontUtil_jstatics
        RETURN TrueTypeFontUtil_jcls():f_instance

    
METHOD jinit_TrueTypeFontUtil_0() CLASS TrueTypeFontUtil
        ::TrueTypeFontUtilBase:jinit_TrueTypeFontUtilBase_1( 2 )
        ::initFields_TrueTypeFontUtil()
        IF AvianUtil_jcls():isAvian_0()
            Self:f_widthFloatArray := { JR_F32( 1504.0 ), JR_F32( 967.0 ), JR_F32( 527.0 ), JR_F32( 961.0 ), JR_F32( 957.0 ), JR_F32( 1087.0 ), JR_F32( 920.0 ), JR_F32( 954.0 ), JR_F32( 973.0 ), JR_F32( 961.0 ), JR_F32( 955.0 ), JR_F32( 1296.0 ), JR_F32( 1013.0 ), JR_F32( 1106.0 ), JR_F32( 1167.0 ), JR_F32( 815.0 ), JR_F32( 815.0 ), JR_F32( 1216.0 ), JR_F32( 1110.0 ), JR_F32( 170.0 ), JR_F32( 520.0 ), JR_F32( 1056.0 ), JR_F32( 815.0 ), JR_F32( 1448.0 ), JR_F32( 1142.0 ), JR_F32( 1345.0 ), JR_F32( 927.0 ), JR_F32( 1345.0 ), JR_F32( 1030.0 ), JR_F32( 920.0 ), JR_F32( 1096.0 ), JR_F32( 1119.0 ), JR_F32( 1219.0 ), JR_F32( 1841.0 ), JR_F32( 1166.0 ), JR_F32( 1147.0 ), JR_F32( 1005.0 ), JR_F32( 879.0 ), JR_F32( 965.0 ), JR_F32( 792.0 ), JR_F32( 964.0 ), JR_F32( 927.0 ), JR_F32( 753.0 ), JR_F32( 1034.0 ), JR_F32( 916.0 ), JR_F32( 196.0 ), JR_F32( 469.0 ), JR_F32( 877.0 ), JR_F32( 166.0 ), JR_F32( 1563.0 ), JR_F32( 916.0 ), JR_F32( 1007.0 ), JR_F32( 965.0 ), JR_F32( 964.0 ), JR_F32( 631.0 ), JR_F32( 777.0 ), JR_F32( 649.0 ), JR_F32( 917.0 ), JR_F32( 1026.0 ), JR_F32( 1548.0 ), JR_F32( 993.0 ), JR_F32( 1028.0 ), JR_F32( 795.0 ), JR_F32( 241.0 ), JR_F32( 798.0 ), JR_F32( 241.0 ), JR_F32( 905.0 ), JR_F32( 1477.0 ), JR_F32( 393.0 ), JR_F32( 961.0 ), JR_F32( 961.0 ), JR_F32( 961.0 ), JR_F32( 961.0 ), JR_F32( 555.0 ), JR_F32( 1029.0 ), JR_F32( 1010.0 ), JR_F32( 1378.0 ), JR_F32( 952.0 ), JR_F32( 952.0 ), JR_F32( 952.0 ), JR_F32( 952.0 ), JR_F32( 463.0 ), JR_F32( 463.0 ), JR_F32( 926.0 ), JR_F32( 961.0 ), JR_F32( 491.0 ), JR_F32( 930.0 ), JR_F32( 457.0 ), JR_F32( 457.0 ), JR_F32( 644.0 ), JR_F32( 643.0 ), JR_F32( 326.0 ), JR_F32( 186.0 ), JR_F32( 1219.0 ), JR_F32( 241.0 ), JR_F32( 1599.0 ), JR_F32( 961.0 ), JR_F32( 302.0 ), JR_F32( 711.0 ), JR_F32( 961.0 ), JR_F32( 961.0 ), JR_F32( 710.0 ), JR_F32( 141.0 ), JR_F32( 1504.0 ), JR_F32( 1504.0 ), JR_F32( 1504.0 ), JR_F32( 1504.0 ), JR_F32( 1504.0 ), JR_F32( 1504.0 ), JR_F32( 1504.0 ), JR_F32( 1504.0 ) }
        ELSE
            Self:f_widthFloatArray := { JR_F32( 1504.0 ), JR_F32( 967.0 ), JR_F32( 527.0 ), JR_F32( 961.0 ), JR_F32( 957.0 ), JR_F32( 1087.0 ), JR_F32( 920.0 ), JR_F32( 954.0 ), JR_F32( 973.0 ), JR_F32( 961.0 ), JR_F32( 955.0 ), JR_F32( 1296.0 ), JR_F32( 1013.0 ), JR_F32( 1106.0 ), JR_F32( 1167.0 ), JR_F32( 815.0 ), JR_F32( 815.0 ), JR_F32( 1216.0 ), JR_F32( 1110.0 ), JR_F32( 170.0 ), JR_F32( 520.0 ), JR_F32( 1056.0 ), JR_F32( 815.0 ), JR_F32( 1448.0 ), JR_F32( 1142.0 ), JR_F32( 1345.0 ), JR_F32( 927.0 ), JR_F32( 1345.0 ), JR_F32( 1030.0 ), JR_F32( 920.0 ), JR_F32( 1096.0 ), JR_F32( 1119.0 ), JR_F32( 1219.0 ), JR_F32( 1841.0 ), JR_F32( 1166.0 ), JR_F32( 1147.0 ), JR_F32( 1005.0 ), JR_F32( 879.0 ), JR_F32( 965.0 ), JR_F32( 792.0 ), JR_F32( 964.0 ), JR_F32( 927.0 ), JR_F32( 753.0 ), JR_F32( 1034.0 ), JR_F32( 916.0 ), JR_F32( 196.0 ), JR_F32( 469.0 ), JR_F32( 877.0 ), JR_F32( 166.0 ), JR_F32( 1563.0 ), JR_F32( 916.0 ), JR_F32( 1007.0 ), JR_F32( 965.0 ), JR_F32( 964.0 ), JR_F32( 631.0 ), JR_F32( 777.0 ), JR_F32( 649.0 ), JR_F32( 917.0 ), JR_F32( 1026.0 ), JR_F32( 1548.0 ), JR_F32( 993.0 ), JR_F32( 1028.0 ), JR_F32( 795.0 ), JR_F32( 241.0 ), JR_F32( 798.0 ), JR_F32( 241.0 ), JR_F32( 905.0 ), JR_F32( 1477.0 ), JR_F32( 393.0 ), JR_F32( 961.0 ), JR_F32( 555.0 ), JR_F32( 1029.0 ), JR_F32( 1010.0 ), JR_F32( 1378.0 ), JR_F32( 952.0 ), JR_F32( 463.0 ), JR_F32( 463.0 ), JR_F32( 926.0 ), JR_F32( 961.0 ), JR_F32( 491.0 ), JR_F32( 930.0 ), JR_F32( 457.0 ), JR_F32( 457.0 ), JR_F32( 644.0 ), JR_F32( 643.0 ), JR_F32( 326.0 ), JR_F32( 186.0 ), JR_F32( 1219.0 ), JR_F32( 241.0 ), JR_F32( 1599.0 ), JR_F32( 961.0 ), JR_F32( 302.0 ), JR_F32( 711.0 ), JR_F32( 961.0 ), JR_F32( 961.0 ), JR_F32( 710.0 ), JR_F32( 141.0 ), JR_F32( 1504.0 ), JR_F32( 1504.0 ) }
        ENDIF
        Self:f_widthScale := IIF( (( JR_Eq( Self:f_scale, 2 ) )), JR_F32( 1.2 ), JR_F32( 1.0 ) )
   RETURN Self

    
METHOD getFontBitmapGL_4(l_gl, l_filename, l_cellSize, l_basicColor) CLASS TrueTypeFontUtil
   LOCAL l_canvasStrings, l_openGLCapabilities, l_FONT_ATLAS_1024, l_image, l_FONT_ATLAS_512, jvrv, jvx := "", jvcN80071, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( JR_Eq( Self:f_fontImage, OpenGLESImage_jcls():f_NULL_OPENGL_IMAGE ) )
                l_canvasStrings := CanvasStrings_jcls():getInstance_0()
                l_openGLCapabilities := OpenGLCapabilities_jcls():getInstance_0()
                IF ( l_openGLCapabilities:isTextureSizeValid_1( 1024 ) .AND. ( JR_Eq( Self:f_scale, 2 ) ) )
                    l_FONT_ATLAS_1024 := e"/font_1024.png"
                    l_image := Image_jcls():createImageFromInputStream_1( ResourceUtil_jcls():getInstance_0():getResourceAsStream_1( l_FONT_ATLAS_1024 ) )
                    l_image:setName_1( l_canvasStrings:f_FONT_ATLAS )
                    Self:f_fontImage := Self:f_preResourceImageUtil:encapsulate_1( l_image )
                ELSEIF l_openGLCapabilities:isTextureSizeValid_1( 512 )
                    l_FONT_ATLAS_512 := e"/font_512.png"
                    l_image := Image_jcls():createImageFromInputStream_1( ResourceUtil_jcls():getInstance_0():getResourceAsStream_1( l_FONT_ATLAS_512 ) )
                    l_image:setName_1( l_canvasStrings:f_FONT_ATLAS )
                    Self:f_fontImage := Self:f_preResourceImageUtil:encapsulate_1( l_image )
                ELSE
                    l_FONT_ATLAS_512 := e"/font_512.png"
                    l_image := Image_jcls():createImageFromInputStream_1( ResourceUtil_jcls():getInstance_0():getResourceAsStream_1( l_FONT_ATLAS_512 ) )
                    l_image:setName_1( l_canvasStrings:f_FONT_ATLAS )
                    Self:f_fontImage := Self:f_preResourceImageUtil:encapsulate_1( l_image )
                ENDIF
                jvrv := Self:f_fontImage
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := Self:f_fontImage
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN80071
            IF ValType( jvcN80071 ) != "C"
                jvcN80071 := JR_Caught( jvcN80071 )
                IF JR_InstanceOf( jvcN80071, "Exception" )
                l_e := jvcN80071
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_EXCEPTION, l_e )
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                ELSE
                    Break( jvcN80071 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD saveFontAtlasAsFile_0() CLASS TrueTypeFontUtil
   LOCAL l_image, l_imageLoader, l_width, l_height, l_pixels, l_imageData, l_index, jvforN81795, l_row, jvforN81910
        l_image := ::getFontBitmap_3( NIL, ::f_cellSize, BasicColorFactory_jcls():getInstance_0():f_WHITE )
        l_imageLoader := ImageLoader():jinit_ImageLoader_0()
        l_width := l_image:getWidth_0()
        l_height := l_image:getHeight_0()
        l_pixels := JR_NewArray( JR_I32( l_width * l_height ), 0 )
        l_image:getRGB_7( l_pixels, 0, l_width, 0, 0, l_width, l_height )
        l_imageData := ImageData():jinit_ImageData_4( l_width, l_height, 32, PaletteData():jinit_PaletteData_3( 0xFF0000, 0xFF00, 0xFF ) )
        l_index := 0
        jvforN81795 := .T.
        DO WHILE IIF( jvforN81795, ( jvforN81795 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_pixels ) ) )
            l_pixels[ l_index + 1 ] := hb_bitAnd( l_pixels[ l_index + 1 ], 0xFFFFFF )
        ENDDO
        l_row := 0
        jvforN81910 := .T.
        DO WHILE IIF( jvforN81910, ( jvforN81910 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_height ) )
            l_imageData:setPixels_5( 0, l_row, l_width, l_pixels, JR_I32( l_row * l_width ) )
        ENDDO
        l_imageData:f_transparentPixel := l_imageData:getPixel_2( 0, 0 )
        l_imageLoader:f_data := { l_imageData }
        l_imageLoader:save_2( ( CommonSeps_jcls():getInstance_0():f_PERIOD + CanvasStrings_jcls():getInstance_0():f_FONT_ATLAS ), SWT_jcls():f_IMAGE_PNG )
    RETURN NIL

    
METHOD getFontBitmap_3(l_filename, l_cellSize, l_basicColor) CLASS TrueTypeFontUtil
   LOCAL l_cellsPerRow2, l_cellsPerRow3, l_cellsPerRow4, l_cellsPerRow5, l_cellsPerRow6, l_cellsPerRow7, l_image, l_graphics, l_biggestHeight, l_bounds, l_x, l_y, l_index, jvforN82931
        l_cellsPerRow2 := ( Self:f_CELLS_PER_ROW * 2 )
        l_cellsPerRow3 := ( Self:f_CELLS_PER_ROW * 3 )
        l_cellsPerRow4 := ( Self:f_CELLS_PER_ROW * 4 )
        l_cellsPerRow5 := ( Self:f_CELLS_PER_ROW * 5 )
        l_cellsPerRow6 := ( Self:f_CELLS_PER_ROW * 6 )
        l_cellsPerRow7 := ( Self:f_CELLS_PER_ROW * 7 )
        l_image := Image_jcls():createImageWH_2( ::f_textureSize, ::f_textureSize )
        l_graphics := l_image:getGraphics_0()
        l_graphics:setColor_1( l_basicColor:intValue_0() )
        l_biggestHeight := 0
        l_bounds := Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():createXY_2( 0, 0 ), l_cellSize, l_cellSize )
        l_x := 0
        l_y := 0
        l_index := 0
        jvforN82931 := .T.
        DO WHILE IIF( jvforN82931, ( jvforN82931 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < ::f_size ) )
            Self:f_characterArray[ 1 ] := ::f_pattern:charAt_1( l_index )
            ::f__characterWidth[ l_index + 1 ] := l_bounds:getMaxX_0()
            IF ( JR_I32( l_bounds:getMaxY_0() - l_bounds:getPoint_0():getX_0() ) > l_biggestHeight )
                l_biggestHeight := JR_I32( l_bounds:getMaxY_0() - l_bounds:getPoint_0():getX_0() )
            ENDIF
            l_x := ( (JR_Rem( l_index, Self:f_CELLS_PER_ROW )) * l_cellSize )
            l_x := JR_I32( l_x + (hb_bitShift( l_cellSize, - hb_bitAnd( 1, 31 ) )) )
            l_x := JR_I32( l_x - (hb_bitShift( ::f__characterWidth[ l_index + 1 ], - hb_bitAnd( 1, 31 ) )) )
            l_y := JR_I32( - ( (hb_bitShift( l_cellSize, - hb_bitAnd( 1, 31 ) )) ) )
            IF ( l_index >= Self:f_CELLS_PER_ROW )
                l_y := JR_I32( l_y + l_cellSize )
            ENDIF
            IF ( l_index >= l_cellsPerRow2 )
                l_y := JR_I32( l_y + l_cellSize )
            ENDIF
            IF ( l_index >= l_cellsPerRow3 )
                l_y := JR_I32( l_y + l_cellSize )
            ENDIF
            IF ( l_index >= l_cellsPerRow4 )
                l_y := JR_I32( l_y + l_cellSize )
            ENDIF
            IF ( l_index >= l_cellsPerRow5 )
                l_y := JR_I32( l_y + l_cellSize )
            ENDIF
            IF ( l_index >= l_cellsPerRow6 )
                l_y := JR_I32( l_y + l_cellSize )
            ENDIF
            IF ( l_index >= l_cellsPerRow7 )
                l_y := JR_I32( l_y + l_cellSize )
            ENDIF
            l_y := JR_I32( l_y + l_cellSize )
            l_y := JR_I32( l_y - (hb_bitShift( l_cellSize, - hb_bitAnd( 2, 31 ) )) )
            l_graphics:drawChar_4( Self:f_characterArray[ 1 ], l_x, l_y, 0 )
        ENDDO
        RETURN l_image

    
METHOD getFontWidths_2(l_filename, l_fontSize) CLASS TrueTypeFontUtil
   LOCAL l_commonStrings, l_index, jvforN84080, l_shortPatternIndex, l_w
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_index := 0
        jvforN84080 := .T.
        DO WHILE IIF( jvforN84080, ( jvforN84080 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < ::f_size ) )
            Self:f_characterArray[ 1 ] := ::f_pattern:charAt_1( l_index )
            IF ( JR_Eq( Self:f_characterArray[ 1 ], 32 ) )
                ::f__characterWidth[ l_index + 1 ] := (JR_IDiv( l_fontSize, 4 ))
            ELSE
                l_shortPatternIndex := Self:f_shortPattern:indexOf_1( Self:f_characterArray[ 1 ] )
                l_w := JR_I32( JR_D2I( (JR_F32( JR_FDiv( Self:f_widthFloatArray[ l_shortPatternIndex + 1 ], 75.0 ) )) ) + 19 )
                ::f__characterWidth[ l_index + 1 ] := l_w
                IF ( ( JR_Eq( Self:f_characterArray[ 1 ], 46 ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 49 ) ) )
                    ::f__characterWidth[ l_index + 1 ] := ( ::f__characterWidth[ l_index + 1 ] + 4 )
                ENDIF
                IF ( ( Self:f_characterArray[ 1 ] >= 97 ) .AND. ( Self:f_characterArray[ 1 ] < 107 ) )
                    ::f__characterWidth[ l_index + 1 ] := ( ::f__characterWidth[ l_index + 1 ] - 2 )
                ENDIF
                IF ( ( Self:f_characterArray[ 1 ] >= 107 ) .AND. ( Self:f_characterArray[ 1 ] < 118 ) )
                    ::f__characterWidth[ l_index + 1 ] := ( ::f__characterWidth[ l_index + 1 ] - 4 )
                ENDIF
                IF ( ( Self:f_characterArray[ 1 ] >= 118 ) .AND. ( Self:f_characterArray[ 1 ] < 122 ) )
                    ::f__characterWidth[ l_index + 1 ] := ( ::f__characterWidth[ l_index + 1 ] - 8 )
                ENDIF
                IF ( JR_Eq( Self:f_characterArray[ 1 ], 68 ) )
                    ::f__characterWidth[ l_index + 1 ] := ( ::f__characterWidth[ l_index + 1 ] - 4 )
                ENDIF
                IF ( ( Self:f_characterArray[ 1 ] >= 65 ) .AND. ( Self:f_characterArray[ 1 ] <= 90 ) )
                    ::f__characterWidth[ l_index + 1 ] := ( ::f__characterWidth[ l_index + 1 ] - 2 )
                ENDIF
            ENDIF
            ::f__characterWidth[ l_index + 1 ] := JR_D2I( (( ::f__characterWidth[ l_index + 1 ] * Self:f_widthScale )) )
        ENDDO
        RETURN ::f__characterWidth



