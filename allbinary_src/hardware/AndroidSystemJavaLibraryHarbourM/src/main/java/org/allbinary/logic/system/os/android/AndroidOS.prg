// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.android
#include "hbclass.ch"

CREATE CLASS AndroidOS INHERIT GenericOperatingSystem
   VAR f_stringBuffer
   VAR f_DEVICE_ID
   VAR f_DEVICE_SOFTWARE_VERSION
   VAR f_LINE_1_NUMBER
   VAR f_OUYA
   METHOD initFields_AndroidOS()
   METHOD jinit_AndroidOS_0()
   METHOD isOverScan_0()
   METHOD getOverScanXPercent_0()
   METHOD getOverScanYPercent_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS AndroidOS_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidOS_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidOS_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidOS_jstatics
   RETURN Self

METHOD initFields_AndroidOS() CLASS AndroidOS
   AndroidOS_jcls()
    ::f_stringBuffer := StringMaker():jinit_StringMaker_0()
    ::f_DEVICE_ID := e"DeviceId"
    ::f_DEVICE_SOFTWARE_VERSION := e"DeviceSoftwareVersion"
    ::f_LINE_1_NUMBER := e"Line1Number"
    ::f_OUYA := e"ouya"
   RETURN Self

    
METHOD jinit_AndroidOS_0() CLASS AndroidOS
   LOCAL l_SDK_VERSION, l_properties, l_commonStrings
   ::GenericOperatingSystem:jinit_GenericOperatingSystem_0()
   ::initFields_AndroidOS()
        l_SDK_VERSION := AndroidInfoFactory_jcls():getInstance_0():getVersion_0()
        IF ( l_SDK_VERSION > 10 )
            Self:f_scalable := .T.
        ENDIF
        l_properties := AndroidSystemProperties_jcls():getInstance_0()
        l_commonStrings := CommonSeps_jcls():getInstance_0()
        Self:f_stringBuffer:append_1( Self:f_DEVICE_ID )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getDeviceId_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( Self:f_DEVICE_SOFTWARE_VERSION )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getDeviceSoftwareVersion_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( Self:f_LINE_1_NUMBER )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getLine1Number_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"NetworkCountryIso" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getNetworkCountryIso_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"NetworkOperator" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getNetworkOperator_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"NetworkOperatorName" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getNetworkOperatorName_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"NetworkType" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:appendint_1( l_properties:getNetworkType_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"PhoneType" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:appendint_1( l_properties:getPhoneType_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"SimCountryIso" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getSimCountryIso_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"SimOperator" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getSimOperator_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"SimOperatorName" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getSimOperatorName_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"SimSerialNumber" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getSimSerialNumber_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"SubscriberId" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getSubscriberId_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"VoiceMailAlphaTag" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getVoiceMailAlphaTag_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
        Self:f_stringBuffer:append_1( e"VoiceMailNumber" )
        Self:f_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        Self:f_stringBuffer:append_1( l_properties:getVoiceMailNumber_0() )
        Self:f_stringBuffer:append_1( l_commonStrings:f_SPACE )
   RETURN Self

    
METHOD isOverScan_0() CLASS AndroidOS
   LOCAL l_properties
        l_properties := AndroidSystemProperties_jcls():getInstance_0()
        IF ( l_properties:getDevice_0():toLowerCase_0():indexOf_1( Self:f_OUYA ) >= 0 )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD getOverScanXPercent_0() CLASS AndroidOS
        RETURN 90

    
METHOD getOverScanYPercent_0() CLASS AndroidOS
        RETURN 90

    
METHOD toString_0() CLASS AndroidOS
   LOCAL l_osBuffer
        l_osBuffer := StringMaker():jinit_StringMaker_0()
        l_osBuffer:append_1( ::GenericOperatingSystem:toString_0() )
        l_osBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_osBuffer:append_1( e"Other System Info: \n" )
        l_osBuffer:append_1( Self:f_stringBuffer:toString_0() )
        RETURN l_osBuffer:toString_0()



