// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS CommandTag INHERIT CustomTagSupport
   VAR f_tagStrings
   VAR f_command
   METHOD initFields_CommandTag()
   METHOD jinit_CommandTag_0()
   METHOD setCommand_1(l_command)
   METHOD getCommand_0()
ENDCLASS

CREATE CLASS CommandTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CommandTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommandTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommandTag_jstatics
   RETURN Self

METHOD initFields_CommandTag() CLASS CommandTag
   CommandTag_jcls()
    ::f_tagStrings := TagStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CommandTag_0() CLASS CommandTag
   ::CustomTagSupport:jinit_CustomTagSupport_0()
   ::initFields_CommandTag()
   RETURN Self

    
METHOD setCommand_1(l_command) CLASS CommandTag
        Self:f_command := l_command
    RETURN NIL

    
METHOD getCommand_0() CLASS CommandTag
        RETURN Self:f_command



