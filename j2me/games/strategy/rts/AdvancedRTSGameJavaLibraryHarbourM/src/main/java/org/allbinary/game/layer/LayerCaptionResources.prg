// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS LayerCaptionResources INHERIT JObject
   VAR f_RESOURCE
   METHOD initFields_LayerCaptionResources()
   METHOD jinit_LayerCaptionResources_0()
ENDCLASS

CREATE CLASS LayerCaptionResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LayerCaptionResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerCaptionResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerCaptionResources_jstatics
    ::f_instance := LayerCaptionResources():jinit_LayerCaptionResources_0()
   RETURN Self

METHOD initFields_LayerCaptionResources() CLASS LayerCaptionResources
   LayerCaptionResources_jcls()
    ::f_RESOURCE := e"/unit_message_bubbled_box.png"
   RETURN Self

    
METHOD getInstance_0() CLASS LayerCaptionResources_jstatics
        RETURN LayerCaptionResources_jcls():f_instance

    
METHOD jinit_LayerCaptionResources_0() CLASS LayerCaptionResources
   ::JObject:jinit_JObject_0()
   ::initFields_LayerCaptionResources()
   RETURN Self



