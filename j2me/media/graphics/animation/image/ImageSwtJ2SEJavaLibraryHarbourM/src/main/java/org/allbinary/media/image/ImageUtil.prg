// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_commonSeps
   VAR f_IIOIMAGE_POOL_NAME
   VAR f_CREATE_BUFFERED_IMAGE
   METHOD initFields_ImageUtil()
   METHOD jinit_ImageUtil_0()
   METHOD create_2(l_width, l_height)
   METHOD createBufferedImage_3(l_bufferedImageArray, l_percent, l_scale)
   METHOD createBufferedImage2_3(l_bufferedImageArray, l_percent, l_scale)
   METHOD createBufferedImage3_4(l_bufferedImageArray, l_width, l_height, l_scale)
   METHOD createBufferedImage4_3(l_bufferedImage, l_newWidth, l_newHeight)
   METHOD createBufferedImage5_4(l_bufferedImage, l_newWidth, l_newHeight, l_scale)
   METHOD createBufferedImage6_5(l_bufferedImage, l_newWidth, l_newHeight, l_scale, l_allowTranslate)
   METHOD drawTransformedImage_6(l_image, l_parent, l_dx, l_dy, l_width, l_height)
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
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_IIOIMAGE_POOL_NAME := e"IIOIMAGE_POOL_NAME"
    ::f_CREATE_BUFFERED_IMAGE := e"createBufferedImage"
   RETURN Self

    
METHOD getInstance_0() CLASS ImageUtil_jstatics
        RETURN ImageUtil_jcls():f_instance

    
METHOD jinit_ImageUtil_0() CLASS ImageUtil
   LOCAL jvcN90553, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUtil()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        RECOVER USING jvcN90553
            IF ValType( jvcN90553 ) != "C"
                jvcN90553 := JR_Caught( jvcN90553 )
                IF JR_InstanceOf( jvcN90553, "Exception" )
                l_e := jvcN90553
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN90553 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD create_2(l_width, l_height) CLASS ImageUtil
   LOCAL l_display
        l_display := BareMain_jcls():f_shell:getDisplay_0()
        RETURN Image():jinit_Image_3( l_display, l_width, l_height )

    
METHOD createBufferedImage_3(l_bufferedImageArray, l_percent, l_scale) CLASS ImageUtil
   LOCAL l_size, l_scaledBufferedImageArray, l_bufferedImage, l_imageData, l_index, jvforN91101, l_newWidth, l_newHeight
        l_size := Len( l_bufferedImageArray )
        l_scaledBufferedImageArray := JR_NewArray( l_size, NIL )
        l_bufferedImage := NIL
        l_imageData := NIL
        l_index := 0
        jvforN91101 := .T.
        DO WHILE IIF( jvforN91101, ( jvforN91101 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_bufferedImage := l_bufferedImageArray[ l_index + 1 ]
            l_imageData := l_bufferedImage:getImageData_0()
            l_newWidth := (JR_IDiv( JR_I32( l_imageData:f_width * l_percent ), 100 ))
            l_newHeight := (JR_IDiv( JR_I32( l_imageData:f_height * l_percent ), 100 ))
            l_scaledBufferedImageArray[ l_index + 1 ] := ::createBufferedImage5_4( l_bufferedImage, l_newWidth, l_newHeight, l_scale )
        ENDDO
        RETURN l_scaledBufferedImageArray

    
METHOD createBufferedImage2_3(l_bufferedImageArray, l_percent, l_scale) CLASS ImageUtil
   LOCAL l_size, l_scaledBufferedImageArray, l_bufferedImage, l_imageData, l_index, jvforN91777, l_newWidth, l_newHeight
        l_size := Len( l_bufferedImageArray )
        l_scaledBufferedImageArray := JR_NewArray( l_size, NIL )
        l_bufferedImage := NIL
        l_imageData := NIL
        l_index := 0
        jvforN91777 := .T.
        DO WHILE IIF( jvforN91777, ( jvforN91777 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_bufferedImage := l_bufferedImageArray[ l_index + 1 ]
            l_imageData := l_bufferedImage:getImageData_0()
            l_newWidth := JR_D2I( (JR_F32( JR_F32( l_imageData:f_width ) * l_percent )) )
            l_newHeight := JR_D2I( (JR_F32( JR_F32( l_imageData:f_height ) * l_percent )) )
            l_scaledBufferedImageArray[ l_index + 1 ] := ::createBufferedImage5_4( l_bufferedImage, l_newWidth, l_newHeight, l_scale )
        ENDDO
        RETURN l_scaledBufferedImageArray

    
METHOD createBufferedImage3_4(l_bufferedImageArray, l_width, l_height, l_scale) CLASS ImageUtil
   LOCAL l_size, l_scaledBufferedImageArray, l_index, jvforN92381
        l_size := Len( l_bufferedImageArray )
        l_scaledBufferedImageArray := JR_NewArray( l_size, NIL )
        l_index := 0
        jvforN92381 := .T.
        DO WHILE IIF( jvforN92381, ( jvforN92381 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_scaledBufferedImageArray[ l_index + 1 ] := ::createBufferedImage5_4( l_bufferedImageArray[ l_index + 1 ], l_width, l_height, l_scale )
        ENDDO
        RETURN l_scaledBufferedImageArray

    
METHOD createBufferedImage4_3(l_bufferedImage, l_newWidth, l_newHeight) CLASS ImageUtil
        RETURN ::createBufferedImage5_4( l_bufferedImage, l_newWidth, l_newHeight, .T. )

    
METHOD createBufferedImage5_4(l_bufferedImage, l_newWidth, l_newHeight, l_scale) CLASS ImageUtil
        RETURN ::createBufferedImage6_5( l_bufferedImage, l_newWidth, l_newHeight, l_scale, .F. )

    
METHOD createBufferedImage6_5(l_bufferedImage, l_newWidth, l_newHeight, l_scale, l_allowTranslate) CLASS ImageUtil
   LOCAL l_imageData, l_width, l_height, l_d_newWidth, l_d_newHeight, l_widthRatio, l_heightRatio, l_ratioX, l_ratioY, l_dx, l_dy, l_newBufferedImage, l_gc, l_affineTransform
        l_imageData := l_bufferedImage:getImageData_0()
        l_width := JR_F32( l_imageData:f_width )
        l_height := JR_F32( l_imageData:f_height )
        l_d_newWidth := JR_F32( l_newWidth )
        l_d_newHeight := JR_F32( l_newHeight )
        l_widthRatio := JR_F32( JR_FDiv( l_d_newWidth, l_width ) )
        l_heightRatio := JR_F32( JR_FDiv( l_d_newHeight, l_height ) )
        l_ratioX := JR_F32( 1.0 )
        l_ratioY := JR_F32( 1.0 )
        IF l_scale
            l_ratioX := l_widthRatio
            l_ratioY := l_heightRatio
        ENDIF
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():appendfloat_1( l_width ):append_1( Self:f_commonSeps:f_FORWARD_SLASH ):appendfloat_1( l_height ):append_1( Self:f_commonSeps:f_COLON ):appendint_1( l_newWidth ):append_1( Self:f_commonSeps:f_FORWARD_SLASH ):appendint_1( l_newHeight ):append_1( Self:f_commonSeps:f_COLON ):appendfloat_1( l_widthRatio ):append_1( Self:f_commonSeps:f_FORWARD_SLASH ):appendfloat_1( l_heightRatio ):toString_0(), Self, Self:f_CREATE_BUFFERED_IMAGE )
        l_dx := 0.0
        l_dy := 0.0
        IF ( ( ! l_scale ) .AND. l_allowTranslate )
            l_dx := JR_F32( JR_FDiv( (JR_F32( JR_F32( l_newWidth ) - l_width )), 2.0 ) )
            l_dy := JR_F32( JR_FDiv( (JR_F32( JR_F32( l_newHeight ) - l_height )), 2.0 ) )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Translate dx: " ):appendfloat_1( l_dx ):append_1( e" dy: " ):appendfloat_1( l_dy ):toString_0(), Self, Self:f_CREATE_BUFFERED_IMAGE )
        ENDIF
        l_newBufferedImage := Image():jinit_Image_3( BareMain_jcls():f_shell:getDisplay_0(), l_newWidth, l_newHeight )
        l_gc := GC():jinit_GC_1( l_newBufferedImage )
        l_affineTransform := JTransform():jinit_JTransform_1( l_gc:getDevice_0() )
        l_affineTransform:scale_2( l_ratioX, l_ratioY )
        l_affineTransform:translate_2( l_dx, l_dy )
        l_gc:setTransform_1( l_affineTransform )
        l_gc:setAntialias_1( SWT_jcls():f_ON )
        l_gc:setInterpolation_1( SWT_jcls():f_HIGH )
        l_gc:drawImage_9( l_bufferedImage, 0, 0, l_bufferedImage:getBounds_0():f_width, l_bufferedImage:getBounds_0():f_height, 0, 0, l_newWidth, l_newHeight )
        l_gc:dispose_0()
        RETURN l_newBufferedImage

    
METHOD drawTransformedImage_6(l_image, l_parent, l_dx, l_dy, l_width, l_height) CLASS ImageUtil
   LOCAL l_imageCanvas
        l_imageCanvas := Canvas():jinit_Canvas_2( l_parent, SWT_jcls():f_NONE_4 )
        l_imageCanvas:addPaintListener_1( ImageUtil_ImageUtil_Anon_drawTra_294c296f10():jinit_ImageUtil_ImageUtil_Anon_d_b1dbf3b201( l_dx, l_dy, l_image, l_width, l_height ) )
        RETURN l_imageCanvas

    
METHOD toString_1(l_bufferedImage) CLASS ImageUtil
   LOCAL l_commonLabels, l_stringBuffer, l_imageData
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_imageData := l_bufferedImage:getImageData_0()
        l_stringBuffer:append_1( e" org.eclipse.swt.graphics.Image: " )
        l_stringBuffer:append_1( l_commonLabels:f_WIDTH_LABEL )
        l_stringBuffer:appendint_1( l_imageData:f_width )
        l_stringBuffer:append_1( l_commonLabels:f_HEIGHT_LABEL )
        l_stringBuffer:appendint_1( l_imageData:f_height )
        l_stringBuffer:append_1( e" Type: " )
        l_stringBuffer:appendint_1( l_imageData:f_type )
        RETURN l_stringBuffer:toString_0()


CREATE CLASS ImageUtil_ImageUtil_Anon_drawTra_294c296f10 INHERIT PaintListener
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   VAR f_image
   VAR f_width INIT 0
   VAR f_height INIT 0
   MESSAGE initFields_ImageUtil_ImageUtil_A_1216b8e8e4 METHOD jm1()
   MESSAGE jinit_ImageUtil_ImageUtil_Anon_d_b1dbf3b201 METHOD jm2(l_dx, l_dy, l_image, l_width, l_height)
   METHOD paintControl_1(l_event)
ENDCLASS

CREATE CLASS ImageUtil_ImageUtil_Anon_drawTra_294c296f10_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageUtil_ImageUtil_Anon_drawTra_294c296f10_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUtil_ImageUtil_Anon_drawTra_294c296f10_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUtil_ImageUtil_Anon_drawTra_294c296f10_jstatics
   RETURN Self

METHOD jm1() CLASS ImageUtil_ImageUtil_Anon_drawTra_294c296f10
   ImageUtil_ImageUtil_Anon_drawTra_294c296f10_jcls()
   RETURN Self

        
METHOD jm2(l_dx, l_dy, l_image, l_width, l_height) CLASS ImageUtil_ImageUtil_Anon_drawTra_294c296f10
            ::PaintListener:jinit_PaintListener_0(  )
            ::initFields_ImageUtil_ImageUtil_A_1216b8e8e4()
            Self:f_dx := l_dx
            Self:f_dy := l_dy
            Self:f_image := l_image
            Self:f_width := l_width
            Self:f_height := l_height
   RETURN Self

        
METHOD paintControl_1(l_event) CLASS ImageUtil_ImageUtil_Anon_drawTra_294c296f10
   LOCAL l_gc, l_affineTransform
            l_gc := l_event:f_gc
            l_affineTransform := JTransform():jinit_JTransform_1( l_gc:getDevice_0() )
            l_affineTransform:translate_2( ::f_dx, ::f_dy )
            l_gc:setAntialias_1( SWT_jcls():f_ON )
            l_gc:setInterpolation_1( SWT_jcls():f_HIGH )
            l_gc:drawImage_9( ::f_image, 0, 0, ::f_image:getBounds_0():f_width, ::f_image:getBounds_0():f_height, 0, 0, ::f_width, ::f_height )
        RETURN NIL



