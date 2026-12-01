// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#include "hbclass.ch"

CREATE CLASS GDLazyResources INHERIT JObject
   VAR f_imageResourceWidthArray
   VAR f_imageResourceHeightArray
   VAR f_requiredResourcesBeforeLoadingArray
   METHOD initFields_GDLazyResources()
   METHOD jinit_GDLazyResources_0()
ENDCLASS

CREATE CLASS GDLazyResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GDLazyResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GDLazyResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GDLazyResources_jstatics
    ::f_instance := GDLazyResources():jinit_GDLazyResources_0()
   RETURN Self

METHOD initFields_GDLazyResources() CLASS GDLazyResources
   GDLazyResources_jcls()
    ::f_imageResourceWidthArray := {  }
    ::f_imageResourceHeightArray := {  }
    ::f_requiredResourcesBeforeLoadingArray := {  }
   RETURN Self

METHOD jinit_GDLazyResources_0() CLASS GDLazyResources
   ::JObject:jinit_JObject_0()
   ::initFields_GDLazyResources()
   RETURN Self

    
METHOD getInstance_0() CLASS GDLazyResources_jstatics
        RETURN GDLazyResources_jcls():f_instance



