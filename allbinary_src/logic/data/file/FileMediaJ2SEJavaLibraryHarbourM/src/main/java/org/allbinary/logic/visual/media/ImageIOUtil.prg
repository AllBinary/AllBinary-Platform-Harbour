// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media
#include "hbclass.ch"

CREATE CLASS ImageIOUtil INHERIT JObject
   METHOD initFields_ImageIOUtil()
   METHOD jinit_ImageIOUtil_0()
ENDCLASS

CREATE CLASS ImageIOUtil_jstatics
   METHOD jclinit()
   METHOD read_1(l_file)
   METHOD write_3(l_renderedImage, l_name, l_file)
ENDCLASS

FUNCTION ImageIOUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageIOUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageIOUtil_jstatics
   RETURN Self

METHOD initFields_ImageIOUtil() CLASS ImageIOUtil
   ImageIOUtil_jcls()
   RETURN Self

METHOD jinit_ImageIOUtil_0() CLASS ImageIOUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageIOUtil()
   RETURN Self

    
METHOD read_1(l_file) CLASS ImageIOUtil_jstatics
        RETURN ImageIO_jcls():read_1( AbFileNativeUtil_jcls():get_1( l_file ) )

    
METHOD write_3(l_renderedImage, l_name, l_file) CLASS ImageIOUtil_jstatics
        RETURN ImageIO_jcls():write_3( l_renderedImage, l_name, AbFileNativeUtil_jcls():get_1( l_file ) )



