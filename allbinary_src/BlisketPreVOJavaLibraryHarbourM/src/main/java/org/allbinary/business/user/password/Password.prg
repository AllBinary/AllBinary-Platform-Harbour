// Generated Code Do Not Modify
// package org.allbinary.business.user.password
#include "hbclass.ch"

CREATE CLASS Password INHERIT JObject
   VAR f_logUtil
   VAR f_password
   METHOD initFields_Password()
   METHOD jinit_Password_1(l_password)
   METHOD set_1(l_value)
   METHOD get_0()
   METHOD isValid_0()
   METHOD getValidationInfo_0()
   METHOD toVector_1(l_secret)
   METHOD toHashMap_1(l_secret)
ENDCLASS

CREATE CLASS Password_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Password_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Password_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Password_jstatics
   RETURN Self

METHOD initFields_Password() CLASS Password
   Password_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_Password_1(l_password) CLASS Password
   ::JObject:jinit_JObject_0()
   ::initFields_Password()
        Self:f_password := l_password
   RETURN Self

    
METHOD set_1(l_value) CLASS Password
        Self:f_password := l_value
    RETURN NIL

    
METHOD get_0() CLASS Password
        RETURN Self:f_password

    
METHOD isValid_0() CLASS Password
   LOCAL l_commonStrings, l_valid, jvrv, jvx := "", jvcN70707, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VALIDATION )
                Self:f_logUtil:putF_3( ( e"Password: " + Self:f_password ), Self, l_commonStrings:f_IS_VALID )
            ENDIF
            IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( Self:f_password, 6, UserData_jcls():f_MAXLEN ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VALIDATION )
                    Self:f_logUtil:putF_3( e"Password is invalid", Self, l_commonStrings:f_IS_VALID )
                ENDIF
                l_valid := .F.
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70707
            IF ValType( jvcN70707 ) != "C"
                jvcN70707 := JR_Caught( jvcN70707 )
                IF JR_InstanceOf( jvcN70707, "Exception" )
                l_e := jvcN70707
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VALIDATIONERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", e"Password", l_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70707 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getValidationInfo_0() CLASS Password
   LOCAL l_stringUtil
        IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( Self:f_password, 6, UserData_jcls():f_MAXLEN ) )
            RETURN e"Please enter a Password with more than 6 characters.<br />"
        ENDIF
        l_stringUtil := StringUtil_jcls():getInstance_0()
        RETURN l_stringUtil:f_EMPTY_STRING

    
METHOD toVector_1(l_secret) CLASS Password
   LOCAL l_random, l_vector
        Self:f_password := StringUtil_jcls():getInstance_0():getNonNull_1( Self:f_password )
        l_random := JRandom():jinit_JRandom_0():nextInt_1( SuperCrypt_jcls():f_KEYMAX )
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( l_random:toString_0() )
        l_vector:add_1( l_secret )
        l_vector:add_1( SuperCrypt():jinit_SuperCrypt_1( l_random ):encrypt_1( Self:f_password ) )
        RETURN l_vector

    
METHOD toHashMap_1(l_secret) CLASS Password
   LOCAL l_values, l_random
        Self:f_password := StringUtil_jcls():getInstance_0():getNonNull_1( Self:f_password )
        l_values := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_random := JRandom():jinit_JRandom_0():nextInt_1( SuperCrypt_jcls():f_KEYMAX )
        l_values:put_2( EntryData_jcls():getInstance_0():f_ENCRYPTION, l_random:toString_0() )
        l_values:put_2( UserData_jcls():f_SECRET, l_secret )
        l_values:put_2( UserData_jcls():f_PASSWORD, SuperCrypt():jinit_SuperCrypt_1( l_random ):encrypt_1( Self:f_password ) )
        RETURN l_values



