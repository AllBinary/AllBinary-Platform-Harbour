// Generated Code Do Not Modify
// package org.allbinary.logic.system.os
#include "hbclass.ch"

CREATE CLASS GenericOperatingSystem INHERIT JObject
   VAR f_osName
   VAR f_osArch
   VAR f_osVersion
   VAR f_characterSet
   VAR f_scalable INIT .F.
   METHOD initFields_GenericOperatingSystem()
   METHOD jifaces()
   METHOD jinit_GenericOperatingSystem_0()
   METHOD getName_0()
   METHOD getVersion_0()
   METHOD getArch_0()
   METHOD getCharacterSet_0()
   METHOD isOverScan_0()
   METHOD getOverScanXPercent_0()
   METHOD getOverScanYPercent_0()
   METHOD isScalable_0()
   METHOD isAutoHide_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS GenericOperatingSystem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericOperatingSystem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericOperatingSystem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericOperatingSystem_jstatics
   RETURN Self

METHOD initFields_GenericOperatingSystem() CLASS GenericOperatingSystem
   GenericOperatingSystem_jcls()
    ::f_characterSet := CharacterSet():jinit_CharacterSet_0()
    ::f_scalable := .F.
   RETURN Self

METHOD jifaces() CLASS GenericOperatingSystem
   RETURN " OperatingSystemInterface " + ::JObject:jifaces()

    
METHOD jinit_GenericOperatingSystem_0() CLASS GenericOperatingSystem
   LOCAL l_systemProperties, l_stringValidationUtil, l_EMPTY_STRING
   ::JObject:jinit_JObject_0()
   ::initFields_GenericOperatingSystem()
        l_systemProperties := SystemProperties_jcls():getInstance_0()
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        l_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        IF l_stringValidationUtil:isEmpty_1( l_systemProperties:getName_0() )
            Self:f_osName := l_EMPTY_STRING
        ELSE
            Self:f_osName := l_systemProperties:getName_0()
        ENDIF
        IF l_stringValidationUtil:isEmpty_1( l_systemProperties:getArch_0() )
            Self:f_osArch := l_EMPTY_STRING
        ELSE
            Self:f_osArch := l_systemProperties:getArch_0()
        ENDIF
        IF l_stringValidationUtil:isEmpty_1( l_systemProperties:getVersion_0() )
            Self:f_osVersion := l_EMPTY_STRING
        ELSE
            Self:f_osVersion := l_systemProperties:getVersion_0()
        ENDIF
   RETURN Self

    
METHOD getName_0() CLASS GenericOperatingSystem
        RETURN Self:f_osName

    
METHOD getVersion_0() CLASS GenericOperatingSystem
        RETURN Self:f_osVersion

    
METHOD getArch_0() CLASS GenericOperatingSystem
        RETURN Self:f_osArch

    
METHOD getCharacterSet_0() CLASS GenericOperatingSystem
        RETURN Self:f_characterSet

    
METHOD isOverScan_0() CLASS GenericOperatingSystem
        RETURN .F.

    
METHOD getOverScanXPercent_0() CLASS GenericOperatingSystem
        RETURN 100

    
METHOD getOverScanYPercent_0() CLASS GenericOperatingSystem
        RETURN 100

    
METHOD isScalable_0() CLASS GenericOperatingSystem
        RETURN Self:f_scalable

    
METHOD isAutoHide_0() CLASS GenericOperatingSystem
        RETURN .F.

    
METHOD toString_0() CLASS GenericOperatingSystem
   LOCAL l_NEW_LINE, l_osBuffer
        l_NEW_LINE := CommonSeps_jcls():getInstance_0():f_NEW_LINE
        l_osBuffer := StringMaker():jinit_StringMaker_0()
        l_osBuffer:append_1( e"Operating System Info: \n" )
        l_osBuffer:append_1( ::getName_0() )
        l_osBuffer:append_1( l_NEW_LINE )
        l_osBuffer:append_1( ::getArch_0() )
        l_osBuffer:append_1( l_NEW_LINE )
        l_osBuffer:append_1( ::getVersion_0() )
        l_osBuffer:append_1( l_NEW_LINE )
        l_osBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( ::getCharacterSet_0() ) )
        l_osBuffer:append_1( l_NEW_LINE )
        RETURN l_osBuffer:toString_0()



