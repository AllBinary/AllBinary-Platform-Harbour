// Generated Code Do Not Modify
// package org.allbinary.business.context.configuration
#include "hbclass.ch"

CREATE CLASS ContextConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_emailServerConfigurationInterface
   METHOD initFields_ContextConfiguration()
   METHOD jifaces()
   METHOD jinit_ContextConfiguration_0()
   METHOD jinit_ContextConfiguration_1(l_hashMap)
   METHOD getEmailServerConfigurationInterface_0()
   METHOD setEmailServerConfigurationInterface_1(l_emailServerConfigurationInterface)
ENDCLASS

CREATE CLASS ContextConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ContextConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ContextConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ContextConfiguration_jstatics
   RETURN Self

METHOD initFields_ContextConfiguration() CLASS ContextConfiguration
   ContextConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ContextConfiguration
   RETURN " ContextConfigurationInterface " + ::JObject:jifaces()

    
METHOD jinit_ContextConfiguration_0() CLASS ContextConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_ContextConfiguration()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"ContextConfiguration" )
        ::setEmailServerConfigurationInterface_1( EmailServerConfiguration():jinit_EmailServerConfiguration_0() )
   RETURN Self

    
METHOD jinit_ContextConfiguration_1(l_hashMap) CLASS ContextConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_ContextConfiguration()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"ContextConfiguration(HashMap)" )
        ::setEmailServerConfigurationInterface_1( EmailServerConfiguration():jinit_EmailServerConfiguration_1( l_hashMap ) )
   RETURN Self

    
METHOD getEmailServerConfigurationInterface_0() CLASS ContextConfiguration
        RETURN Self:f_emailServerConfigurationInterface

    
METHOD setEmailServerConfigurationInterface_1(l_emailServerConfigurationInterface) CLASS ContextConfiguration
        Self:f_emailServerConfigurationInterface := l_emailServerConfigurationInterface
    RETURN NIL



