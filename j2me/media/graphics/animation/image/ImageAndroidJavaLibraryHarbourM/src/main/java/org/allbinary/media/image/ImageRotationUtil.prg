// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageRotationUtil INHERIT JObject
   VAR f_matrix
   VAR f_anchor INIT 0
   METHOD initFields_ImageRotationUtil()
   METHOD jinit_ImageRotationUtil_0()
   METHOD createRotatedImage_2(l_originalImage, l_rotationInDegrees)
ENDCLASS

CREATE CLASS ImageRotationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageRotationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageRotationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageRotationUtil_jstatics
    ::f_instance := ImageRotationUtil():jinit_ImageRotationUtil_0()
   RETURN Self

METHOD initFields_ImageRotationUtil() CLASS ImageRotationUtil
   ImageRotationUtil_jcls()
    ::f_matrix := Matrix():jinit_Matrix_0()
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD getInstance_0() CLASS ImageRotationUtil_jstatics
        RETURN ImageRotationUtil_jcls():f_instance

    
METHOD jinit_ImageRotationUtil_0() CLASS ImageRotationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageRotationUtil()
   RETURN Self

    
METHOD createRotatedImage_2(l_originalImage, l_rotationInDegrees) CLASS ImageRotationUtil
   LOCAL l_image, l_bitmap, l_width, l_height, l_canvas
        l_image := ImageCreationUtil_jcls():getInstance_0():createImageWH_2( l_originalImage:getWidth_0(), l_originalImage:getHeight_0() )
        IF l_image:isMutable_0()
            l_bitmap := (l_image):getBitmap_0()
            l_width := l_bitmap:getWidth_0()
            l_height := l_bitmap:getHeight_0()
            Self:f_matrix:setRotate_3( JR_F32( l_rotationInDegrees ), JR_F32( (hb_bitShift( l_width, - hb_bitAnd( 1, 31 ) )) ), JR_F32( (hb_bitShift( l_height, - hb_bitAnd( 1, 31 ) )) ) )
            l_canvas := (l_image):getCanvas_0()
            l_canvas:concat_1( Self:f_matrix )
            l_image:getGraphics_0():drawImage_4( l_originalImage, 0, 0, Self:f_anchor )
            RETURN l_image
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Mutable" ) ) )
        ENDIF
    RETURN NIL



