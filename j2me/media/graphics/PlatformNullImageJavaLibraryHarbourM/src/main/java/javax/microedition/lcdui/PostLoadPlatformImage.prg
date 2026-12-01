// Generated Code Do Not Modify
// package javax.microedition.lcdui
#include "hbclass.ch"

CREATE CLASS PostLoadPlatformImage INHERIT PlatformImage
   METHOD initFields_PostLoadPlatformImage()
   METHOD jinit_PostLoadPlatformImage_0()
ENDCLASS

CREATE CLASS PostLoadPlatformImage_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PostLoadPlatformImage_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PostLoadPlatformImage_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PostLoadPlatformImage_jstatics
    ::f_instance := PostLoadPlatformImage():jinit_PostLoadPlatformImage_0()
   RETURN Self

METHOD initFields_PostLoadPlatformImage() CLASS PostLoadPlatformImage
   PostLoadPlatformImage_jcls()
   RETURN Self

METHOD jinit_PostLoadPlatformImage_0() CLASS PostLoadPlatformImage
   ::PlatformImage:jinit_PlatformImage_0()
   ::initFields_PostLoadPlatformImage()
   RETURN Self

    
METHOD getInstance_0() CLASS PostLoadPlatformImage_jstatics
        RETURN PostLoadPlatformImage_jcls():f_instance



