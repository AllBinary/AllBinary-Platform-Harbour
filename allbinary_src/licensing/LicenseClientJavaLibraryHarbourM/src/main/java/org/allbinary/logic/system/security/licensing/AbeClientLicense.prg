// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS AbeClientLicense INHERIT JObject
   VAR f_hashtable
   VAR f_id
   VAR f_servers
   VAR f_special
   VAR f_licenseType
   METHOD initFields_AbeClientLicense()
   METHOD jifaces()
   METHOD jinit_AbeClientLicense_1(l_hashtable)
   METHOD hasKey_0()
   METHOD getKey_1(l_keyName)
   METHOD getLicenseId_0()
   METHOD getServers_0()
   METHOD isValid_0()
   METHOD toString_0()
   METHOD setSpecial_1(l_special)
   METHOD getSpecial_0()
   METHOD getLicenseType_0()
ENDCLASS

CREATE CLASS AbeClientLicense_jstatics
   METHOD jclinit()
   METHOD hasRequiredKeys_1(l_resultHashtable)
ENDCLASS

FUNCTION AbeClientLicense_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeClientLicense_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeClientLicense_jstatics
   RETURN Self

METHOD initFields_AbeClientLicense() CLASS AbeClientLicense
   AbeClientLicense_jcls()
   RETURN Self

METHOD jifaces() CLASS AbeClientLicense
   RETURN " AbeLicenseInterface " + ::JObject:jifaces()

    
METHOD jinit_AbeClientLicense_1(l_hashtable) CLASS AbeClientLicense
   LOCAL l_abeClientInformationData, l_keyValue, l_vector, l_size, l_index, jvforN69130, l_stringUtil, l_licenseTypeString
   ::JObject:jinit_JObject_0()
   ::initFields_AbeClientLicense()
        Self:f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
        l_abeClientInformationData := AbeClientInformationData_jcls():getInstance_0()
        l_keyValue := l_hashtable:get_1( l_abeClientInformationData:f_KEY )
        IF ( l_keyValue != NIL )
            IF JR_InstanceOf( l_keyValue, "String" )
                Self:f_hashtable:put_2( l_abeClientInformationData:f_KEY, l_keyValue )
            ENDIF
        ENDIF
        Self:f_id := l_hashtable:get_1( l_abeClientInformationData:f_LICENSEID )
        l_vector := l_hashtable:get_1( l_abeClientInformationData:f_LICENSESERVERS )
        Self:f_servers := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN69130 := .T.
        DO WHILE IIF( jvforN69130, ( jvforN69130 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_servers:add_1( l_vector:get_1( l_index ) )
        ENDDO
        l_stringUtil := StringUtil_jcls():getInstance_0()
        ::setSpecial_1( l_stringUtil:getNonNull_1( l_hashtable:get_1( l_abeClientInformationData:f_SPECIAL ) ) )
        l_licenseTypeString := l_stringUtil:getNonNull_1( l_hashtable:get_1( l_abeClientInformationData:f_LICENSE_TYPE ) )
        Self:f_licenseType := LicenseTypeFactory_jcls():getInstance_0():getInstance_1( l_licenseTypeString )
   RETURN Self

    
METHOD hasRequiredKeys_1(l_resultHashtable) CLASS AbeClientLicense_jstatics
   LOCAL l_abeClientInformationData
        l_abeClientInformationData := AbeClientInformationData_jcls():getInstance_0()
        IF ( ( ( l_resultHashtable:containsKey_1( l_abeClientInformationData:f_LICENSEID ) .AND. l_resultHashtable:containsKey_1( l_abeClientInformationData:f_LICENSESERVERS ) ) .AND. l_resultHashtable:containsKey_1( l_abeClientInformationData:f_KEY ) ) .AND. l_resultHashtable:containsKey_1( l_abeClientInformationData:f_LICENSE_TYPE ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD hasKey_0() CLASS AbeClientLicense
        RETURN ::isValid_0()

    
METHOD getKey_1(l_keyName) CLASS AbeClientLicense
        RETURN Self:f_hashtable:get_1( l_keyName )

    
METHOD getLicenseId_0() CLASS AbeClientLicense
        RETURN Self:f_id

    
METHOD getServers_0() CLASS AbeClientLicense
        RETURN Self:f_servers

    
METHOD isValid_0() CLASS AbeClientLicense
   LOCAL l_stringValidationUtil
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF ( ! l_stringValidationUtil:isEmpty_1( ::getKey_1( AbeClientInformationData_jcls():getInstance_0():f_KEY ) ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD toString_0() CLASS AbeClientLicense
   LOCAL l_stringBuffer, l_BREAK, l_serverVector, l_size, l_index, jvforN70753, l_nextServerString
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_BREAK := e"<br/>"
        l_stringBuffer:append_1( e"License Id: " )
        l_stringBuffer:append_1( ::getLicenseId_0() )
        l_stringBuffer:append_1( l_BREAK )
        l_stringBuffer:append_1( e"Is Valid: " )
        l_stringBuffer:appendboolean_1( ::isValid_0() )
        l_stringBuffer:append_1( l_BREAK )
        l_stringBuffer:append_1( e"Keys: " )
        l_stringBuffer:append_1( Self:f_hashtable:toString_0() )
        l_stringBuffer:append_1( l_BREAK )
        l_serverVector := ::getServers_0()
        l_size := l_serverVector:size_0()
        l_index := 0
        jvforN70753 := .T.
        DO WHILE IIF( jvforN70753, ( jvforN70753 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextServerString := l_serverVector:get_1( l_index )
            l_stringBuffer:append_1( e"Server: " )
            l_stringBuffer:append_1( l_nextServerString )
            l_stringBuffer:append_1( l_BREAK )
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD setSpecial_1(l_special) CLASS AbeClientLicense
        Self:f_special := l_special
    RETURN NIL

    
METHOD getSpecial_0() CLASS AbeClientLicense
        RETURN Self:f_special

    
METHOD getLicenseType_0() CLASS AbeClientLicense
        RETURN Self:f_licenseType



