// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS AndroidResources INHERIT JObject
   VAR f_drawable
   VAR f_id
   VAR f_layout
   VAR f_raw
   VAR f_string
   METHOD initFields_AndroidResources()
   METHOD jinit_AndroidResources_0()
ENDCLASS

CREATE CLASS AndroidResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AndroidResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidResources_jstatics
    ::f_instance := AndroidResources():jinit_AndroidResources_0()
   RETURN Self

METHOD initFields_AndroidResources() CLASS AndroidResources
   AndroidResources_jcls()
    ::f_drawable := R_drawable():jinit_R_drawable_0()
    ::f_id := R_id():jinit_R_id_0()
    ::f_layout := R_layout():jinit_R_layout_0()
    ::f_raw := R_raw():jinit_R_raw_0()
    ::f_string := R_string():jinit_R_string_0()
   RETURN Self

METHOD jinit_AndroidResources_0() CLASS AndroidResources
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidResources()
   RETURN Self

    
METHOD getInstance_0() CLASS AndroidResources_jstatics
        RETURN AndroidResources_jcls():f_instance



