// Generated Code Do Not Modify
// package org.allbinary.android
#include "hbclass.ch"

CREATE CLASS NullAndroidCanvas INHERIT JObject
   METHOD initFields_NullAndroidCanvas()
   METHOD jinit_NullAndroidCanvas_0()
ENDCLASS

CREATE CLASS NullAndroidCanvas_jstatics
   VAR f_NULL_CANVAS
   VAR f_NULL_MEDIA_PLAYER
   METHOD jclinit()
ENDCLASS

FUNCTION NullAndroidCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullAndroidCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullAndroidCanvas_jstatics
    ::f_NULL_CANVAS := Canvas():jinit_Canvas_0()
    ::f_NULL_MEDIA_PLAYER := MediaPlayer():jinit_MediaPlayer_0()
   RETURN Self

METHOD initFields_NullAndroidCanvas() CLASS NullAndroidCanvas
   NullAndroidCanvas_jcls()
   RETURN Self

METHOD jinit_NullAndroidCanvas_0() CLASS NullAndroidCanvas
   ::JObject:jinit_JObject_0()
   ::initFields_NullAndroidCanvas()
   RETURN Self



