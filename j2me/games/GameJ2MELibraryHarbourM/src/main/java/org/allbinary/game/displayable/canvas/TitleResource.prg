// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS TitleResource INHERIT JObject
   METHOD initFields_TitleResource()
   METHOD jinit_TitleResource_0()
ENDCLASS

CREATE CLASS TitleResource_jstatics
   VAR f_RESOURCE_TITLE INIT e"/title_sprite_100_by_100.png"
   METHOD jclinit()
ENDCLASS

FUNCTION TitleResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TitleResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TitleResource_jstatics
   RETURN Self

METHOD initFields_TitleResource() CLASS TitleResource
   TitleResource_jcls()
   RETURN Self

METHOD jinit_TitleResource_0() CLASS TitleResource
   ::JObject:jinit_JObject_0()
   ::initFields_TitleResource()
   RETURN Self



