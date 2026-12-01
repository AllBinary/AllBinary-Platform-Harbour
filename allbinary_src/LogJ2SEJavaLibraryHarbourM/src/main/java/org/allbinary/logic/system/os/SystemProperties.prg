// Generated Code Do Not Modify
// package org.allbinary.logic.system.os
#include "hbclass.ch"

CREATE CLASS SystemProperties INHERIT JObject
   VAR f_OS_NAME
   VAR f_OS_ARCH
   VAR f_OS_VERSION
   VAR f_USER_HOME
   METHOD initFields_SystemProperties()
   METHOD jinit_SystemProperties_0()
   METHOD getName_0()
   METHOD getArch_0()
   METHOD getVersion_0()
   METHOD getUserHomePath_0()
ENDCLASS

CREATE CLASS SystemProperties_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SystemProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SystemProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SystemProperties_jstatics
    ::f_instance := SystemProperties():jinit_SystemProperties_0()
   RETURN Self

METHOD initFields_SystemProperties() CLASS SystemProperties
   SystemProperties_jcls()
    ::f_OS_NAME := e"os.name"
    ::f_OS_ARCH := e"os.arch"
    ::f_OS_VERSION := e"os.version"
    ::f_USER_HOME := e"user.home"
   RETURN Self

    
METHOD getInstance_0() CLASS SystemProperties_jstatics
        RETURN SystemProperties_jcls():f_instance

    
METHOD jinit_SystemProperties_0() CLASS SystemProperties
   ::JObject:jinit_JObject_0()
   ::initFields_SystemProperties()
   RETURN Self

    
METHOD getName_0() CLASS SystemProperties
        RETURN System_jcls():getProperty_1( Self:f_OS_NAME )

    
METHOD getArch_0() CLASS SystemProperties
        RETURN System_jcls():getProperty_1( Self:f_OS_ARCH )

    
METHOD getVersion_0() CLASS SystemProperties
        RETURN System_jcls():getProperty_1( Self:f_OS_VERSION )

    
METHOD getUserHomePath_0() CLASS SystemProperties
        RETURN System_jcls():getProperty_1( Self:f_USER_HOME )



