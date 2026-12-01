// Generated Code Do Not Modify
// package org.allbinary.business.user.username
#include "hbclass.ch"

CREATE CLASS UserName INHERIT JObject
   VAR f_logUtil
   VAR f_userName
   METHOD initFields_UserName()
   METHOD jinit_UserName_0()
   METHOD jinit_UserName_1(l_hashMap)
   METHOD isValid_0()
   METHOD get_0()
   METHOD isValid_1(l_aUserName)
ENDCLASS

CREATE CLASS UserName_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD getValidationInfo_1(l_aUserName)
ENDCLASS

FUNCTION UserName_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserName_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserName_jstatics
    ::f_instance := UserName():jinit_UserName_0()
   RETURN Self

METHOD initFields_UserName() CLASS UserName
   UserName_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS UserName_jstatics
        RETURN UserName_jcls():f_instance

    
METHOD jinit_UserName_0() CLASS UserName
   ::JObject:jinit_JObject_0()
   ::initFields_UserName()
   RETURN Self

    
METHOD jinit_UserName_1(l_hashMap) CLASS UserName
   ::JObject:jinit_JObject_0()
   ::initFields_UserName()
        Self:f_userName := l_hashMap:get_1( UserData_jcls():f_USERNAME )
   RETURN Self

    
METHOD isValid_0() CLASS UserName
   LOCAL jvrv, jvx := "", jvcN69095, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::isValid_1( Self:f_userName )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69095
            IF ValType( jvcN69095 ) != "C"
                jvcN69095 := JR_Caught( jvcN69095 )
                IF JR_InstanceOf( jvcN69095, "Exception" )
                l_e := jvcN69095
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, e"isUserNameValid()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69095 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD get_0() CLASS UserName
        RETURN Self:f_userName

    
METHOD isValid_1(l_aUserName) CLASS UserName
   LOCAL l_commonStrings, l_booleanFactory, l_valid, jvrv, jvx := "", jvcN69424, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_booleanFactory := BooleanFactory_jcls():getInstance_0()
            l_valid := l_booleanFactory:f_TRUE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VALIDATION )
                Self:f_logUtil:putF_3( ( e"UserName: " + l_aUserName ), Self, l_commonStrings:f_IS_VALID )
            ENDIF
            IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( l_aUserName, 5, UserData_jcls():f_MAXLEN ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VALIDATION )
                    Self:f_logUtil:putF_3( e"UserName is invalid", Self, l_commonStrings:f_IS_VALID )
                ENDIF
                l_valid := l_booleanFactory:f_FALSE
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69424
            IF ValType( jvcN69424 ) != "C"
                jvcN69424 := JR_Caught( jvcN69424 )
                IF JR_InstanceOf( jvcN69424, "Exception" )
                l_e := jvcN69424
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, l_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69424 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getValidationInfo_1(l_aUserName) CLASS UserName_jstatics
        IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( l_aUserName, 5, UserData_jcls():f_MAXLEN ) )
            RETURN e"Please enter a User Name with more than 5 characters.<br/>"
        ENDIF
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING



