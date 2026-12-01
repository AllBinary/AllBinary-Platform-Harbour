// Generated Code Do Not Modify
// package org.allbinary.emulator.device
#include "hbclass.ch"

CREATE CLASS TrueTypeFontUtil INHERIT TrueTypeFontUtilBase
   VAR f_logUtil
   VAR f_preResourceImageUtil
   VAR f_realFontSize INIT 0
   VAR f_fontImage
   METHOD initFields_TrueTypeFontUtil()
   METHOD jinit_TrueTypeFontUtil_0()
   METHOD saveFontAtlasAsFile_0()
   METHOD getFontBitmapGL_4(l_gl, l_filename, l_cellSize, l_basicColor)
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
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_preResourceImageUtil := PreResourceImageUtil_jcls():getInstance_0()
    ::f_realFontSize := 18
    ::f_fontImage := OpenGLESImage_jcls():f_NULL_OPENGL_IMAGE
   RETURN Self

    
METHOD getInstance_0() CLASS TrueTypeFontUtil_jstatics
        RETURN TrueTypeFontUtil_jcls():f_instance

    
METHOD jinit_TrueTypeFontUtil_0() CLASS TrueTypeFontUtil
        ::TrueTypeFontUtilBase:jinit_TrueTypeFontUtilBase_1( 1 )
        ::initFields_TrueTypeFontUtil()
   RETURN Self

    
METHOD saveFontAtlasAsFile_0() CLASS TrueTypeFontUtil
   LOCAL l_commonStrings, l_file, l_path, l_fos, l_bitmap, jvcN82872, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_file := ResourceUtil_jcls():getInstance_0():getContext_0():getFilesDir_0()
            l_path := ( JR_Str( l_file:getAbsolutePath_0() ) + CanvasStrings_jcls():getInstance_0():f_FONT_ATLAS )
            Self:f_logUtil:putF_3( l_path, Self, l_commonStrings:f_CONSTRUCTOR )
            l_fos := FileOutputStream():jinit_FileOutputStream_1( l_path )
            l_bitmap := (Self:f_fontImage:f_openGLBitmap:getImage_0()):getBitmap_0()
            l_bitmap:compress_3( Bitmap_jcls():f_CompressFormat:f_PNG, 100, l_fos )
        RECOVER USING jvcN82872
            IF ValType( jvcN82872 ) != "C"
                jvcN82872 := JR_Caught( jvcN82872 )
                IF JR_InstanceOf( jvcN82872, "Exception" )
                l_e := jvcN82872
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_EXCEPTION, l_e )
                ELSE
                    Break( jvcN82872 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getFontBitmapGL_4(l_gl, l_filename, l_cellSize, l_basicColor) CLASS TrueTypeFontUtil
   LOCAL l_cellsPerRow2, l_cellsPerRow3, l_cellsPerRow4, l_cellsPerRow5, l_cellsPerRow6, l_cellsPerRow7, l_typeface, l_textureSize, l_bitmap, l_canvas, l_paint, l_biggestHeight, l_bounds, l_x, l_y, l_index, jvforN84479, l_image
        IF ( JR_Eq( Self:f_fontImage, OpenGLESImage_jcls():f_NULL_OPENGL_IMAGE ) )
            l_cellsPerRow2 := ( Self:f_CELLS_PER_ROW * 2 )
            l_cellsPerRow3 := ( Self:f_CELLS_PER_ROW * 3 )
            l_cellsPerRow4 := ( Self:f_CELLS_PER_ROW * 4 )
            l_cellsPerRow5 := ( Self:f_CELLS_PER_ROW * 5 )
            l_cellsPerRow6 := ( Self:f_CELLS_PER_ROW * 6 )
            l_cellsPerRow7 := ( Self:f_CELLS_PER_ROW * 7 )
            l_typeface := Typeface_jcls():f_DEFAULT
            l_textureSize := ::getAsTextureSize_1( ( Self:f_CELLS_PER_ROW * l_cellSize ) )
            l_bitmap := Bitmap_jcls():createBitmap_3( l_textureSize, l_textureSize, Bitmap_jcls():f_Config:f_ARGB_8888 )
            l_canvas := Canvas():jinit_Canvas_1( l_bitmap )
            l_paint := Paint():jinit_Paint_0()
            l_paint:setTypeface_1( l_typeface )
            l_paint:setTextSize_1( JR_F32( Self:f_realFontSize ) )
            l_paint:setAlpha_1( l_basicColor:f_alpha )
            l_paint:setColor_1( l_basicColor:intValue_0() )
            l_biggestHeight := 0
            l_bounds := Rect():jinit_Rect_0()
            l_x := 0
            l_y := 0
            l_index := 0
            jvforN84479 := .T.
            DO WHILE IIF( jvforN84479, ( jvforN84479 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_size ) )
                Self:f_characterArray[ 1 ] := Self:f_pattern:charAt_1( l_index )
                l_paint:getTextBounds_4( Self:f_characterArray, 0, 1, l_bounds )
                Self:f__characterWidth[ l_index + 1 ] := l_bounds:f_right
                IF ( ( l_bounds:f_bottom - l_bounds:f_top ) > l_biggestHeight )
                    l_biggestHeight := ( l_bounds:f_bottom - l_bounds:f_top )
                ENDIF
                l_x := ( (JR_Rem( l_index, Self:f_CELLS_PER_ROW )) * l_cellSize )
                l_x := JR_I32( l_x + (hb_bitShift( l_cellSize, - hb_bitAnd( 1, 31 ) )) )
                l_x := JR_I32( l_x - (hb_bitShift( Self:f__characterWidth[ l_index + 1 ], - hb_bitAnd( 1, 31 ) )) )
                l_y := 0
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
                l_canvas:drawText_6( Self:f_characterArray, 0, 1, JR_F32( JR_F32( l_x ) - 3.0 ), JR_F32( JR_F32( l_y ) - 6.0 ), l_paint )
            ENDDO
            l_canvas:save_0()
            l_image := AndroidImmutableImage_jcls():create_1( l_bitmap )
            Self:f_fontImage := Self:f_preResourceImageUtil:encapsulate_1( l_image )
            RETURN Self:f_fontImage
        ELSE
            RETURN Self:f_fontImage
        ENDIF
    RETURN NIL

    
METHOD getFontWidths_2(l_filename, l_fontSize) CLASS TrueTypeFontUtil
   LOCAL l_typeface, l_paint, l_bounds, l_index, jvforN86108
        l_typeface := Typeface_jcls():f_DEFAULT
        l_paint := Paint():jinit_Paint_0()
        l_paint:setTypeface_1( l_typeface )
        l_paint:setTextSize_1( JR_F32( l_fontSize ) )
        l_paint:setARGB_4( 255, 255, 255, 255 )
        l_bounds := Rect():jinit_Rect_0()
        l_index := 0
        jvforN86108 := .T.
        DO WHILE IIF( jvforN86108, ( jvforN86108 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_size ) )
            Self:f_characterArray[ 1 ] := Self:f_pattern:charAt_1( l_index )
            l_paint:getTextBounds_4( Self:f_characterArray, 0, 1, l_bounds )
            IF ( l_index < Self:f_lastCapIndex )
                IF ( JR_Eq( Self:f_characterArray[ 1 ], 49 ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right + 3 )
                ELSEIF ( ( ( ( ( ( ( JR_Eq( Self:f_characterArray[ 1 ], 74 ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 86 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 50 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 57 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 73 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 78 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 85 ) ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right + 1 )
                ELSEIF ( ( ( ( JR_Eq( Self:f_characterArray[ 1 ], 52 ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 67 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 69 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 79 ) ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right - 2 )
                ELSEIF ( ( ( ( ( ( JR_Eq( Self:f_characterArray[ 1 ], 66 ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 68 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 71 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 72 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 84 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 87 ) ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right - 3 )
                ELSEIF ( ( ( JR_Eq( Self:f_characterArray[ 1 ], 65 ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 81 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 82 ) ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right - 5 )
                ELSEIF ( JR_Eq( Self:f_characterArray[ 1 ], 77 ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right - 6 )
                ELSEIF ( JR_Eq( Self:f_characterArray[ 1 ], 109 ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right - 8 )
                ELSE
                    Self:f__characterWidth[ l_index + 1 ] := l_bounds:f_right
                ENDIF
            ELSE
                IF ( JR_Eq( Self:f_characterArray[ 1 ], 32 ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right + 10 )
                ELSEIF ( ( ( ( ( ( JR_Eq( Self:f_characterArray[ 1 ], 108 ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 105 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 106 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 46 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 33 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 124 ) ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right + 6 )
                ELSEIF ( ( ( ( JR_Eq( Self:f_characterArray[ 1 ], 102 ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 116 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 117 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 118 ) ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right + 1 )
                ELSEIF ( JR_Eq( Self:f_characterArray[ 1 ], 114 ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right + 2 )
                ELSEIF ( ( ( ( JR_Eq( Self:f_characterArray[ 1 ], 97 ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 98 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 103 ) ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 117 ) ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right - 1 )
                ELSEIF ( ( JR_Eq( Self:f_characterArray[ 1 ], 111 ) ) .OR. ( JR_Eq( Self:f_characterArray[ 1 ], 101 ) ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right - 2 )
                ELSEIF ( JR_Eq( Self:f_characterArray[ 1 ], 109 ) )
                    Self:f__characterWidth[ l_index + 1 ] := ( l_bounds:f_right - 7 )
                ELSE
                    Self:f__characterWidth[ l_index + 1 ] := l_bounds:f_right
                ENDIF
            ENDIF
        ENDDO
        Self:f__characterWidth[ 1 ] := JR_I32( (hb_bitShift( l_fontSize, - hb_bitAnd( 1, 31 ) )) - 2 )
        RETURN Self:f__characterWidth



