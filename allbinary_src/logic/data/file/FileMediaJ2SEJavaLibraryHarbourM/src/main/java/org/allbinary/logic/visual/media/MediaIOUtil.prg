// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media
#include "hbclass.ch"

CREATE CLASS MediaIOUtil INHERIT JObject
   METHOD initFields_MediaIOUtil()
   METHOD jinit_MediaIOUtil_0()
   METHOD getReaderFormatNames_0()
   METHOD getWriterFormatNames_0()
ENDCLASS

CREATE CLASS MediaIOUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MediaIOUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MediaIOUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MediaIOUtil_jstatics
    ::f_instance := MediaIOUtil():jinit_MediaIOUtil_0()
   RETURN Self

METHOD initFields_MediaIOUtil() CLASS MediaIOUtil
   MediaIOUtil_jcls()
   RETURN Self

METHOD jinit_MediaIOUtil_0() CLASS MediaIOUtil
   ::JObject:jinit_JObject_0()
   ::initFields_MediaIOUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS MediaIOUtil_jstatics
        RETURN MediaIOUtil_jcls():f_instance

    
METHOD getReaderFormatNames_0() CLASS MediaIOUtil
        RETURN ImageIO_jcls():getReaderFormatNames_0()

    
METHOD getWriterFormatNames_0() CLASS MediaIOUtil
        RETURN ImageIO_jcls():getWriterFormatNames_0()



