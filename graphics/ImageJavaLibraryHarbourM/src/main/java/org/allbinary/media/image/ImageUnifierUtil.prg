// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageUnifierUtil INHERIT JObject
   VAR f_logUtil
   VAR f_imageUtil
   METHOD initFields_ImageUnifierUtil()
   METHOD jinit_ImageUnifierUtil_0()
   METHOD getDefaultConfiguration_0()
   METHOD getImage_2(l_bufferedImageArray, l_imageUnifierProperties)
ENDCLASS

CREATE CLASS ImageUnifierUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageUnifierUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageUnifierUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageUnifierUtil_jstatics
    ::f_instance := ImageUnifierUtil():jinit_ImageUnifierUtil_0()
   RETURN Self

METHOD initFields_ImageUnifierUtil() CLASS ImageUnifierUtil
   ImageUnifierUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_imageUtil := ImageUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageUnifierUtil_jstatics
        RETURN ImageUnifierUtil_jcls():f_instance

    
METHOD jinit_ImageUnifierUtil_0() CLASS ImageUnifierUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageUnifierUtil()
   RETURN Self

    
METHOD getDefaultConfiguration_0() CLASS ImageUnifierUtil
   LOCAL l_ge, l_gd
        l_ge := GraphicsEnvironment_jcls():getLocalGraphicsEnvironment_0()
        l_gd := l_ge:getDefaultScreenDevice_0()
        RETURN l_gd:getDefaultConfiguration_0()

    
METHOD getImage_2(l_bufferedImageArray, l_imageUnifierProperties) CLASS ImageUnifierUtil
   LOCAL l_newBufferedImage, l_commonLabels, l_g, l_columnIndex, l_rowIndex, l_index, jvforN69972, l_x, l_y, l_totalColumnsMinusOne
        l_newBufferedImage := Self:f_imageUtil:create_2( l_imageUnifierProperties:getWidth_0(), l_imageUnifierProperties:getHeight_0() )
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        Self:f_logUtil:putF_3( ( ( ( ( e"Setting Image - " + l_commonLabels:f_WIDTH_LABEL ) + JR_Str( l_newBufferedImage:getWidth_0() ) ) + l_commonLabels:f_HEIGHT_LABEL ) + JR_Str( l_newBufferedImage:getHeight_0() ) ), Self, e"getImage" )
        l_g := l_newBufferedImage:createGraphics_0()
        l_columnIndex := 0
        l_rowIndex := 0
        l_index := 0
        jvforN69972 := .T.
        DO WHILE IIF( jvforN69972, ( jvforN69972 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
            l_x := JR_I32( l_imageUnifierProperties:getImageUnifierCell_0():getWidth_0():intValue_0() * ( l_columnIndex++ ) )
            l_y := JR_I32( l_imageUnifierProperties:getImageUnifierCell_0():getHeight_0():intValue_0() * l_rowIndex )
            Self:f_logUtil:putF_3( ( ( ( ( ( e"Adding Image: " + JR_Str( l_index ) ) + e" x: " ) + JR_Str( l_x ) ) + e" y: " ) + JR_Str( l_y ) ), Self, e"getImage" )
            l_g:drawImage_6( l_bufferedImageArray[ l_index + 1 ], l_x, l_y, l_imageUnifierProperties:getImageUnifierCell_0():getWidth_0():intValue_0(), l_imageUnifierProperties:getImageUnifierCell_0():getHeight_0():intValue_0(), NIL )
            l_totalColumnsMinusOne := (JR_I32( l_imageUnifierProperties:getColumns_0():intValue_0() - 1 ))
            IF ( l_columnIndex > l_totalColumnsMinusOne )
                l_rowIndex++
                l_columnIndex := 0
            ENDIF
        ENDDO
        l_g:dispose_0()
        RETURN l_newBufferedImage



