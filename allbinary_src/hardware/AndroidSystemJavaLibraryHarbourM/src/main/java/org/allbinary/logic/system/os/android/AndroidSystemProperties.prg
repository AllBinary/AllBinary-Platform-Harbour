// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.android
#include "hbclass.ch"

CREATE CLASS AndroidSystemProperties INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_AndroidSystemProperties()
   METHOD jinit_AndroidSystemProperties_1(l_context)
   METHOD getDeviceId_0()
   METHOD getDeviceSoftwareVersion_0()
   METHOD getLine1Number_0()
   METHOD getNetworkCountryIso_0()
   METHOD getNetworkOperator_0()
   METHOD getNetworkOperatorName_0()
   METHOD getSimCountryIso_0()
   METHOD getSimOperator_0()
   METHOD getSimOperatorName_0()
   METHOD getSimSerialNumber_0()
   METHOD getSubscriberId_0()
   METHOD getVoiceMailAlphaTag_0()
   METHOD getVoiceMailNumber_0()
   METHOD getNetworkType_0()
   METHOD getPhoneType_0()
   METHOD getBoard_0()
   METHOD getBrand_0()
   METHOD getDevice_0()
   METHOD getFingerprint_0()
   METHOD getHost_0()
   METHOD getId_0()
   METHOD getModel_0()
   METHOD getProduct_0()
   METHOD getTags_0()
   METHOD getTime_0()
   METHOD getType_0()
   METHOD getUser_0()
ENDCLASS

CREATE CLASS AndroidSystemProperties_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AndroidSystemProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidSystemProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidSystemProperties_jstatics
    ::f_SINGLETON := AndroidSystemProperties():jinit_AndroidSystemProperties_1( ResourceUtil_jcls():getInstance_0():getContext_0() )
   RETURN Self

METHOD initFields_AndroidSystemProperties() CLASS AndroidSystemProperties
   AndroidSystemProperties_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AndroidSystemProperties_jstatics
        RETURN AndroidSystemProperties_jcls():f_SINGLETON

    
METHOD jinit_AndroidSystemProperties_1(l_context) CLASS AndroidSystemProperties
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidSystemProperties()
   RETURN Self

    
METHOD getDeviceId_0() CLASS AndroidSystemProperties
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD getDeviceSoftwareVersion_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getLine1Number_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getNetworkCountryIso_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getNetworkOperator_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getNetworkOperatorName_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getSimCountryIso_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getSimOperator_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getSimOperatorName_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getSimSerialNumber_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getSubscriberId_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getVoiceMailAlphaTag_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getVoiceMailNumber_0() CLASS AndroidSystemProperties
        RETURN Self:f_commonStrings:f_DISABLE

    
METHOD getNetworkType_0() CLASS AndroidSystemProperties
        RETURN JR_I32( - ( 1 ) )

    
METHOD getPhoneType_0() CLASS AndroidSystemProperties
        RETURN JR_I32( - ( 1 ) )

    
METHOD getBoard_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_BOARD

    
METHOD getBrand_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_BRAND

    
METHOD getDevice_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_DEVICE

    
METHOD getFingerprint_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_FINGERPRINT

    
METHOD getHost_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_HOST

    
METHOD getId_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_ID

    
METHOD getModel_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_MODEL

    
METHOD getProduct_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_PRODUCT

    
METHOD getTags_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_TAGS

    
METHOD getTime_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_TIME

    
METHOD getType_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_TYPE

    
METHOD getUser_0() CLASS AndroidSystemProperties
        RETURN Build_jcls():f_USER



