// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing.registration
#include "hbclass.ch"

CREATE CLASS LicenseRegistrationUtil INHERIT JObject
   METHOD initFields_LicenseRegistrationUtil()
   METHOD jinit_LicenseRegistrationUtil_0()
ENDCLASS

CREATE CLASS LicenseRegistrationUtil_jstatics
   METHOD jclinit()
   METHOD process_2(l_abeClientInformation, l_registrationId)
ENDCLASS

FUNCTION LicenseRegistrationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseRegistrationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseRegistrationUtil_jstatics
   RETURN Self

METHOD initFields_LicenseRegistrationUtil() CLASS LicenseRegistrationUtil
   LicenseRegistrationUtil_jcls()
   RETURN Self

    
METHOD jinit_LicenseRegistrationUtil_0() CLASS LicenseRegistrationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseRegistrationUtil()
   RETURN Self

    
METHOD process_2(l_abeClientInformation, l_registrationId) CLASS LicenseRegistrationUtil_jstatics
   LOCAL l_commonStrings, l_registrationConfiguration, l_hashtable, jvcN68335, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():put_3( ( CommonLabels_jcls():getInstance_0():f_START_LABEL + e"License Registration" ), e"LicenseRegistrationUtil", l_commonStrings:f_PROCESS )
            l_registrationConfiguration := RegistrationConfiguration_jcls():getInstance_0()
            l_registrationConfiguration:setRegistrationCode_1( l_registrationId )
            l_registrationConfiguration:write_0()
            l_hashtable := l_abeClientInformation:toHashtable_0()
            l_hashtable:put_2( RegistrationConfiguration_jcls():getInstance_0():f_NAME, l_registrationId )
            l_hashtable:put_2( e"message", SpecialMessageUtil_jcls():getInstance_0():get_0() )
            XmlRpcRemoteLicenseRegistrationClient():jinit_XmlRpcRemoteLicenseRegistr_e42f4202f9( l_abeClientInformation ):get_1( l_hashtable )
        RECOVER USING jvcN68335
            IF ValType( jvcN68335 ) != "C"
                jvcN68335 := JR_Caught( jvcN68335 )
                IF JR_InstanceOf( jvcN68335, "Exception" )
                l_e := jvcN68335
            PreLogUtil_jcls():putOE_4( e"License Registration Exception", e"LicenseRegistrationUtil", e"License Registration", l_e )
                ELSE
                    Break( jvcN68335 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



