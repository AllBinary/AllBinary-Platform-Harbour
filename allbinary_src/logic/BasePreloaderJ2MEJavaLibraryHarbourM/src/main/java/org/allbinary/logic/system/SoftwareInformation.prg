// Generated Code Do Not Modify
// package org.allbinary.logic.system
#include "hbclass.ch"

CREATE CLASS SoftwareInformation INHERIT JObject
   VAR f_name
   VAR f_shortName
   VAR f_version
   METHOD initFields_SoftwareInformation()
   METHOD jinit_SoftwareInformation_3(l_name, l_version, l_shortName)
   METHOD getName_0()
   METHOD getVersion_0()
   METHOD toShortString_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS SoftwareInformation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SoftwareInformation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SoftwareInformation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SoftwareInformation_jstatics
   RETURN Self

METHOD initFields_SoftwareInformation() CLASS SoftwareInformation
   SoftwareInformation_jcls()
   RETURN Self

    
METHOD jinit_SoftwareInformation_3(l_name, l_version, l_shortName) CLASS SoftwareInformation
   ::JObject:jinit_JObject_0()
   ::initFields_SoftwareInformation()
        Self:f_name := l_name
        Self:f_version := l_version
        Self:f_shortName := StringMaker():jinit_StringMaker_0():append_1( l_shortName ):append_1( KotlinUtil_jcls():getShortName_0() ):toString_0()
   RETURN Self

    
METHOD getName_0() CLASS SoftwareInformation
        RETURN Self:f_name

    
METHOD getVersion_0() CLASS SoftwareInformation
        RETURN Self:f_version

    
METHOD toShortString_0() CLASS SoftwareInformation
        RETURN Self:f_shortName

    
METHOD toString_0() CLASS SoftwareInformation
   LOCAL l_NAME, l_VERSION, l_stringBuffer
        l_NAME := e"Name: "
        l_VERSION := e"Version: "
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_NAME )
        l_stringBuffer:append_1( ::getName_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( l_VERSION )
        l_stringBuffer:append_1( ::getVersion_0() )
        RETURN l_stringBuffer:toString_0()



