// Generated Code Do Not Modify
// package javax.microedition.lcdui
#include "hbclass.ch"

CREATE CLASS NullImage INHERIT JObject
   METHOD initFields_NullImage()
   METHOD jinit_NullImage_0()
ENDCLASS

CREATE CLASS NullImage_jstatics
   VAR f_NULL_IMAGE_ARRAY
   VAR f_NULL_IMAGE
   METHOD jclinit()
ENDCLASS

FUNCTION NullImage_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullImage_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullImage_jstatics
    ::f_NULL_IMAGE_ARRAY := JR_NewArray( 0, NIL )
    ::f_NULL_IMAGE := Image():jinit_Image_0()
   RETURN Self

METHOD initFields_NullImage() CLASS NullImage
   NullImage_jcls()
   RETURN Self

METHOD jinit_NullImage_0() CLASS NullImage
   ::JObject:jinit_JObject_0()
   ::initFields_NullImage()
   RETURN Self



