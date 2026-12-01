// Generated Code Do Not Modify
// package org.allbinary.business.installer
#include "hbclass.ch"

CREATE CLASS InitDb INHERIT JObject
   VAR f_anyType
   VAR f_METHOD_CALL_GET_HOST_NAME
   VAR f_METHOD_CALL_ADD_USERS
   VAR f_METHOD_CALL_ADD_DATABASES
   VAR f_METHOD_CALL_ADD_TABLES
   VAR f_METHOD_CALL_TEMP_MAIN_PATH
   VAR f_METHOD_CALL_MAIN_PATH
   METHOD initFields_InitDb()
   METHOD jinit_InitDb_0()
   METHOD jinit_InitDb_1(l_dbConnectionInfo)
   METHOD setHelper_1(l_anyType)
   METHOD getHelper_0()
   METHOD getHostName_0()
   METHOD addUsers_0()
   METHOD addDatabases_0()
   METHOD addTables_0()
   METHOD useTemporaryMainPath_0()
   METHOD useNormalMainPath_0()
ENDCLASS

CREATE CLASS InitDb_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitDb_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitDb_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitDb_jstatics
   RETURN Self

METHOD initFields_InitDb() CLASS InitDb
   InitDb_jcls()
    ::f_METHOD_CALL_GET_HOST_NAME := e"getHostName"
    ::f_METHOD_CALL_ADD_USERS := e"addUsers"
    ::f_METHOD_CALL_ADD_DATABASES := e"addDatabases"
    ::f_METHOD_CALL_ADD_TABLES := e"addTables"
    ::f_METHOD_CALL_TEMP_MAIN_PATH := e"useTemporaryMainPath"
    ::f_METHOD_CALL_MAIN_PATH := e"useNormalMainPath"
   RETURN Self

    
METHOD jinit_InitDb_0() CLASS InitDb
   ::JObject:jinit_JObject_0()
   ::initFields_InitDb()
   RETURN Self

    
METHOD jinit_InitDb_1(l_dbConnectionInfo) CLASS InitDb
   ::JObject:jinit_JObject_0()
   ::initFields_InitDb()
   RETURN Self

    
METHOD setHelper_1(l_anyType) CLASS InitDb
        Self:f_anyType := l_anyType
    RETURN NIL

    
METHOD getHelper_0() CLASS InitDb
        RETURN Self:f_anyType

    
METHOD getHostName_0() CLASS InitDb
   LOCAL l_dynamicClass, l_method, l_result, jvrv, jvx := "", jvcN67858, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dynamicClass := JR_GetClass( Self:f_anyType )
            l_method := l_dynamicClass:getMethod_2( Self:f_METHOD_CALL_GET_HOST_NAME, NIL )
            l_result := l_method:invoke_2( Self:f_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67858
            IF ValType( jvcN67858 ) != "C"
                jvcN67858 := JR_Caught( jvcN67858 )
                IF JR_InstanceOf( jvcN67858, "Exception" )
                l_e := jvcN67858
            RETURN NIL
                ELSE
                    Break( jvcN67858 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addUsers_0() CLASS InitDb
   LOCAL l_dynamicClass, l_method, l_result, jvrv, jvx := "", jvcN68128, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dynamicClass := JR_GetClass( Self:f_anyType )
            l_method := l_dynamicClass:getMethod_2( Self:f_METHOD_CALL_ADD_USERS, NIL )
            l_result := l_method:invoke_2( Self:f_anyType, NIL )
            jvrv := l_result:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68128
            IF ValType( jvcN68128 ) != "C"
                jvcN68128 := JR_Caught( jvcN68128 )
                IF JR_InstanceOf( jvcN68128, "Exception" )
                l_e := jvcN68128
            RETURN .F.
                ELSE
                    Break( jvcN68128 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDatabases_0() CLASS InitDb
   LOCAL l_dynamicClass, l_method, l_result, jvrv, jvx := "", jvcN68403, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dynamicClass := JR_GetClass( Self:f_anyType )
            l_method := l_dynamicClass:getMethod_2( Self:f_METHOD_CALL_ADD_DATABASES, NIL )
            l_result := l_method:invoke_2( Self:f_anyType, NIL )
            jvrv := l_result:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68403
            IF ValType( jvcN68403 ) != "C"
                jvcN68403 := JR_Caught( jvcN68403 )
                IF JR_InstanceOf( jvcN68403, "Exception" )
                l_e := jvcN68403
            RETURN .F.
                ELSE
                    Break( jvcN68403 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addTables_0() CLASS InitDb
   LOCAL l_dynamicClass, l_method, l_result, jvrv, jvx := "", jvcN68678, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dynamicClass := JR_GetClass( Self:f_anyType )
            l_method := l_dynamicClass:getMethod_2( Self:f_METHOD_CALL_ADD_TABLES, NIL )
            l_result := l_method:invoke_2( Self:f_anyType, NIL )
            jvrv := l_result:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68678
            IF ValType( jvcN68678 ) != "C"
                jvcN68678 := JR_Caught( jvcN68678 )
                IF JR_InstanceOf( jvcN68678, "Exception" )
                l_e := jvcN68678
            RETURN .F.
                ELSE
                    Break( jvcN68678 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD useTemporaryMainPath_0() CLASS InitDb
   LOCAL l_dynamicClass, l_method, l_result, jvrv, jvx := "", jvcN68953, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dynamicClass := JR_GetClass( Self:f_anyType )
            l_method := l_dynamicClass:getMethod_2( Self:f_METHOD_CALL_TEMP_MAIN_PATH, NIL )
            l_result := l_method:invoke_2( Self:f_anyType, NIL )
            jvrv := l_result:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68953
            IF ValType( jvcN68953 ) != "C"
                jvcN68953 := JR_Caught( jvcN68953 )
                IF JR_InstanceOf( jvcN68953, "Exception" )
                l_e := jvcN68953
            RETURN .F.
                ELSE
                    Break( jvcN68953 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD useNormalMainPath_0() CLASS InitDb
   LOCAL l_dynamicClass, l_method, l_result, jvrv, jvx := "", jvcN69228, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dynamicClass := JR_GetClass( Self:f_anyType )
            l_method := l_dynamicClass:getMethod_2( Self:f_METHOD_CALL_MAIN_PATH, NIL )
            l_result := l_method:invoke_2( Self:f_anyType, NIL )
            jvrv := l_result:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69228
            IF ValType( jvcN69228 ) != "C"
                jvcN69228 := JR_Caught( jvcN69228 )
                IF JR_InstanceOf( jvcN69228, "Exception" )
                l_e := jvcN69228
            RETURN .F.
                ELSE
                    Break( jvcN69228 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



