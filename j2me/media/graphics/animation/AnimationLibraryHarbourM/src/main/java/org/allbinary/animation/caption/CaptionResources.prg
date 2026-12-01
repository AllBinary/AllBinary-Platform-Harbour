// Generated Code Do Not Modify
// package org.allbinary.animation.caption
#include "hbclass.ch"

CREATE CLASS CaptionResources INHERIT JObject
   METHOD initFields_CaptionResources()
   METHOD jinit_CaptionResources_0()
ENDCLASS

CREATE CLASS CaptionResources_jstatics
   VAR f_RESOURCE INIT e"/character_message_bubbled_box.png"
   METHOD jclinit()
ENDCLASS

FUNCTION CaptionResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CaptionResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CaptionResources_jstatics
   RETURN Self

METHOD initFields_CaptionResources() CLASS CaptionResources
   CaptionResources_jcls()
   RETURN Self

METHOD jinit_CaptionResources_0() CLASS CaptionResources
   ::JObject:jinit_JObject_0()
   ::initFields_CaptionResources()
   RETURN Self



