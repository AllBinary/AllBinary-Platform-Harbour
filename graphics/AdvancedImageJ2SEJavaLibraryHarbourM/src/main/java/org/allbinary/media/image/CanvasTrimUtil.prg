// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS CanvasTrimUtil INHERIT JObject
   VAR f_logUtil
   VAR f_stringUtil
   METHOD initFields_CanvasTrimUtil()
   METHOD jinit_CanvasTrimUtil_0()
   METHOD process_6(l_imageProcessorInput, l_cutCanvasFromLeftReduction, l_cutCanvasFromTopReduction, l_cutCanvasFromRightReduction, l_cutCanvasFromBottomReduction, l_visitor)
ENDCLASS

CREATE CLASS CanvasTrimUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CanvasTrimUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasTrimUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasTrimUtil_jstatics
    ::f_instance := CanvasTrimUtil():jinit_CanvasTrimUtil_0()
   RETURN Self

METHOD initFields_CanvasTrimUtil() CLASS CanvasTrimUtil
   CanvasTrimUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_CanvasTrimUtil_0() CLASS CanvasTrimUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasTrimUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS CanvasTrimUtil_jstatics
        RETURN CanvasTrimUtil_jcls():f_instance

    
METHOD process_6(l_imageProcessorInput, l_cutCanvasFromLeftReduction, l_cutCanvasFromTopReduction, l_cutCanvasFromRightReduction, l_cutCanvasFromBottomReduction, l_visitor) CLASS CanvasTrimUtil
   LOCAL l_bufferedImageArray, l_subBufferedImageArray, l_size, l_bufferedImage, l_index, jvforN67716
        l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
        l_subBufferedImageArray := JR_NewArray( Len( l_bufferedImageArray ), NIL )
        l_size := Len( l_bufferedImageArray )
        l_bufferedImage := NIL
        l_index := 0
        jvforN67716 := .T.
        DO WHILE IIF( jvforN67716, ( jvforN67716 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_bufferedImage := l_bufferedImageArray[ l_index + 1 ]
            l_subBufferedImageArray[ l_index + 1 ] := l_bufferedImage:getSubimage_4( l_cutCanvasFromLeftReduction, l_cutCanvasFromTopReduction, ( ( l_bufferedImage:getWidth_0() - l_cutCanvasFromLeftReduction ) - l_cutCanvasFromRightReduction ), ( ( l_bufferedImage:getHeight_0() - l_cutCanvasFromTopReduction ) - l_cutCanvasFromBottomReduction ) )
            l_visitor:visit_3( l_subBufferedImageArray[ l_index + 1 ], Self:f_stringUtil:f_EMPTY_STRING, l_index )
        ENDDO
    RETURN NIL



