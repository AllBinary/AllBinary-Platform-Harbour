// Generated Code Do Not Modify
// package org.allbinary.logic.system.os
#include "hbclass.ch"

CREATE CLASS OperatingSystems INHERIT JObject
   VAR f_LINUX
   VAR f_WINDOWS
   VAR f_SOLARIS
   VAR f_WINDOWS2000
   VAR f_WINDOWS_NT
   VAR f_WINDOWS_10
   VAR f_WINDOWS_11
   VAR f_WINDOWS_VISTA
   VAR f_WINDOWS_XP
   VAR f_ANDROID
   VAR f_HARMONY
   VAR f_unknownSpecificOSAllowed INIT .F.
   METHOD initFields_OperatingSystems()
   METHOD jinit_OperatingSystems_0()
   METHOD isUnknownSpecificOSAllowed_0()
   METHOD setUnknownSpecificOSAllowed_1(l_aUnknownSpecificOSAllowed)
ENDCLASS

CREATE CLASS OperatingSystems_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OperatingSystems_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OperatingSystems_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OperatingSystems_jstatics
    ::f_instance := OperatingSystems():jinit_OperatingSystems_0()
   RETURN Self

METHOD initFields_OperatingSystems() CLASS OperatingSystems
   OperatingSystems_jcls()
    ::f_LINUX := e"Linux"
    ::f_WINDOWS := e"Windows"
    ::f_SOLARIS := e"Solaris"
    ::f_WINDOWS2000 := e"Windows 2000"
    ::f_WINDOWS_NT := e"Windows NT"
    ::f_WINDOWS_10 := e"Windows 10"
    ::f_WINDOWS_11 := e"Windows 11"
    ::f_WINDOWS_VISTA := e"Windows Vista"
    ::f_WINDOWS_XP := e"Windows XP"
    ::f_ANDROID := Self:f_LINUX
    ::f_HARMONY := e"HarmonyOS"
    ::f_unknownSpecificOSAllowed := .T.
   RETURN Self

    
METHOD jinit_OperatingSystems_0() CLASS OperatingSystems
   ::JObject:jinit_JObject_0()
   ::initFields_OperatingSystems()
   RETURN Self

    
METHOD isUnknownSpecificOSAllowed_0() CLASS OperatingSystems
        RETURN Self:f_unknownSpecificOSAllowed

    
METHOD setUnknownSpecificOSAllowed_1(l_aUnknownSpecificOSAllowed) CLASS OperatingSystems
        Self:f_unknownSpecificOSAllowed := l_aUnknownSpecificOSAllowed
    RETURN NIL

    
METHOD getInstance_0() CLASS OperatingSystems_jstatics
        RETURN OperatingSystems_jcls():f_instance



