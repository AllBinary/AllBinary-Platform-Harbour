// Generated Code Do Not Modify
// package org.allbinary.logic.control.contraints.display.browser
#include "hbclass.ch"

CREATE CLASS DisplayInBrowserContraints INHERIT JObject
   VAR f_frameable INIT .F.
   VAR f_mountable INIT .F.
   VAR f_quickFrameable INIT .F.
   VAR f_mountedLink
   MESSAGE initFields_DisplayInBrowserContraints METHOD jm1()
   METHOD jifaces()
   METHOD jinit_DisplayInBrowserContraints_1(l_node)
   METHOD isMountable_0()
   METHOD setMountable_1(l_mountable)
   METHOD isFrameable_0()
   METHOD setFrameable_1(l_frameable)
   METHOD isQuickFrameable_0()
   METHOD setQuickFrameable_1(l_quickFrameable)
   METHOD getMountedLink_0()
   METHOD setMountedLink_1(l_mountedLink)
ENDCLASS

CREATE CLASS DisplayInBrowserContraints_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DisplayInBrowserContraints_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisplayInBrowserContraints_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisplayInBrowserContraints_jstatics
   RETURN Self

METHOD jm1() CLASS DisplayInBrowserContraints
   DisplayInBrowserContraints_jcls()
   RETURN Self

METHOD jifaces() CLASS DisplayInBrowserContraints
   RETURN " DisplayInBrowserContraintsInterface " + ::JObject:jifaces()

    
METHOD jinit_DisplayInBrowserContraints_1(l_node) CLASS DisplayInBrowserContraints
   ::JObject:jinit_JObject_0()
   ::initFields_DisplayInBrowserContraints()
   RETURN Self

    
METHOD isMountable_0() CLASS DisplayInBrowserContraints
        RETURN Self:f_mountable

    
METHOD setMountable_1(l_mountable) CLASS DisplayInBrowserContraints
        Self:f_mountable := l_mountable
    RETURN NIL

    
METHOD isFrameable_0() CLASS DisplayInBrowserContraints
        RETURN Self:f_frameable

    
METHOD setFrameable_1(l_frameable) CLASS DisplayInBrowserContraints
        Self:f_frameable := l_frameable
    RETURN NIL

    
METHOD isQuickFrameable_0() CLASS DisplayInBrowserContraints
        RETURN Self:f_quickFrameable

    
METHOD setQuickFrameable_1(l_quickFrameable) CLASS DisplayInBrowserContraints
        Self:f_quickFrameable := l_quickFrameable
    RETURN NIL

    
METHOD getMountedLink_0() CLASS DisplayInBrowserContraints
        RETURN Self:f_mountedLink

    
METHOD setMountedLink_1(l_mountedLink) CLASS DisplayInBrowserContraints
        Self:f_mountedLink := l_mountedLink
    RETURN NIL



