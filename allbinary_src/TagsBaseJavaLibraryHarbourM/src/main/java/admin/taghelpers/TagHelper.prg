// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS TagHelper INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_TagHelper()
   METHOD jifaces()
   METHOD jinit_TagHelper_0()
ENDCLASS

CREATE CLASS TagHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TagHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TagHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TagHelper_jstatics
   RETURN Self

METHOD initFields_TagHelper() CLASS TagHelper
   TagHelper_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TagHelper
   RETURN " TagHelperInterface " + ::JObject:jifaces()

METHOD jinit_TagHelper_0() CLASS TagHelper
   ::JObject:jinit_JObject_0()
   ::initFields_TagHelper()
   RETURN Self



