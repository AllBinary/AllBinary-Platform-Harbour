// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS PrintLicenseInitInfo INHERIT JObject
   METHOD initFields_PrintLicenseInitInfo()
   METHOD jinit_PrintLicenseInitInfo_1(l_options)
   METHOD getLicenseInitInfo_0()
   METHOD printInitInfo_0()
ENDCLASS

CREATE CLASS PrintLicenseInitInfo_jstatics
   VAR f_PATH INIT e"G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION PrintLicenseInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PrintLicenseInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PrintLicenseInitInfo_jstatics
   RETURN Self

METHOD initFields_PrintLicenseInitInfo() CLASS PrintLicenseInitInfo
   PrintLicenseInitInfo_jcls()
   RETURN Self

    
METHOD jinit_PrintLicenseInitInfo_1(l_options) CLASS PrintLicenseInitInfo
   ::JObject:jinit_JObject_0()
   ::initFields_PrintLicenseInitInfo()
        LicenseInitInfoUtil_jcls():getInstance_0():setFilePath_1( ( PrintLicenseInitInfo_jcls():f_PATH + PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH ) )
   RETURN Self

    
METHOD getLicenseInitInfo_0() CLASS PrintLicenseInitInfo
   LOCAL l_licenseInitInfoUtil
        l_licenseInitInfoUtil := LicenseInitInfoUtil_jcls():getInstance_0()
        IF FileFactory_jcls():getInstance_0():isFile_1( l_licenseInitInfoUtil:getFilePath_0() )
            RETURN l_licenseInitInfoUtil:read_0()
        ELSE
            System_jcls():f_out:println_1( ( e"No Licence File at: " + l_licenseInitInfoUtil:getFilePath_0() ) )
            RETURN LicenseInitInfo():jinit_LicenseInitInfo_0()
        ENDIF
    RETURN NIL

    
METHOD printInitInfo_0() CLASS PrintLicenseInitInfo
   LOCAL l_licenseInitInfo, l_list, l_size, l_index, jvforN68517, jvcN68312, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_licenseInitInfo := ::getLicenseInitInfo_0()
            System_jcls():f_out:println_1( ( e"License ID: " + l_licenseInitInfo:getLicenseId_0() ) )
            l_list := l_licenseInitInfo:getServerList_0()
            l_size := l_list:size_0()
            l_index := 0
            jvforN68517 := .T.
            DO WHILE IIF( jvforN68517, ( jvforN68517 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                System_jcls():f_out:println_1( ( e"Lic Serv: " + JR_Str( l_list:get_1( l_index ) ) ) )
            ENDDO
        RECOVER USING jvcN68312
            IF ValType( jvcN68312 ) != "C"
                jvcN68312 := JR_Caught( jvcN68312 )
                IF JR_InstanceOf( jvcN68312, "Exception" )
                l_e := jvcN68312
            System_jcls():f_out:print_1( ( e"Error: " + JR_Str( l_e ) ) )
            l_e:printStackTrace_0()
                ELSE
                    Break( jvcN68312 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD main_1(l_args) CLASS PrintLicenseInitInfo_jstatics
   LOCAL l_initInfo
        l_initInfo := PrintLicenseInitInfo():jinit_PrintLicenseInitInfo_1( l_args )
        l_initInfo:printInitInfo_0()
    RETURN NIL



