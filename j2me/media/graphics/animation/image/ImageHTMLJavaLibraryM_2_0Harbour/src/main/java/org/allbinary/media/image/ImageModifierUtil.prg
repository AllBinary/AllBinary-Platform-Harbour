// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageModifierUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_resourceCallbackStrings
   VAR f_playnUtil
   VAR f_alphaArray
   METHOD initFields_ImageModifierUtil()
   METHOD jinit_ImageModifierUtil_0()
   METHOD setColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor)
   METHOD changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor)
   METHOD setAlpha_4(l_originalImage, l_image, l_imageIndex, l_alpha)
   METHOD setAlphaF_4(l_originalImage, l_image, l_imageIndex, l_alpha)
   METHOD setAlpha2_4(l_originalImage, l_image, l_imageIndex, l_alpha)
   METHOD setAlpha3_2(l_image, l_alpha)
   METHOD getImageArray_1(l_originalImageArray)
   METHOD handleImage_3(l_imageArray, l_index, l_image)
   METHOD copy_4(l_imageArray, l_index, l_image, l_image3)
   METHOD reset_0()
ENDCLASS

CREATE CLASS ImageModifierUtil_jstatics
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
   RETURN Self

METHOD initFields_ImageModifierUtil() CLASS ImageModifierUtil
   ImageModifierUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_resourceCallbackStrings := ResourceCallbackStrings_jcls():getInstance_0()
    ::f_playnUtil := HTMLPlaynUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_ImageModifierUtil_0() CLASS ImageModifierUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageModifierUtil()
   RETURN Self

    
METHOD getInstanceOrCreate_0() CLASS ImageModifierUtil_jstatics
        RETURN ImageModifierUtil():jinit_ImageModifierUtil_0()

    
METHOD setColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) CLASS ImageModifierUtil
    RETURN NIL

    
METHOD changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) CLASS ImageModifierUtil
    RETURN NIL

    
METHOD setAlpha_4(l_originalImage, l_image, l_imageIndex, l_alpha) CLASS ImageModifierUtil
   LOCAL l_alphaF, l_alphaFloat
        l_alphaF := JR_F32( l_alpha )
        l_alphaFloat := JR_F32( JR_FDiv( l_alphaF, 255.0 ) )
        ::setAlphaF_4( l_originalImage, l_image, l_imageIndex, l_alphaFloat )
    RETURN NIL

    
METHOD setAlphaF_4(l_originalImage, l_image, l_imageIndex, l_alpha) CLASS ImageModifierUtil
        IF Self:f_alphaArray[ l_imageIndex + 1 ]
            Self:f_alphaArray[ l_imageIndex + 1 ] := .F.
            ::setAlpha2_4( l_originalImage, l_image, l_imageIndex, l_alpha )
        ENDIF
    RETURN NIL

    
METHOD setAlpha2_4(l_originalImage, l_image, l_imageIndex, l_alpha) CLASS ImageModifierUtil
   LOCAL l_htmlImage, l_canvasImage, l_originalPlaynImage, l_canvas
        l_htmlImage := l_image
        l_canvasImage := l_htmlImage:getImage_0()
        l_originalPlaynImage := (l_originalImage):getImage_0()
        l_canvas := Self:f_playnUtil:getCanvas_1( l_canvasImage )
        l_canvas:clear_0()
        l_canvas:setAlpha_1( l_alpha )
        l_canvas:draw_3( l_originalPlaynImage, 0, 0 )
    RETURN NIL

    
METHOD setAlpha3_2(l_image, l_alpha) CLASS ImageModifierUtil
   LOCAL l_alphaF, l_alphaFloat, l_htmlImage, l_canvasImage, l_canvas
        l_alphaF := l_alpha
        l_alphaFloat := JR_F32( JR_FDiv( l_alphaF, 255.0 ) )
        l_htmlImage := l_image
        l_canvasImage := l_htmlImage:getImage_0()
        l_canvas := Self:f_playnUtil:getCanvas_1( l_canvasImage )
        l_canvas:setAlpha_1( l_alphaFloat )
    RETURN NIL

    
METHOD getImageArray_1(l_originalImageArray) CLASS ImageModifierUtil
   LOCAL l_size, l_imageArray, l_index, jvforN79883
        l_size := Len( l_originalImageArray )
        Self:f_alphaArray := JR_NewArray( l_size, .F. )
        l_imageArray := JR_NewArray( l_size, NIL )
        l_index := 0
        jvforN79883 := .T.
        DO WHILE IIF( jvforN79883, ( jvforN79883 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_imageArray[ l_index + 1 ] := l_originalImageArray[ l_index + 1 ]
            ::handleImage_3( l_imageArray, l_index, l_originalImageArray[ l_index + 1 ] )
        ENDDO
        RETURN l_imageArray

    
METHOD handleImage_3(l_imageArray, l_index, l_image) CLASS ImageModifierUtil
   LOCAL l_image3, l_callback
        l_image3 := (l_image):getImage_0()
        IF ( l_image3 != NIL )
            IF ( ( l_image3:isReady_0() .OR. ( ( l_image3:width_0() + l_image3:height_0() ) <= 0 ) ) .OR. ( JR_Eq( l_image:getName_0(), Self:f_resourceCallbackStrings:f_FROM_DATA ) ) )
                ::copy_4( l_imageArray, l_index, l_image, l_image3 )
            ELSE
                l_callback := ImageModifierUtil_ImageCopyCallback():jinit_ImageModifierUtil_ImageCopyCallback_5( Self, l_imageArray, l_index, l_image, l_image3 )
                l_image3:addCallback_1( l_callback )
            ENDIF
        ELSE
            Self:f_logUtil:putF_3( ( Self:f_resourceCallbackStrings:f_NULL + JR_BoolString( l_image:isMutable_0() ) ), Self, Self:f_resourceCallbackStrings:f_HANDLE_IMAGE )
        ENDIF
    RETURN NIL

    
METHOD copy_4(l_imageArray, l_index, l_image, l_image3) CLASS ImageModifierUtil
   LOCAL l_image2, l_graphics, jvcN81853, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_image2 := Image_jcls():createImageWH_2( JR_D2I( l_image3:width_0() ), JR_D2I( l_image3:height_0() ) )
            l_graphics := l_image2:getGraphics_0()
            l_graphics:drawImage_4( l_image, 0, 0, Anchor_jcls():f_TOP_LEFT )
            l_imageArray[ l_index + 1 ] := l_image2
        RECOVER USING jvcN81853
            IF ValType( jvcN81853 ) != "C"
                jvcN81853 := JR_Caught( jvcN81853 )
                IF JR_InstanceOf( jvcN81853, "Exception" )
                l_e := jvcN81853
            Self:f_logUtil:putF_3( ( Self:f_commonStrings:f_EXCEPTION_LABEL + ::f_resourceCallbackStrings:f_DONE ), Self, ::f_resourceCallbackStrings:f_HANDLE_IMAGE )
                ELSE
                    Break( jvcN81853 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD reset_0() CLASS ImageModifierUtil
   LOCAL l_size, l_index, jvforN82402
        l_size := Len( Self:f_alphaArray )
        l_index := 0
        jvforN82402 := .T.
        DO WHILE IIF( jvforN82402, ( jvforN82402 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_alphaArray[ l_index + 1 ] := .T.
        ENDDO
    RETURN NIL


CREATE CLASS ImageModifierUtil_ImageCopyCallback INHERIT JObject
   VAR f_imageModifierUtil
   VAR f_imageArray
   VAR f_index INIT 0
   VAR f_image
   VAR f_image3
   MESSAGE initFields_ImageModifierUtil_Ima_d8a8e6ce59 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageModifierUtil_ImageCopyCallback_5 METHOD jm2(l_imageModifierUtil, l_imageArray, l_index, l_image, l_image3)
   METHOD onSuccess_1(l_resource)
   METHOD onFailure_1(l_e)
ENDCLASS

CREATE CLASS ImageModifierUtil_ImageCopyCallback_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageModifierUtil_ImageCopyCallback_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageModifierUtil_ImageCopyCallback_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageModifierUtil_ImageCopyCallback_jstatics
   RETURN Self

METHOD jm1() CLASS ImageModifierUtil_ImageCopyCallback
   ImageModifierUtil_ImageCopyCallback_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageModifierUtil_ImageCopyCallback
   RETURN " Callback " + ::JObject:jifaces()

        
METHOD jm2(l_imageModifierUtil, l_imageArray, l_index, l_image, l_image3) CLASS ImageModifierUtil_ImageCopyCallback
   ::JObject:jinit_JObject_0()
   ::initFields_ImageModifierUtil_Ima_d8a8e6ce59()
            Self:f_imageModifierUtil := l_imageModifierUtil
            Self:f_imageArray := l_imageArray
            Self:f_index := l_index
            Self:f_image := l_image
            Self:f_image3 := l_image3
   RETURN Self

        
METHOD onSuccess_1(l_resource) CLASS ImageModifierUtil_ImageCopyCallback
   LOCAL l_logUtil, l_resourceCallbackStrings
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_resourceCallbackStrings := Self:f_imageModifierUtil:f_resourceCallbackStrings
            l_logUtil:putF_3( ( l_resourceCallbackStrings:f_DONE + Self:f_image:getName_0() ), Self, l_resourceCallbackStrings:f_HANDLE_IMAGE )
            Self:f_imageModifierUtil:copy_4( Self:f_imageArray, Self:f_index, Self:f_image, Self:f_image3 )
        RETURN NIL

        
METHOD onFailure_1(l_e) CLASS ImageModifierUtil_ImageCopyCallback
   LOCAL l_logUtil, l_resourceCallbackStrings
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_resourceCallbackStrings := Self:f_imageModifierUtil:f_resourceCallbackStrings
            l_logUtil:put_4( StringMaker():jinit_StringMaker_0():append_1( Self:f_imageModifierUtil:f_commonStrings:f_EXCEPTION_LABEL ):append_1( l_resourceCallbackStrings:f_ERROR ):append_1( Self:f_image:getName_0() ):toString_0(), Self, l_resourceCallbackStrings:f_HANDLE_IMAGE, l_e )
        RETURN NIL



