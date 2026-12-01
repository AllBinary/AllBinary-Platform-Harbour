// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS MirrorImageUtil INHERIT JObject
   VAR f_logUtil
   VAR f_imageUtil
   METHOD initFields_MirrorImageUtil()
   METHOD jinit_MirrorImageUtil_0()
   METHOD getImage_3(l_bufferedImage, l_verticle, l_horizontal)
   METHOD getImages_3(l_bufferedImage, l_verticle, l_horizontal)
ENDCLASS

CREATE CLASS MirrorImageUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MirrorImageUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MirrorImageUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MirrorImageUtil_jstatics
    ::f_instance := MirrorImageUtil():jinit_MirrorImageUtil_0()
   RETURN Self

METHOD initFields_MirrorImageUtil() CLASS MirrorImageUtil
   MirrorImageUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_imageUtil := ImageUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS MirrorImageUtil_jstatics
        RETURN MirrorImageUtil_jcls():f_instance

    
METHOD jinit_MirrorImageUtil_0() CLASS MirrorImageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_MirrorImageUtil()
   RETURN Self

    
METHOD getImage_3(l_bufferedImage, l_verticle, l_horizontal) CLASS MirrorImageUtil
   LOCAL l_newBufferedImage, l_g, l_tx, l_op
        Self:f_logUtil:putF_3( e"Starting", Self, e"getImage" )
        l_newBufferedImage := Self:f_imageUtil:create_2( l_bufferedImage:getWidth_1( NIL ), l_bufferedImage:getHeight_1( NIL ) )
        l_g := l_newBufferedImage:createGraphics_0()
        IF l_verticle
            l_tx := AffineTransform_jcls():getScaleInstance_2( 1, JR_I32( - ( 1 ) ) )
            l_tx:translate_2( 0, ( - ( l_bufferedImage:getHeight_1( NIL ) ) ) )
            l_op := AffineTransformOp():jinit_AffineTransformOp_2( l_tx, AffineTransformOp_jcls():f_TYPE_NEAREST_NEIGHBOR )
            l_bufferedImage := l_op:filter_2( l_bufferedImage, NIL )
        ENDIF
        IF l_horizontal
            l_tx := AffineTransform_jcls():getScaleInstance_2( JR_I32( - ( 1 ) ), 1 )
            l_tx:translate_2( ( - ( l_bufferedImage:getWidth_1( NIL ) ) ), 0 )
            l_op := AffineTransformOp():jinit_AffineTransformOp_2( l_tx, AffineTransformOp_jcls():f_TYPE_NEAREST_NEIGHBOR )
            l_bufferedImage := l_op:filter_2( l_bufferedImage, NIL )
        ENDIF
        l_g:drawImage_6( l_bufferedImage, 0, 0, l_bufferedImage:getWidth_1( NIL ), l_bufferedImage:getHeight_1( NIL ), NIL )
        l_g:dispose_0()
        RETURN l_newBufferedImage

    
METHOD getImages_3(l_bufferedImage, l_verticle, l_horizontal) CLASS MirrorImageUtil
   LOCAL l_width, l_height, l_cellHeight, l_cellWidth, l_numberOfFramesPerOrientation, l_numberOfFrames, l_bufferedImageArray, l_y, l_index, jvforN70455, l_x, jvforN70653
        l_width := l_bufferedImage:getWidth_0()
        l_height := l_bufferedImage:getHeight_0()
        l_cellHeight := l_height
        l_cellWidth := l_height
        l_numberOfFramesPerOrientation := JR_IDiv( l_width, l_cellWidth )
        l_numberOfFrames := l_numberOfFramesPerOrientation
        IF l_verticle
            l_numberOfFrames := JR_I32( l_numberOfFrames * 2 )
        ENDIF
        IF l_horizontal
            l_numberOfFrames := JR_I32( l_numberOfFrames * 2 )
        ENDIF
        Self:f_logUtil:putF_3( ( ( ( e"numberOfFramesPerOrientation: " + JR_Str( l_numberOfFramesPerOrientation ) ) + e" numberOfFrames: " ) + JR_Str( l_numberOfFrames ) ), Self, e"getImages" )
        l_bufferedImageArray := JR_NewArray( l_numberOfFrames, NIL )
        l_y := 0
        l_index := 0
        jvforN70455 := .T.
        DO WHILE IIF( jvforN70455, ( jvforN70455 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfFramesPerOrientation ) )
            l_x := JR_I32( l_index * l_cellWidth )
            l_bufferedImageArray[ l_index + 1 ] := l_bufferedImage:getSubimage_4( l_x, l_y, l_cellWidth, l_cellHeight )
        ENDDO
        l_index := 0
        jvforN70653 := .T.
        DO WHILE IIF( jvforN70653, ( jvforN70653 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfFramesPerOrientation ) )
            l_bufferedImageArray[ JR_I32( l_index + l_numberOfFramesPerOrientation ) + 1 ] := ::getImage_3( l_bufferedImageArray[ l_index + 1 ], l_verticle, l_horizontal )
        ENDDO
        RETURN l_bufferedImageArray



