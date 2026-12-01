// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageModifierUtil INHERIT JObject
   VAR f_logUtil
   VAR f_imageCopyUtil
   VAR f_features
   METHOD initFields_ImageModifierUtil()
   METHOD jinit_ImageModifierUtil_0()
   METHOD setBasicColorP_1(l_basicColor)
   METHOD setColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor)
   METHOD changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor)
   METHOD setAlpha_4(l_unusedOriginalImage, l_image, l_imageIndex, l_alphaInt)
   METHOD setAlphaSWT_2(l_image, l_alphaInt)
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
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_imageCopyUtil := ImageCopyUtil_jcls():getInstance_0()
    ::f_features := Features_jcls():getInstance_0()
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
   LOCAL l_newBufferedImage, l_swtImage, l_r, l_g, l_b, l_width, l_height, l_imageData, l_rx, l_gx, l_bx, l_index3, l_index, jvforN74805, l_index2, jvforN74813
        l_newBufferedImage := NIL
        IF l_image:isMutable_0()
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage:getImage_0()
        ELSE
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage:getImage_0()
        ENDIF
        l_r := l_basicColor:f_red
        l_g := l_basicColor:f_green
        l_b := l_basicColor:f_blue
        l_width := l_image:getWidth_0()
        l_height := l_image:getHeight_0()
        l_imageData := l_newBufferedImage:getImageData_0()
        IF ( l_imageData:f_depth == 24 )
            l_rx := 0
            l_gx := 0
            l_bx := 0
            l_index3 := 0
            l_index := 0
            jvforN74805 := .T.
            DO WHILE IIF( jvforN74805, ( jvforN74805 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_width ) )
                l_index2 := 0
                jvforN74813 := .T.
                DO WHILE IIF( jvforN74813, ( jvforN74813 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_height ) )
                    l_index3 := JR_I32( (JR_I32( l_index2 * l_imageData:f_bytesPerLine )) + (JR_I32( l_index * 4 )) )
                    l_rx := JR_I32( hb_bitShift( (hb_bitAnd( l_imageData:f_data[ l_index3 + 1 ], 0xFF )), hb_bitAnd( 16, 31 ) ) )
                    l_gx := JR_I32( hb_bitShift( (hb_bitAnd( l_imageData:f_data[ JR_I32( l_index3 + 1 ) + 1 ], 0xFF )), hb_bitAnd( 8, 31 ) ) )
                    l_bx := (hb_bitAnd( l_imageData:f_data[ JR_I32( l_index3 + 2 ) + 1 ], 0xFF ))
                    IF ( ( ( l_rx != 0 ) .OR. ( l_gx != 0 ) ) .OR. ( l_bx != 0 ) )
                        l_imageData:f_data[ l_index3 + 1 ] := JR_I8( l_r )
                        l_imageData:f_data[ JR_I32( l_index3 + 1 ) + 1 ] := JR_I8( l_g )
                        l_imageData:f_data[ JR_I32( l_index3 + 2 ) + 1 ] := JR_I8( l_b )
                    ENDIF
                ENDDO
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) CLASS ImageModifierUtil
   LOCAL l_openGLESImage, l_newBufferedImage, l_swtImage, l_MAX, l_r, l_g, l_b, l_rx, l_gx, l_bx, l_imageData, l_size, l_index, jvforN76801
        IF Self:f_features:isFeature_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
            IF ( l_image:getType_0() >= OpenGLESImage_jcls():f_TYPE )
                l_openGLESImage := SwtOpenGLESImageBridge_jcls():getOpenGLESImage_1( l_image )
                l_openGLESImage:f_imageProcessor := ModifierOpenGLESImageProcessor_jcls():getInstance_0()
                l_openGLESImage:f_openGLESImageProperties:f_redf := l_basicColor:getRedComponent_0()
                l_openGLESImage:f_openGLESImageProperties:f_greenf := l_basicColor:getGreenComponent_0()
                l_openGLESImage:f_openGLESImageProperties:f_bluef := l_basicColor:getBlueComponent_0()
                RETURN NIL
            ENDIF
        ENDIF
        l_newBufferedImage := NIL
        IF l_image:isMutable_0()
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage:getImage_0()
        ELSE
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage:getImage_0()
        ENDIF
        l_MAX := 255.0
        l_r := JR_F32( JR_FDiv( (JR_F32( l_basicColor:f_red )), l_MAX ) )
        l_g := JR_F32( JR_FDiv( (JR_F32( l_basicColor:f_green )), l_MAX ) )
        l_b := JR_F32( JR_FDiv( (JR_F32( l_basicColor:f_blue )), l_MAX ) )
        l_rx := 0
        l_gx := 0
        l_bx := 0
        l_imageData := l_newBufferedImage:getImageData_0()
        IF ( l_imageData:f_depth == 24 )
            l_size := Len( l_imageData:f_data )
            l_index := 0
            jvforN76801 := .T.
            DO WHILE IIF( jvforN76801, ( jvforN76801 := .F., .T. ), ( l_index := JR_I32( l_index + 4 ), .T. ) ) .AND. ( ( l_index < l_size ) )
                l_rx := JR_I32( hb_bitShift( (hb_bitAnd( l_imageData:f_data[ l_index + 1 ], 0xFF )), hb_bitAnd( 16, 31 ) ) )
                l_gx := JR_I32( hb_bitShift( (hb_bitAnd( l_imageData:f_data[ JR_I32( l_index + 1 ) + 1 ], 0xFF )), hb_bitAnd( 8, 31 ) ) )
                l_bx := (hb_bitAnd( l_imageData:f_data[ JR_I32( l_index + 2 ) + 1 ], 0xFF ))
                l_rx := JR_D2I( JR_F32( l_rx * l_r ) )
                l_gx := JR_D2I( JR_F32( l_gx * l_g ) )
                l_bx := JR_D2I( JR_F32( l_bx * l_b ) )
                l_imageData:f_data[ l_index + 1 ] := JR_I8( l_rx )
                l_imageData:f_data[ JR_I32( l_index + 1 ) + 1 ] := JR_I8( l_gx )
                l_imageData:f_data[ JR_I32( l_index + 2 ) + 1 ] := JR_I8( l_bx )
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD setAlpha_4(l_unusedOriginalImage, l_image, l_imageIndex, l_alphaInt) CLASS ImageModifierUtil
   LOCAL l_openGLESImage
        IF Self:f_features:isFeature_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
            IF ( l_image:getType_0() >= OpenGLESImage_jcls():f_TYPE )
                l_openGLESImage := SwtOpenGLESImageBridge_jcls():getOpenGLESImage_1( l_image )
                l_openGLESImage:f_imageProcessor := ModifierOpenGLESImageProcessor_jcls():getInstance_0()
                l_openGLESImage:f_openGLESImageProperties:f_alphaf := JR_F32( JR_FDiv( (JR_F32( l_alphaInt )), JR_F32( 255.0 ) ) )
                RETURN NIL
            ENDIF
        ENDIF
        ::setAlphaSWT_2( l_image, l_alphaInt )
    RETURN NIL

    
METHOD setAlphaSWT_2(l_image, l_alphaInt) CLASS ImageModifierUtil
   LOCAL l_alpha, l_newBufferedImage, l_swtImage
        l_alpha := JR_I8( l_alphaInt )
        l_newBufferedImage := NIL
        IF l_image:isMutable_0()
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage:getImage_0()
        ELSE
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage:getImage_0()
        ENDIF
        l_newBufferedImage:getImageData_0():f_alpha := l_alpha
    RETURN NIL

    
METHOD getImageArray_1(l_originalImageArray) CLASS ImageModifierUtil
   LOCAL l_newImageArray, l_size, l_originalImage, l_index, jvforN78567, l_image, jvrv, jvx := "", jvcN78412, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_newImageArray := JR_NewArray( Len( l_originalImageArray ), NIL )
            l_size := Len( l_newImageArray )
            l_originalImage := NIL
            l_index := 0
            jvforN78567 := .T.
            DO WHILE IIF( jvforN78567, ( jvforN78567 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_originalImage := l_originalImageArray[ l_index + 1 ]
                l_image := Self:f_imageCopyUtil:createImage_1( l_originalImage )
                l_newImageArray[ l_index + 1 ] := l_image
            ENDDO
            jvrv := l_newImageArray
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN78412
            IF ValType( jvcN78412 ) != "C"
                jvcN78412 := JR_Caught( jvcN78412 )
                IF JR_InstanceOf( jvcN78412, "Exception" )
                l_e := jvcN78412
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, e"getImageArray", l_e )
            RETURN l_originalImageArray
                ELSE
                    Break( jvcN78412 )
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



