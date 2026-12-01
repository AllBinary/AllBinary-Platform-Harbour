// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS TagStrings INHERIT JObject
   VAR f_DO_START_TAG
   METHOD initFields_TagStrings()
   METHOD jinit_TagStrings_0()
ENDCLASS

CREATE CLASS TagStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TagStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TagStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TagStrings_jstatics
    ::f_instance := TagStrings():jinit_TagStrings_0()
   RETURN Self

METHOD initFields_TagStrings() CLASS TagStrings
   TagStrings_jcls()
    ::f_DO_START_TAG := e"doStartTag"
   RETURN Self

METHOD jinit_TagStrings_0() CLASS TagStrings
   ::JObject:jinit_JObject_0()
   ::initFields_TagStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS TagStrings_jstatics
        RETURN TagStrings_jcls():f_instance



