// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS LicenseInitInfoUtil INHERIT JObject
   VAR f_logUtil
   VAR f_stringUtil
   VAR f_INITFILENAME
   VAR f_ABOUT
   VAR f_PRIVACY_POLICY
   VAR f_filePath
   METHOD initFields_LicenseInitInfoUtil()
   METHOD jinit_LicenseInitInfoUtil_0()
   METHOD setFilePath_1(l_filePath)
   METHOD write_1(l_initData)
   METHOD read_0()
   METHOD readAgain_1(l_initializeCounter)
   METHOD getFilePath_0()
ENDCLASS

CREATE CLASS LicenseInitInfoUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LicenseInitInfoUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseInitInfoUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseInitInfoUtil_jstatics
    ::f_instance := LicenseInitInfoUtil():jinit_LicenseInitInfoUtil_0()
   RETURN Self

METHOD initFields_LicenseInitInfoUtil() CLASS LicenseInitInfoUtil
   LicenseInitInfoUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_INITFILENAME := e"licenseinitdata.dat"
    ::f_ABOUT := e"about"
    ::f_PRIVACY_POLICY := e"privacy_policy"
    ::f_filePath := Self:f_stringUtil:f_EMPTY_STRING
   RETURN Self

METHOD jinit_LicenseInitInfoUtil_0() CLASS LicenseInitInfoUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseInitInfoUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS LicenseInitInfoUtil_jstatics
        RETURN LicenseInitInfoUtil_jcls():f_instance

    
METHOD setFilePath_1(l_filePath) CLASS LicenseInitInfoUtil
        Self:f_filePath := l_filePath
    RETURN NIL

    
METHOD write_1(l_initData) CLASS LicenseInitInfoUtil
   LOCAL l_tsUtil, l_dataOutputStream, l_licenseIdCrypted, l_numberOfLicenseServers, l_licenseServerCrypted, l_index, jvforN71534, jvcN71138, l_e
        IF ( JR_Eq( Self:f_filePath, Self:f_stringUtil:f_EMPTY_STRING ) )
            Self:f_filePath := ( URLGLOBALS_jcls():getMainPath_0() + PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH )
        ENDIF
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_tsUtil := TsUtil_jcls():getInstance_0()
            l_dataOutputStream := DataOutputStreamFactory_jcls():getInstance_0():getInstance_2( Self:f_filePath, Self:f_INITFILENAME )
            l_licenseIdCrypted := l_tsUtil:getByteArray_1( WeakCrypt():jinit_WeakCrypt_1( 1 ):encrypt_1( l_initData:getLicenseId_0() ) )
            l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_licenseIdCrypted ) )
            l_numberOfLicenseServers := l_initData:getNumberOfServers_0()
            l_dataOutputStream:writeInt_1( l_numberOfLicenseServers )
            l_licenseServerCrypted := NIL
            l_index := 0
            jvforN71534 := .T.
            DO WHILE IIF( jvforN71534, ( jvforN71534 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfLicenseServers ) )
                l_licenseServerCrypted := l_tsUtil:getByteArray_1( WeakCrypt():jinit_WeakCrypt_1( 3 ):encrypt_1( l_initData:getServer_1( l_index ) ) )
                l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_licenseServerCrypted ) )
            ENDDO
        RECOVER USING jvcN71138
            IF ValType( jvcN71138 ) != "C"
                jvcN71138 := JR_Caught( jvcN71138 )
                IF JR_InstanceOf( jvcN71138, "Exception" )
                l_e := jvcN71138
            Self:f_logUtil:put_4( ( e"Command Failed: " + Self:f_INITFILENAME ), Self, e"write", l_e )
            FileStreamFactory_jcls():getInstance_0():delete_2( Self:f_filePath, Self:f_INITFILENAME )
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71138 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD read_0() CLASS LicenseInitInfoUtil
        RETURN ::readAgain_1( 0 )

    
METHOD readAgain_1(l_initializeCounter) CLASS LicenseInitInfoUtil
   LOCAL l_METHOD_NAME, l_fileStreamFactory, l_iFile, l_iData, l_initInfo, l_decodedByteArray, l_licenseIdDecoded, l_numberOfLicenseServers, l_NEXT_FILE, l_licenseServerDecoded, l_index, jvforN72919, jvrv, jvx := "", jvcN72197, l_e, jvcN73262, l_e2
        l_METHOD_NAME := e"readAgain"
        IF ( JR_Eq( Self:f_filePath, Self:f_stringUtil:f_EMPTY_STRING ) )
            Self:f_filePath := ( URLGLOBALS_jcls():getMainPath_0() + PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH )
        ENDIF
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( ( e"LicenseInitInfo File: " + Self:f_INITFILENAME ), Self, l_METHOD_NAME )
            l_fileStreamFactory := FileStreamFactory_jcls():getInstance_0()
            l_iFile := l_fileStreamFactory:getFileInputStreamInstance_2( Self:f_filePath, Self:f_INITFILENAME )
            IF ( l_iFile != NIL )
                l_iData := AbDataInputStream():jinit_AbDataInputStream_1( l_iFile )
                l_initInfo := LicenseInitInfo():jinit_LicenseInitInfo_0()
                l_decodedByteArray := DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() )
                l_licenseIdDecoded := String_jcls():newString_1( l_decodedByteArray )
                l_initInfo:setLicenseId_1( WeakCrypt():jinit_WeakCrypt_1( 1 ):decrypt_1( l_licenseIdDecoded ) )
                l_numberOfLicenseServers := l_iData:readInt_0()
                l_NEXT_FILE := StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_NEXT ):append_1( e" License Server From File: " ):toString_0()
                l_licenseServerDecoded := NIL
                l_index := 0
                jvforN72919 := .T.
                DO WHILE IIF( jvforN72919, ( jvforN72919 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfLicenseServers ) )
                    l_decodedByteArray := DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() )
                    l_licenseServerDecoded := String_jcls():newString_1( l_decodedByteArray )
                    l_initInfo:setServer_2( WeakCrypt():jinit_WeakCrypt_1( 3 ):decrypt_1( l_licenseServerDecoded ), l_index )
                    Self:f_logUtil:putF_3( ( l_NEXT_FILE + l_initInfo:getServer_1( l_index ) ), Self, l_METHOD_NAME )
                ENDDO
                jvrv := l_initInfo
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Could Not Load License InitInfo: " + Self:f_INITFILENAME ) ) ) )
            ENDIF
        RECOVER USING jvcN72197
            IF ValType( jvcN72197 ) != "C"
                jvcN72197 := JR_Caught( jvcN72197 )
                IF JR_InstanceOf( jvcN72197, "Exception" )
                l_e := jvcN72197
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                Self:f_logUtil:put_4( ( e"Command Failed: " + Self:f_INITFILENAME ), Self, l_METHOD_NAME, l_e )
            RECOVER USING jvcN73262
                IF ValType( jvcN73262 ) != "C"
                    jvcN73262 := JR_Caught( jvcN73262 )
                    IF JR_InstanceOf( jvcN73262, "Exception" )
                    l_e2 := jvcN73262
                Self:f_logUtil:put_4( ( e"LicenseInitInfo Read Retry: " + Self:f_INITFILENAME ), Self, e"readAgain()", l_e2 )
                    ELSE
                        Break( jvcN73262 )
                    ENDIF
                ENDIF
            END SEQUENCE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"LicenseInitInfo Read Error: " + Self:f_INITFILENAME ) ) ) )
                ELSE
                    Break( jvcN72197 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getFilePath_0() CLASS LicenseInitInfoUtil
        RETURN Self:f_filePath



