// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS CustomTagSupport INHERIT TagSupport
   VAR f_commonStrings
   VAR f_tagStrings
   METHOD initFields_CustomTagSupport()
   METHOD jinit_CustomTagSupport_0()
ENDCLASS

CREATE CLASS CustomTagSupport_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomTagSupport_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomTagSupport_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomTagSupport_jstatics
   RETURN Self

METHOD initFields_CustomTagSupport() CLASS CustomTagSupport
   CustomTagSupport_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_tagStrings := TagStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_CustomTagSupport_0() CLASS CustomTagSupport
   ::TagSupport:jinit_TagSupport_0()
   ::initFields_CustomTagSupport()
   RETURN Self



