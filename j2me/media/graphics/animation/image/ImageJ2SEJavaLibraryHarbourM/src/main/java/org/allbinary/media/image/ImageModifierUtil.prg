// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageModifierUtil INHERIT JObject
   VAR f_imageUtil
   VAR f_colorArray
   METHOD initFields_ImageModifierUtil()
   METHOD jinit_ImageModifierUtil_0()
   METHOD setBasicColorP_1(l_basicColor)
   METHOD setColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor)
   METHOD changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor)
   METHOD setAlpha_4(l_unusedOriginalImage, l_image, l_imageIndex, l_alphaInt)
   METHOD getImageArray_1(l_originalImageArray)
   METHOD handleImage_3(l_imageArray, l_index, l_image)
   METHOD reset_0()
ENDCLASS

CREATE CLASS ImageModifierUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstanceOrCreate_0()
ENDCLASS

FUNCTION ImageModifierUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageModifierUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageModifierUtil_jstatics
    ::f_instance := ImageModifierUtil():jinit_ImageModifierUtil_0()
   RETURN Self

METHOD initFields_ImageModifierUtil() CLASS ImageModifierUtil
   ImageModifierUtil_jcls()
    ::f_imageUtil := ImageUtil_jcls():getInstance_0()
    ::f_colorArray := JR_NewArray( 1, 0 )
   RETURN Self

METHOD jinit_ImageModifierUtil_0() CLASS ImageModifierUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageModifierUtil()
   RETURN Self

    
METHOD getInstanceOrCreate_0() CLASS ImageModifierUtil_jstatics
        RETURN ImageModifierUtil_jcls():f_instance

    
METHOD setBasicColorP_1(l_basicColor) CLASS ImageModifierUtil
    RETURN NIL

    
METHOD setColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) CLASS ImageModifierUtil
   LOCAL l_newBufferedImage, l_r, l_g, l_b, l_width, l_height, l_colorModel, l_dataElements, l_ax, l_rx, l_gx, l_bx, l_index, jvforN72288, l_index2, jvforN72296
        l_newBufferedImage := Self:f_imageUtil:getBufferedImage_1( l_image )
        l_r := l_basicColor:f_red
        l_g := l_basicColor:f_green
        l_b := l_basicColor:f_blue
        l_width := l_image:getWidth_0()
        l_height := l_image:getHeight_0()
        l_colorModel := NIL
        l_dataElements := NIL
        l_ax := 0
        l_rx := 0
        l_gx := 0
        l_bx := 0
        l_index := 0
        jvforN72288 := .T.
        DO WHILE IIF( jvforN72288, ( jvforN72288 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_width ) )
            l_index2 := 0
            jvforN72296 := .T.
            DO WHILE IIF( jvforN72296, ( jvforN72296 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_height ) )
                l_colorModel := l_newBufferedImage:getColorModel_0()
                l_dataElements := l_newBufferedImage:getRaster_0():getDataElements_3( l_index, l_index2, NIL )
                l_ax := l_colorModel:getAlpha_1( l_dataElements )
                l_rx := l_colorModel:getRed_1( l_dataElements )
                l_gx := l_colorModel:getGreen_1( l_dataElements )
                l_bx := l_colorModel:getBlue_1( l_dataElements )
                IF ( ( ( l_rx != 0 ) .OR. ( l_gx != 0 ) ) .OR. ( l_bx != 0 ) )
                    l_newBufferedImage:setRGB_3( l_index, l_index2, JR_I32( hb_bitOr( JR_I32( hb_bitOr( JR_I32( hb_bitOr( (JR_I32( hb_bitShift( l_ax, hb_bitAnd( 24, 31 ) ) )), (JR_I32( hb_bitShift( l_r, hb_bitAnd( 16, 31 ) ) )) ) ), (JR_I32( hb_bitShift( l_g, hb_bitAnd( 8, 31 ) ) )) ) ), (l_b) ) ) )
                ENDIF
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) CLASS ImageModifierUtil
   LOCAL l_newBufferedImage, l_MAX, l_r, l_g, l_b, l_width, l_height, l_colorModel, l_dataElements, l_ax, l_rx, l_gx, l_bx, l_index, jvforN73583, l_index2, jvforN73591
        l_newBufferedImage := Self:f_imageUtil:getBufferedImage_1( l_image )
        l_MAX := 255.0
        l_r := JR_F32( JR_FDiv( (JR_F32( l_basicColor:f_red )), l_MAX ) )
        l_g := JR_F32( JR_FDiv( (JR_F32( l_basicColor:f_green )), l_MAX ) )
        l_b := JR_F32( JR_FDiv( (JR_F32( l_basicColor:f_blue )), l_MAX ) )
        l_width := l_image:getWidth_0()
        l_height := l_image:getHeight_0()
        l_colorModel := NIL
        l_dataElements := NIL
        l_ax := 0
        l_rx := 0
        l_gx := 0
        l_bx := 0
        l_index := 0
        jvforN73583 := .T.
        DO WHILE IIF( jvforN73583, ( jvforN73583 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_width ) )
            l_index2 := 0
            jvforN73591 := .T.
            DO WHILE IIF( jvforN73591, ( jvforN73591 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_height ) )
                l_colorModel := l_newBufferedImage:getColorModel_0()
                l_dataElements := l_newBufferedImage:getRaster_0():getDataElements_3( l_index, l_index2, NIL )
                l_ax := l_colorModel:getAlpha_1( l_dataElements )
                l_rx := l_colorModel:getRed_1( l_dataElements )
                l_gx := l_colorModel:getGreen_1( l_dataElements )
                l_bx := l_colorModel:getBlue_1( l_dataElements )
                l_rx := JR_D2I( JR_F32( l_rx * l_r ) )
                l_gx := JR_D2I( JR_F32( l_gx * l_g ) )
                l_bx := JR_D2I( JR_F32( l_bx * l_b ) )
                l_newBufferedImage:setRGB_3( l_index, l_index2, JR_I32( hb_bitOr( JR_I32( hb_bitOr( JR_I32( hb_bitOr( (JR_I32( hb_bitShift( l_ax, hb_bitAnd( 24, 31 ) ) )), (JR_I32( hb_bitShift( l_rx, hb_bitAnd( 16, 31 ) ) )) ) ), (JR_I32( hb_bitShift( l_gx, hb_bitAnd( 8, 31 ) ) )) ) ), (l_bx) ) ) )
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD setAlpha_4(l_unusedOriginalImage, l_image, l_imageIndex, l_alphaInt) CLASS ImageModifierUtil
   LOCAL l_alpha, l_newBufferedImage, l_width, l_height, l_raster, l_index, jvforN74581, l_index2, jvforN74589
        l_alpha := JR_I8( l_alphaInt )
        l_newBufferedImage := Self:f_imageUtil:getBufferedImage_1( l_image )
        l_width := l_image:getWidth_0()
        l_height := l_image:getHeight_0()
        l_raster := l_newBufferedImage:getAlphaRaster_0()
        l_index := 0
        jvforN74581 := .T.
        DO WHILE IIF( jvforN74581, ( jvforN74581 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_width ) )
            l_index2 := 0
            jvforN74589 := .T.
            DO WHILE IIF( jvforN74589, ( jvforN74589 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_height ) )
                l_raster:getPixel_3( l_index, l_index2, Self:f_colorArray )
                Self:f_colorArray[ 1 ] := hb_bitAnd( l_alpha, Self:f_colorArray[ 1 ] )
                l_raster:setPixel_3( l_index, l_index2, Self:f_colorArray )
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD getImageArray_1(l_originalImageArray) CLASS ImageModifierUtil
   LOCAL l_newImageArray, l_size, l_originalImage, l_index, jvforN75165, l_image, jvrv, jvx := "", jvcN75010, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_newImageArray := JR_NewArray( Len( l_originalImageArray ), NIL )
            l_size := Len( l_newImageArray )
            l_originalImage := NIL
            l_index := 0
            jvforN75165 := .T.
            DO WHILE IIF( jvforN75165, ( jvforN75165 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_originalImage := l_originalImageArray[ l_index + 1 ]
                l_image := ImageCreationUtil_jcls():getInstance_0():createImageWH_2( l_originalImage:getWidth_0(), l_originalImage:getHeight_0() )
                l_image:getGraphics_0():drawImage_4( l_originalImage, 0, 0, Anchor_jcls():f_TOP_LEFT )
                l_newImageArray[ l_index + 1 ] := l_image
            ENDDO
            jvrv := l_newImageArray
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75010
            IF ValType( jvcN75010 ) != "C"
                jvcN75010 := JR_Caught( jvcN75010 )
                IF JR_InstanceOf( jvcN75010, "Exception" )
                l_e := jvcN75010
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, e"getImageArray", l_e )
            RETURN l_originalImageArray
                ELSE
                    Break( jvcN75010 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD handleImage_3(l_imageArray, l_index, l_image) CLASS ImageModifierUtil
    RETURN NIL

    
METHOD reset_0() CLASS ImageModifierUtil
    RETURN NIL



