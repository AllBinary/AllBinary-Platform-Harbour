// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS CanvasExpandUtil INHERIT JObject
   VAR f_logUtil
   VAR f_stringUtil
   METHOD initFields_CanvasExpandUtil()
   METHOD jinit_CanvasExpandUtil_0()
   METHOD process_4(l_imageProcessorInput, l_increaseX, l_increaseY, l_visitor)
ENDCLASS

CREATE CLASS CanvasExpandUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CanvasExpandUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasExpandUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasExpandUtil_jstatics
    ::f_instance := CanvasExpandUtil():jinit_CanvasExpandUtil_0()
   RETURN Self

METHOD initFields_CanvasExpandUtil() CLASS CanvasExpandUtil
   CanvasExpandUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_CanvasExpandUtil_0() CLASS CanvasExpandUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasExpandUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS CanvasExpandUtil_jstatics
        RETURN CanvasExpandUtil_jcls():f_instance

    
METHOD process_4(l_imageProcessorInput, l_increaseX, l_increaseY, l_visitor) CLASS CanvasExpandUtil
   LOCAL l_imageUtil, l_bufferedImageArray, l_subBufferedImageArray, l_size, l_bufferedImage, l_index, jvforN69669
        l_imageUtil := ImageUtil_jcls():getInstance_0()
        l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
        l_subBufferedImageArray := JR_NewArray( Len( l_bufferedImageArray ), NIL )
        l_size := Len( l_bufferedImageArray )
        l_bufferedImage := NIL
        l_index := 0
        jvforN69669 := .T.
        DO WHILE IIF( jvforN69669, ( jvforN69669 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_bufferedImage := l_bufferedImageArray[ l_index + 1 ]
            l_subBufferedImageArray[ l_index + 1 ] := l_imageUtil:createBufferedImage_4( l_bufferedImage, JR_I32( l_bufferedImage:getWidth_0() + l_increaseX ), JR_I32( l_bufferedImage:getHeight_0() + l_increaseY ), .F. )
            l_visitor:visit_3( l_subBufferedImageArray[ l_index + 1 ], Self:f_stringUtil:f_EMPTY_STRING, l_index )
        ENDDO
    RETURN NIL



