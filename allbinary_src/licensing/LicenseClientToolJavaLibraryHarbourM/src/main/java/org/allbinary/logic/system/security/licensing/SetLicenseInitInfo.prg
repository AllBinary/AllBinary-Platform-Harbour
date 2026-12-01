// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS SetLicenseInitInfo INHERIT JObject
   VAR f_vector
   METHOD initFields_SetLicenseInitInfo()
   METHOD jinit_SetLicenseInitInfo_1(l_options)
   METHOD getLicenseInitInfo_0()
   METHOD createNewLicenseInitInfo_1(l_licenceServerVector)
ENDCLASS

CREATE CLASS SetLicenseInitInfo_jstatics
   VAR f_stdinput
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION SetLicenseInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SetLicenseInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SetLicenseInitInfo_jstatics
    ::f_stdinput := BufferedReader():jinit_BufferedReader_1( InputStreamReader():jinit_InputStreamReader_1( System_jcls():f_in ) )
   RETURN Self

METHOD initFields_SetLicenseInitInfo() CLASS SetLicenseInitInfo
   SetLicenseInitInfo_jcls()
    ::f_vector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_SetLicenseInitInfo_1(l_options) CLASS SetLicenseInitInfo
   LOCAL l_index, jvforN68808
   ::JObject:jinit_JObject_0()
   ::initFields_SetLicenseInitInfo()
        LicenseInitInfoUtil_jcls():getInstance_0():setFilePath_1( ( PrintLicenseInitInfo_jcls():f_PATH + PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH ) )
        l_index := 1
        jvforN68808 := .T.
        DO WHILE IIF( jvforN68808, ( jvforN68808 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_options ) ) )
            Self:f_vector:add_1( l_options[ l_index + 1 ] )
        ENDDO
   RETURN Self

    
METHOD getLicenseInitInfo_0() CLASS SetLicenseInitInfo
   LOCAL l_licenseInitInfoUtil
        l_licenseInitInfoUtil := LicenseInitInfoUtil_jcls():getInstance_0()
        IF FileFactory_jcls():getInstance_0():isFile_1( l_licenseInitInfoUtil:f_INITFILENAME )
            RETURN l_licenseInitInfoUtil:read_0()
        ELSE
            RETURN LicenseInitInfo():jinit_LicenseInitInfo_0()
        ENDIF
    RETURN NIL

    
METHOD createNewLicenseInitInfo_1(l_licenceServerVector) CLASS SetLicenseInitInfo
   LOCAL l_licenseInitInfo, l_file, l_reader, l_lineNumberReader, jvcN69177, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_licenceServerVector == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"null BasicArrayList Passed - Just Make Empty if you want" ) ) )
            ENDIF
            l_licenseInitInfo := ::getLicenseInitInfo_0()
            System_jcls():f_out:println_1( e"License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php" )
            l_licenseInitInfo:clearServers_0()
            l_file := JFile():jinit_JFile_1( ( PrintLicenseInitInfo_jcls():f_PATH + e"licenseservers.txt" ) )
            l_reader := FileReader():jinit_FileReader_1( l_file )
            l_lineNumberReader := LineNumberReader():jinit_LineNumberReader_1( l_reader )
            DO WHILE l_lineNumberReader:ready_0()
                l_licenseInitInfo:addServer_1( l_lineNumberReader:readLine_0() )
            ENDDO
            LicenseInitInfoUtil_jcls():getInstance_0():write_1( l_licenseInitInfo )
            LicenseInitInfoUtil_jcls():getInstance_0():read_0()
        RECOVER USING jvcN69177
            IF ValType( jvcN69177 ) != "C"
                jvcN69177 := JR_Caught( jvcN69177 )
                IF JR_InstanceOf( jvcN69177, "Exception" )
                l_e := jvcN69177
            System_jcls():f_out:print_1( ( e"Error: " + JR_Str( l_e ) ) )
            l_e:printStackTrace_0()
                ELSE
                    Break( jvcN69177 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD main_1(l_args) CLASS SetLicenseInitInfo_jstatics
   LOCAL l_initInfo
        l_initInfo := SetLicenseInitInfo():jinit_SetLicenseInitInfo_1( l_args )
        l_initInfo:createNewLicenseInitInfo_1( BasicArrayListD():jinit_BasicArrayListD_0() )
    RETURN NIL



