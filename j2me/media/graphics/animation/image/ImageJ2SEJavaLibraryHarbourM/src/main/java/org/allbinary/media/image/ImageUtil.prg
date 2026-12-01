// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageUtil INHERIT JObject
   VAR f_commonStrings
   VAR f_commonSeps
   VAR f_IIOIMAGE_POOL_NAME
   VAR f_CREATE_BUFFERED_IMAGE
   METHOD initFields_ImageUtil()
   METHOD jinit_ImageUtil_0()
   METHOD getDefaultConfiguration_0()
   METHOD create_2(l_width, l_height)
   METHOD createBufferedImageForResize_3(l_bufferedImageArray, l_percent, l_scale)
   METHOD createBufferedImage2_3(l_bufferedImageArray, l_percent, l_scale)
   METHOD createBufferedImage3_4(l_bufferedImageArray, l_width, l_height, l_scale)
   METHOD createBufferedImageForSave_3(l_bufferedImage, l_newWidth, l_newHeight)
   METHOD createBufferedImage_4(l_bufferedImage, l_newWidth, l_newHeight, l_scale)
   METHOD createBufferedImageAllowTranslate_5(l_bufferedImage, l_newWidth, l_newHeight, l_scale, l_allowTranslate)
   METHOD createBufferedImageWithLargerCanvas_3(l_bufferedImage, l_newWidth, l_newHeight)
   METHOD convertToBufferedImage_1(l_toolkitImage)
   METHOD getBufferedImage_1(l_image)
   METHOD toString_1(l_bufferedImage)
ENDCLASS

CREATE CLASS ImageUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUtil_jstatics
    ::f_instance := ImageUtil():jinit_ImageUtil_0()
   RETURN Self

METHOD initFields_ImageUtil() CLASS ImageUtil
   ImageUtil_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_IIOIMAGE_POOL_NAME := e"IIOIMAGE_POOL_NAME"
    ::f_CREATE_BUFFERED_IMAGE := e"createBufferedImage"
   RETURN Self

    
METHOD getInstance_0() CLASS ImageUtil_jstatics
        RETURN ImageUtil_jcls():f_instance

    
METHOD jinit_ImageUtil_0() CLASS ImageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUtil()
   RETURN Self

    
METHOD getDefaultConfiguration_0() CLASS ImageUtil
   LOCAL l_ge, l_gd
        l_ge := GraphicsEnvironment_jcls():getLocalGraphicsEnvironment_0()
        l_gd := l_ge:getDefaultScreenDevice_0()
        RETURN l_gd:getDefaultConfiguration_0()

    
METHOD create_2(l_width, l_height) CLASS ImageUtil
   LOCAL l_graphicsConfiguration
        l_graphicsConfiguration := ::getDefaultConfiguration_0()
        RETURN l_graphicsConfiguration:createCompatibleImage_3( l_width, l_height, Transparency_jcls():f_TRANSLUCENT )

    
METHOD createBufferedImageForResize_3(l_bufferedImageArray, l_percent, l_scale) CLASS ImageUtil
   LOCAL l_size, l_scaledBufferedImageArray, l_bufferedImage, l_index, jvforN72247, l_newWidth, l_newHeight
        l_size := Len( l_bufferedImageArray )
        l_scaledBufferedImageArray := JR_NewArray( l_size, NIL )
        l_bufferedImage := NIL
        l_index := 0
        jvforN72247 := .T.
        DO WHILE IIF( jvforN72247, ( jvforN72247 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_bufferedImage := l_bufferedImageArray[ l_index + 1 ]
            l_newWidth := (JR_IDiv( JR_I32( l_bufferedImage:getWidth_0() * l_percent ), 100 ))
            l_newHeight := (JR_IDiv( JR_I32( l_bufferedImage:getHeight_0() * l_percent ), 100 ))
            l_scaledBufferedImageArray[ l_index + 1 ] := ::createBufferedImage_4( l_bufferedImage, l_newWidth, l_newHeight, l_scale )
        ENDDO
        RETURN l_scaledBufferedImageArray

    
METHOD createBufferedImage2_3(l_bufferedImageArray, l_percent, l_scale) CLASS ImageUtil
   LOCAL l_size, l_scaledBufferedImageArray, l_bufferedImage, l_index, jvforN72863, l_newWidth, l_newHeight
        l_size := Len( l_bufferedImageArray )
        l_scaledBufferedImageArray := JR_NewArray( l_size, NIL )
        l_bufferedImage := NIL
        l_index := 0
        jvforN72863 := .T.
        DO WHILE IIF( jvforN72863, ( jvforN72863 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_bufferedImage := l_bufferedImageArray[ l_index + 1 ]
            l_newWidth := JR_D2I( (JR_F32( JR_F32( l_bufferedImage:getWidth_0() ) * l_percent )) )
            l_newHeight := JR_D2I( (JR_F32( JR_F32( l_bufferedImage:getHeight_0() ) * l_percent )) )
            l_scaledBufferedImageArray[ l_index + 1 ] := ::createBufferedImage_4( l_bufferedImage, l_newWidth, l_newHeight, l_scale )
        ENDDO
        RETURN l_scaledBufferedImageArray

    
METHOD createBufferedImage3_4(l_bufferedImageArray, l_width, l_height, l_scale) CLASS ImageUtil
   LOCAL l_size, l_scaledBufferedImageArray, l_index, jvforN73434
        l_size := Len( l_bufferedImageArray )
        l_scaledBufferedImageArray := JR_NewArray( l_size, NIL )
        l_index := 0
        jvforN73434 := .T.
        DO WHILE IIF( jvforN73434, ( jvforN73434 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_scaledBufferedImageArray[ l_index + 1 ] := ::createBufferedImage_4( l_bufferedImageArray[ l_index + 1 ], l_width, l_height, l_scale )
        ENDDO
        RETURN l_scaledBufferedImageArray

    
METHOD createBufferedImageForSave_3(l_bufferedImage, l_newWidth, l_newHeight) CLASS ImageUtil
        RETURN ::createBufferedImage_4( l_bufferedImage, l_newWidth, l_newHeight, .T. )

    
METHOD createBufferedImage_4(l_bufferedImage, l_newWidth, l_newHeight, l_scale) CLASS ImageUtil
        RETURN ::createBufferedImageAllowTranslate_5( l_bufferedImage, l_newWidth, l_newHeight, l_scale, .F. )

    
METHOD createBufferedImageAllowTranslate_5(l_bufferedImage, l_newWidth, l_newHeight, l_scale, l_allowTranslate) CLASS ImageUtil
   LOCAL l_width, l_height, l_d_newWidth, l_d_newHeight, l_widthRatio, l_heightRatio, l_ratioX, l_ratioY, l_affineTransform, l_dx, l_dy, l_newBufferedImage, l_graphics
        l_width := JR_D( l_bufferedImage:getWidth_0() )
        l_height := JR_D( l_bufferedImage:getHeight_0() )
        l_d_newWidth := JR_D( l_newWidth )
        l_d_newHeight := JR_D( l_newHeight )
        l_widthRatio := JR_FDiv( l_d_newWidth, l_width )
        l_heightRatio := JR_FDiv( l_d_newHeight, l_height )
        l_ratioX := 1.0
        l_ratioY := 1.0
        IF l_scale
            l_ratioX := l_widthRatio
            l_ratioY := l_heightRatio
        ENDIF
        l_affineTransform := AffineTransform_jcls():getScaleInstance_2( l_ratioX, l_ratioY )
        IF ( ( ! l_scale ) .AND. l_allowTranslate )
            l_dx := JR_FDiv( (( JR_D( l_newWidth ) - l_width )), 2.0 )
            l_dy := JR_FDiv( (( JR_D( l_newHeight ) - l_height )), 2.0 )
            l_affineTransform:translate_2( l_dx, l_dy )
        ENDIF
        l_newBufferedImage := BufferedImage():jinit_BufferedImage_3( l_newWidth, l_newHeight, BufferedImage_jcls():f_TYPE_INT_ARGB_PRE )
        l_graphics := l_newBufferedImage:createGraphics_0()
        l_graphics:drawRenderedImage_2( l_bufferedImage, l_affineTransform )
        RETURN l_newBufferedImage

    
METHOD createBufferedImageWithLargerCanvas_3(l_bufferedImage, l_newWidth, l_newHeight) CLASS ImageUtil
   LOCAL l_width, l_height, l_d_newWidth, l_d_newHeight, l_widthRatio, l_heightRatio, l_dx2, l_dy2, l_dx, l_dy, l_dx4, l_dy4, l_newBufferedImage, l_graphics
        l_width := JR_D( l_bufferedImage:getWidth_0() )
        l_height := JR_D( l_bufferedImage:getHeight_0() )
        l_d_newWidth := JR_D( l_newWidth )
        l_d_newHeight := JR_D( l_newHeight )
        l_widthRatio := JR_FDiv( l_d_newWidth, l_width )
        l_heightRatio := JR_FDiv( l_d_newHeight, l_height )
        l_dx2 := JR_D2I( (( JR_D( l_newWidth ) - l_width )) )
        l_dy2 := JR_D2I( (( JR_D( l_newHeight ) - l_height )) )
        l_dx := JR_IDiv( l_dx2, 2 )
        l_dy := JR_IDiv( l_dy2, 2 )
        l_dx4 := JR_IDiv( l_dx2, 4 )
        l_dy4 := JR_IDiv( l_dy2, 4 )
        l_newBufferedImage := BufferedImage():jinit_BufferedImage_3( l_newWidth, l_newHeight, BufferedImage_jcls():f_TYPE_INT_ARGB_PRE )
        l_graphics := l_newBufferedImage:createGraphics_0()
        l_graphics:drawImage_4( l_bufferedImage, l_dx4, l_dy4, NIL )
        RETURN l_newBufferedImage

    
METHOD convertToBufferedImage_1(l_toolkitImage) CLASS ImageUtil
   LOCAL l_bufferedImage, l_g2d
        IF ( l_toolkitImage == NIL )
            RETURN NIL
        ENDIF
        l_bufferedImage := BufferedImage():jinit_BufferedImage_3( l_toolkitImage:getWidth_1( NIL ), l_toolkitImage:getHeight_1( NIL ), BufferedImage_jcls():f_TYPE_INT_ARGB )
        l_g2d := l_bufferedImage:createGraphics_0()
        l_g2d:drawImage_4( l_toolkitImage, 0, 0, NIL )
        l_g2d:dispose_0()
        RETURN l_bufferedImage

    
METHOD getBufferedImage_1(l_image) CLASS ImageUtil
   LOCAL l_bufferedImage, l_j2seImage
        l_bufferedImage := NIL
        IF l_image:isMutable_0()
            l_j2seImage := l_image
            l_bufferedImage := l_j2seImage:getImage_0()
        ELSE
            l_j2seImage := l_image
            l_bufferedImage := l_j2seImage:getImage_0()
        ENDIF
        RETURN l_bufferedImage

    
METHOD toString_1(l_bufferedImage) CLASS ImageUtil
   LOCAL l_commonLabels, l_stringBuffer
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e" BufferedImage -" )
        l_stringBuffer:append_1( l_commonLabels:f_WIDTH_LABEL )
        l_stringBuffer:appendint_1( l_bufferedImage:getWidth_0() )
        l_stringBuffer:append_1( l_commonLabels:f_HEIGHT_LABEL )
        l_stringBuffer:appendint_1( l_bufferedImage:getHeight_0() )
        l_stringBuffer:append_1( e" Type: " )
        l_stringBuffer:appendint_1( l_bufferedImage:getType_0() )
        RETURN l_stringBuffer:toString_0()



