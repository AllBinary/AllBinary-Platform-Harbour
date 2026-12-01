// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LicenseClientAndServerTest INHERIT JObject
   VAR f_logUtil
   VAR f_vector
   MESSAGE initFields_LicenseClientAndServerTest METHOD jm1()
   METHOD jinit_LicenseClientAndServerTest_1(l_options)
   METHOD test_0()
ENDCLASS

CREATE CLASS LicenseClientAndServerTest_jstatics
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION LicenseClientAndServerTest_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseClientAndServerTest_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseClientAndServerTest_jstatics
   RETURN Self

METHOD jm1() CLASS LicenseClientAndServerTest
   LicenseClientAndServerTest_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_vector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_LicenseClientAndServerTest_1(l_options) CLASS LicenseClientAndServerTest
   LOCAL l_index, jvforN69586, l_file, l_reader, l_lineNumberReader
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseClientAndServerTest()
        LicenseInitInfoUtil_jcls():getInstance_0():setFilePath_1( ( PrintLicenseInitInfo_jcls():f_PATH + PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH ) )
        l_index := 1
        jvforN69586 := .T.
        DO WHILE IIF( jvforN69586, ( jvforN69586 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_options ) ) )
            Self:f_vector:add_1( l_options[ l_index + 1 ] )
        ENDDO
        IF ( Len( l_options ) < 2 )
            l_file := JFile():jinit_JFile_1( ( PrintLicenseInitInfo_jcls():f_PATH + e"testlicenseservers.txt" ) )
            l_reader := FileReader():jinit_FileReader_1( l_file )
            l_lineNumberReader := LineNumberReader():jinit_LineNumberReader_1( l_reader )
            DO WHILE l_lineNumberReader:ready_0()
                Self:f_vector:add_1( l_lineNumberReader:readLine_0() )
            ENDDO
        ENDIF
   RETURN Self

    
METHOD test_0() CLASS LicenseClientAndServerTest
   LOCAL l_stringBuffer, l_list, l_TESTING, l_PROCESSING, l_END, l_RESULT, l_size, l_index, jvforN70336, l_serverName, l_licenseInitInfo, l_abeClientInformation, l_xmlRpcAbeLicenseClient, l_abeLicenseInterface, jvcN70444, l_e, jvcN70088
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
            l_TESTING := e"Testing with new licence:<br/>"
            l_PROCESSING := e"Processing: <br/>"
            l_END := e"<br/>End<br/>"
            l_RESULT := e"Test Result: "
            l_size := Self:f_vector:size_0()
            l_index := 0
            jvforN70336 := .T.
            DO WHILE IIF( jvforN70336, ( jvforN70336 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_stringBuffer:append_1( l_TESTING )
                l_serverName := Self:f_vector:get_1( l_index )
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    l_licenseInitInfo := LicenseInitInfo():jinit_LicenseInitInfo_0()
                    l_licenseInitInfo:addServer_1( l_serverName )
                    LicenseInitInfoUtil_jcls():getInstance_0():write_1( l_licenseInitInfo )
                    l_abeClientInformation := AbeClientInformationInterfaceFactory_jcls():getInstance_0()
                    l_xmlRpcAbeLicenseClient := XmlRpcAbeLicenseRetrievalClient():jinit_XmlRpcAbeLicenseRetrievalClient_1( l_abeClientInformation )
                    l_abeLicenseInterface := l_xmlRpcAbeLicenseClient:get_1( NIL )
                    IF ( l_abeLicenseInterface != NIL )
                        l_stringBuffer:append_1( l_PROCESSING )
                        l_stringBuffer:append_1( l_abeLicenseInterface:toString_0() )
                    ENDIF
                    l_stringBuffer:append_1( l_END )
                    Self:f_logUtil:putF_3( ( l_RESULT + l_stringBuffer:toString_0() ), Self, e"test" )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                RECOVER USING jvcN70444
                    IF ValType( jvcN70444 ) != "C"
                        jvcN70444 := JR_Caught( jvcN70444 )
                        IF JR_InstanceOf( jvcN70444, "Exception" )
                        l_e := jvcN70444
                    l_list:add_1( l_serverName )
                    Self:f_logUtil:put_4( ( e"Test Error: " + l_stringBuffer:toString_0() ), Self, e"test", l_e )
                        ELSE
                            Break( jvcN70444 )
                        ENDIF
                    ENDIF
                END SEQUENCE
            ENDDO
            Self:f_logUtil:putF_3( ( ( ( e"Total Servers Failed: " + JR_Str( l_list:size_0() ) ) + e" Failed Servers: " ) + l_list:toString_0() ), Self, e"test" )
        RECOVER USING jvcN70088
            IF ValType( jvcN70088 ) != "C"
                jvcN70088 := JR_Caught( jvcN70088 )
                IF JR_InstanceOf( jvcN70088, "Exception" )
                l_e := jvcN70088
            Self:f_logUtil:put_4( ( e"Test Error: " + l_stringBuffer:toString_0() ), Self, e"test", l_e )
                ELSE
                    Break( jvcN70088 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD main_1(l_args) CLASS LicenseClientAndServerTest_jstatics
   LOCAL l_licensingTest, jvcN71367, l_e, l_logUtil
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_licensingTest := LicenseClientAndServerTest():jinit_LicenseClientAndServerTest_1( l_args )
            l_licensingTest:test_0()
        RECOVER USING jvcN71367
            IF ValType( jvcN71367 ) != "C"
                jvcN71367 := JR_Caught( jvcN71367 )
                IF JR_InstanceOf( jvcN71367, "Exception" )
                l_e := jvcN71367
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_logUtil:put_4( CommonStrings_jcls():getInstance_0():f_EXCEPTION, e"main()", e"main()", l_e )
                ELSE
                    Break( jvcN71367 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



