// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS InitInfo INHERIT JObject
   VAR f_TESTING_7
   VAR f_MAINPATH_8
   VAR f_TESTHTMLPATH_12
   VAR f_testing_0
   VAR f_mainPath_1
   VAR f_testHtmlPath_2
   VAR f_hasRead INIT .F.
   METHOD initFields_InitInfo()
   METHOD jinit_InitInfo_0()
   METHOD set_0()
   METHOD set_1(l_hashMap)
   METHOD get_0()
   METHOD setHasRead_1(l_value)
   METHOD updateIfNeeded_0()
   METHOD isTesting_0()
   METHOD getTesting_0()
   METHOD getTestHtmlPath_0()
   METHOD getMainPath_0()
   METHOD setTesting_1(l_value)
   METHOD setTestHtmlPath_1(l_value)
   METHOD setMainPath_1(l_value)
   METHOD isMainPathValid_1(l_abPath)
   METHOD isTestHtmlPathValid_1(l_abPath)
   METHOD isTestingValid_1(l_testing)
   METHOD toHashMap_0()
ENDCLASS

CREATE CLASS InitInfo_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitInfo_jstatics
    ::f_instance := InitInfo():jinit_InitInfo_0()
   RETURN Self

METHOD initFields_InitInfo() CLASS InitInfo
   InitInfo_jcls()
    ::f_TESTING_7 := e"TESTING"
    ::f_MAINPATH_8 := e"MAINPATH"
    ::f_TESTHTMLPATH_12 := e"TESTHTMLPATH"
    ::f_testing_0 := NIL
    ::f_mainPath_1 := NIL
    ::f_testHtmlPath_2 := NIL
    ::f_hasRead := .F.
   RETURN Self

    
METHOD getInstance_0() CLASS InitInfo_jstatics
        RETURN InitInfo_jcls():f_instance

    
METHOD jinit_InitInfo_0() CLASS InitInfo
   ::JObject:jinit_JObject_0()
   ::initFields_InitInfo()
   RETURN Self

    
METHOD set_0() CLASS InitInfo
   LOCAL l_initInfoEntity, jvcN71846, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_initInfoEntity := InitInfoEntity():jinit_InitInfoEntity_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
                PreLogUtil_jcls():put_3( e"created entity", e"InitInfo", e"set()" )
            ENDIF
            IF ( ! l_initInfoEntity:is_0() )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
                    PreLogUtil_jcls():put_3( e"adding", e"InitInfo", e"set()" )
                ENDIF
                l_initInfoEntity:add_0()
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
                    PreLogUtil_jcls():put_3( e"update", e"InitInfo", e"set()" )
                ENDIF
                l_initInfoEntity:update_0()
            ENDIF
            Self:f_hasRead := .F.
        RECOVER USING jvcN71846
            IF ValType( jvcN71846 ) != "C"
                jvcN71846 := JR_Caught( jvcN71846 )
                IF JR_InstanceOf( jvcN71846, "Exception" )
                l_e := jvcN71846
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( e"error", e"InitInfo", e"set()", l_e )
            ENDIF
                ELSE
                    Break( jvcN71846 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD set_1(l_hashMap) CLASS InitInfo
   LOCAL jvcN72471, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_testing_0 := l_hashMap:get_1( Self:f_TESTING_7 )
            Self:f_mainPath_1 := AbPath():jinit_AbPath_2( l_hashMap:get_1( Self:f_MAINPATH_8 ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            Self:f_testHtmlPath_2 := AbPath():jinit_AbPath_2( l_hashMap:get_1( Self:f_TESTHTMLPATH_12 ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        RECOVER USING jvcN72471
            IF ValType( jvcN72471 ) != "C"
                jvcN72471 := JR_Caught( jvcN72471 )
                IF JR_InstanceOf( jvcN72471, "Exception" )
                l_e := jvcN72471
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( e"error", e"InitInfo", e"set()", l_e )
            ENDIF
                ELSE
                    Break( jvcN72471 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD get_0() CLASS InitInfo
   LOCAL l_initInfoEntity, jvcN72932, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_testing_0 := NIL
            Self:f_mainPath_1 := NIL
            Self:f_testHtmlPath_2 := NIL
            l_initInfoEntity := InitInfoEntity():jinit_InitInfoEntity_0()
            l_initInfoEntity:get_0()
        RECOVER USING jvcN72932
            IF ValType( jvcN72932 ) != "C"
                jvcN72932 := JR_Caught( jvcN72932 )
                IF JR_InstanceOf( jvcN72932, "Exception" )
                l_e := jvcN72932
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( e"error", e"InitInfo", e"set()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72932 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setHasRead_1(l_value) CLASS InitInfo
        Self:f_hasRead := l_value
    RETURN NIL

    
METHOD updateIfNeeded_0() CLASS InitInfo
   LOCAL jvcN73314, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ! Self:f_hasRead )
                Self:f_hasRead := .T.
                ::get_0()
            ENDIF
        RECOVER USING jvcN73314
            IF ValType( jvcN73314 ) != "C"
                jvcN73314 := JR_Caught( jvcN73314 )
                IF JR_InstanceOf( jvcN73314, "Exception" )
                l_e := jvcN73314
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( e"error", e"InitInfo", e"updateIfNeeded()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73314 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD isTesting_0() CLASS InitInfo
   LOCAL jvrv, jvx := "", jvcN73560, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::updateIfNeeded_0()
            jvrv := BooleanUtil_jcls():getInstance_0():getFromString_1( Self:f_testing_0 )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73560
            IF ValType( jvcN73560 ) != "C"
                jvcN73560 := JR_Caught( jvcN73560 )
                IF JR_InstanceOf( jvcN73560, "Exception" )
                l_e := jvcN73560
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( e"error", e"InitInfo", e"updateIfNeeded()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73560 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTesting_0() CLASS InitInfo
        ::updateIfNeeded_0()
        RETURN Self:f_testing_0

    
METHOD getTestHtmlPath_0() CLASS InitInfo
        ::updateIfNeeded_0()
        IF ( Self:f_testHtmlPath_2 != NIL )
            RETURN Self:f_testHtmlPath_2:toString_0()
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD getMainPath_0() CLASS InitInfo
        ::updateIfNeeded_0()
        IF ( Self:f_mainPath_1 != NIL )
            RETURN Self:f_mainPath_1:toString_0()
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD setTesting_1(l_value) CLASS InitInfo
        Self:f_testing_0 := l_value
    RETURN NIL

    
METHOD setTestHtmlPath_1(l_value) CLASS InitInfo
        Self:f_testHtmlPath_2 := l_value
    RETURN NIL

    
METHOD setMainPath_1(l_value) CLASS InitInfo
        Self:f_mainPath_1 := l_value
    RETURN NIL

    
METHOD isMainPathValid_1(l_abPath) CLASS InitInfo
        RETURN .T.

    
METHOD isTestHtmlPathValid_1(l_abPath) CLASS InitInfo
        RETURN .T.

    
METHOD isTestingValid_1(l_testing) CLASS InitInfo
        RETURN BooleanUtil_jcls():getInstance_0():isStringBoolean_1( l_testing )

    
METHOD toHashMap_0() CLASS InitInfo
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( Self:f_TESTING_7, ::getTesting_0() )
        l_hashMap:put_2( Self:f_MAINPATH_8, ::getMainPath_0() )
        l_hashMap:put_2( Self:f_TESTHTMLPATH_12, ::getTestHtmlPath_0() )
        RETURN l_hashMap



