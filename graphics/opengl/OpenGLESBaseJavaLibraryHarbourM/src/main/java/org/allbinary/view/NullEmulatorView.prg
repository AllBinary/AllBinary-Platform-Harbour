// Generated Code Do Not Modify
// package org.allbinary.view
#include "hbclass.ch"

CREATE CLASS NullEmulatorView INHERIT JObject
   METHOD initFields_NullEmulatorView()
   METHOD jifaces()
   METHOD jinit_NullEmulatorView_0()
   METHOD setMidlet_1(l_midlet)
   METHOD onEmulatorInitComplete_1(l_midletActivity)
   METHOD onSetDisplayable_1(l_displayable)
ENDCLASS

CREATE CLASS NullEmulatorView_jstatics
   VAR f_NULL_EMULATOR_VIEW
   METHOD jclinit()
ENDCLASS

FUNCTION NullEmulatorView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullEmulatorView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullEmulatorView_jstatics
    ::f_NULL_EMULATOR_VIEW := NullEmulatorView():jinit_NullEmulatorView_0()
   RETURN Self

METHOD initFields_NullEmulatorView() CLASS NullEmulatorView
   NullEmulatorView_jcls()
   RETURN Self

METHOD jifaces() CLASS NullEmulatorView
   RETURN " EmulatorViewInterface " + ::JObject:jifaces()

METHOD jinit_NullEmulatorView_0() CLASS NullEmulatorView
   ::JObject:jinit_JObject_0()
   ::initFields_NullEmulatorView()
   RETURN Self

    
METHOD setMidlet_1(l_midlet) CLASS NullEmulatorView
    RETURN NIL

    
METHOD onEmulatorInitComplete_1(l_midletActivity) CLASS NullEmulatorView
    RETURN NIL

    
METHOD onSetDisplayable_1(l_displayable) CLASS NullEmulatorView
    RETURN NIL



