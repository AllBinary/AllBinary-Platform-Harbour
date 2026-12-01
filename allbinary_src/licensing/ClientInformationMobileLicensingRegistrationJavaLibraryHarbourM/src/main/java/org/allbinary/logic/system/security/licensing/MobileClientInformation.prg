// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS MobileClientInformation INHERIT AbeClientInformation
   METHOD initFields_MobileClientInformation()
   METHOD jinit_MobileClientInformation_4(l_name, l_version, l_specialName, l_shortName)
   METHOD toHashtable_0()
ENDCLASS

CREATE CLASS MobileClientInformation_jstatics
   VAR f_DESC INIT e"Mobile"
   VAR f_ANDROID_DESC
   METHOD jclinit()
ENDCLASS

FUNCTION MobileClientInformation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MobileClientInformation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MobileClientInformation_jstatics
    ::f_ANDROID_DESC := ( e"Android" + MobileClientInformation_jcls():f_DESC )
   RETURN Self

METHOD initFields_MobileClientInformation() CLASS MobileClientInformation
   MobileClientInformation_jcls()
   RETURN Self

    
METHOD jinit_MobileClientInformation_4(l_name, l_version, l_specialName, l_shortName) CLASS MobileClientInformation
   LOCAL l_string, l_number, l_commonStrings
        ::AbeClientInformation:jinit_AbeClientInformation_4( l_name, l_version, StringMaker():jinit_StringMaker_0():append_1( l_specialName ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( PartnerIdentifierFileUtil_jcls():getInstance_0():get_0() ):toString_0(), l_shortName )
        ::initFields_MobileClientInformation()
        l_string := ::getSpecialName_0()
        l_number := l_string:substring_1( JR_I32( l_string:length_0() - 1 ) )
        IF ( Integer_jcls():getInteger_1( l_number ) == NIL )
            ::setHardSale_1( .F. )
        ENDIF
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        IF ::isHardSale_0()
            Self:f_logUtil:putF_3( e"Use Hard Coded Selling", Self, l_commonStrings:f_CONSTRUCTOR )
        ELSE
            Self:f_logUtil:putF_3( e"Don't Use Hard Coded Selling", Self, l_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD toHashtable_0() CLASS MobileClientInformation
   LOCAL l_hashtable, l_registrationConfiguration
        l_hashtable := ::AbeClientInformation:toHashtable_0()
        l_registrationConfiguration := RegistrationConfiguration_jcls():getInstance_0()
        l_hashtable:put_2( l_registrationConfiguration:f_NAME, l_registrationConfiguration:getRegistrationCode_0() )
        RETURN l_hashtable



