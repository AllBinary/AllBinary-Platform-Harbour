// Generated Code Do Not Modify
// package javax.microedition.lcdui
#include "hbclass.ch"

CREATE CLASS PreLoadPlatformImage INHERIT PlatformImage
   METHOD initFields_PreLoadPlatformImage()
   METHOD jinit_PreLoadPlatformImage_0()
ENDCLASS

CREATE CLASS PreLoadPlatformImage_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PreLoadPlatformImage_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreLoadPlatformImage_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreLoadPlatformImage_jstatics
    ::f_instance := PreLoadPlatformImage():jinit_PreLoadPlatformImage_0()
   RETURN Self

METHOD initFields_PreLoadPlatformImage() CLASS PreLoadPlatformImage
   PreLoadPlatformImage_jcls()
   RETURN Self

METHOD jinit_PreLoadPlatformImage_0() CLASS PreLoadPlatformImage
   ::PlatformImage:jinit_PlatformImage_0()
   ::initFields_PreLoadPlatformImage()
   RETURN Self

    
METHOD getInstance_0() CLASS PreLoadPlatformImage_jstatics
        RETURN PreLoadPlatformImage_jcls():f_instance



