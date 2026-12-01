// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config
#include "hbclass.ch"

CREATE CLASS LoggingInitInfo INHERIT JObject
   METHOD initFields_LoggingInitInfo()
   METHOD jinit_LoggingInitInfo_0()
   METHOD isValid_0()
   METHOD getNumberOfLogConfigs_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS LoggingInitInfo_jstatics
   VAR f_INITFILENAME INIT e"logConfig.xml"
   VAR f_PACKAGE
   VAR f_logConfigInfoList
   VAR f_hasRead INIT .F.
   METHOD jclinit()
   METHOD getDoc_0()
   METHOD write_0()
   METHOD read_0()
   METHOD setHasRead_1(l_value)
   METHOD updateIfNeeded_0()
   METHOD set_1(l_logConfigInfoVector)
   METHOD get_0()
   METHOD getTypeNameList_0()
   METHOD getTypeList_0()
ENDCLASS

FUNCTION LoggingInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LoggingInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LoggingInitInfo_jstatics
    ::f_PACKAGE := PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH
   RETURN Self

METHOD initFields_LoggingInitInfo() CLASS LoggingInitInfo
   LoggingInitInfo_jcls()
   RETURN Self

    
METHOD jinit_LoggingInitInfo_0() CLASS LoggingInitInfo
   ::JObject:jinit_JObject_0()
   ::initFields_LoggingInitInfo()
   RETURN Self

    
METHOD getDoc_0() CLASS LoggingInitInfo_jstatics
   LOCAL l_path, l_FILEABPATH, l_file, l_document
        l_path := ( URLGLOBALS_jcls():getWebappPath_0() + LoggingInitInfo_jcls():f_PACKAGE )
        l_FILEABPATH := AbPath():jinit_AbPath_2( l_path, LoggingInitInfo_jcls():f_INITFILENAME )
        l_file := AbFile_jcls():createAbFileFromAbPath_1( l_FILEABPATH )
        l_document := DomDocumentHelper_jcls():create_1( AbFileLocalInputStream():jinit_AbFileLocalInputStream_1( l_file ) )
        RETURN l_document

    
METHOD write_0() CLASS LoggingInitInfo_jstatics
   LOCAL jvcN71325, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            LoggingInitInfo_jcls():f_hasRead := .F.
        RECOVER USING jvcN71325
            IF ValType( jvcN71325 ) != "C"
                jvcN71325 := JR_Caught( jvcN71325 )
                IF JR_InstanceOf( jvcN71325, "Exception" )
                l_e := jvcN71325
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71325 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD read_0() CLASS LoggingInitInfo_jstatics
   LOCAL l_document, l_logConfigsNodeList, l_logConfigsNode, l_logConfigNodeVector, l_size, l_i, jvforN71825, l_node, l_logConfigInfo, jvcN71457, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_document := LoggingInitInfo_jcls():getDoc_0()
            l_logConfigsNodeList := l_document:getElementsByTagName_1( LogConfigsData_jcls():getInstance_0():f_NAME )
            l_logConfigsNode := l_logConfigsNodeList:item_1( 0 )
            l_logConfigNodeVector := DomSearchHelper_jcls():getAllNodes_2( LogConfigData_jcls():getInstance_0():f_NAME, l_logConfigsNode:getChildNodes_0() )
            LoggingInitInfo_jcls():f_logConfigInfoList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_size := l_logConfigNodeVector:size_0()
            l_i := 0
            jvforN71825 := .T.
            DO WHILE IIF( jvforN71825, ( jvforN71825 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_node := l_logConfigNodeVector:get_1( l_i )
                l_logConfigInfo := LogConfig():jinit_LogConfig_1( l_node )
                LoggingInitInfo_jcls():f_logConfigInfoList:add_1( l_logConfigInfo )
            ENDDO
        RECOVER USING jvcN71457
            IF ValType( jvcN71457 ) != "C"
                jvcN71457 := JR_Caught( jvcN71457 )
                IF JR_InstanceOf( jvcN71457, "Exception" )
                l_e := jvcN71457
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71457 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setHasRead_1(l_value) CLASS LoggingInitInfo_jstatics
        LoggingInitInfo_jcls():f_hasRead := l_value
    RETURN NIL

    
METHOD updateIfNeeded_0() CLASS LoggingInitInfo_jstatics
        IF ( ! LoggingInitInfo_jcls():f_hasRead )
            LoggingInitInfo_jcls():read_0()
            LoggingInitInfo_jcls():f_hasRead := .T.
            IF ( LoggingInitInfo_jcls():f_logConfigInfoList == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Read Failed" ) ) )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD isValid_0() CLASS LoggingInitInfo
   LOCAL jvrv, jvx := "", jvcN72419, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72419
            IF ValType( jvcN72419 ) != "C"
                jvcN72419 := JR_Caught( jvcN72419 )
                IF JR_InstanceOf( jvcN72419, "Exception" )
                l_e := jvcN72419
            RETURN .F.
                ELSE
                    Break( jvcN72419 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD set_1(l_logConfigInfoVector) CLASS LoggingInitInfo_jstatics
        LoggingInitInfo_jcls():f_logConfigInfoList := l_logConfigInfoVector
    RETURN NIL

    
METHOD get_0() CLASS LoggingInitInfo_jstatics
        LoggingInitInfo_jcls():updateIfNeeded_0()
        RETURN LoggingInitInfo_jcls():f_logConfigInfoList

    
METHOD getTypeNameList_0() CLASS LoggingInitInfo_jstatics
   LOCAL l_allLogTypeVector, l_size, l_index, jvforN72790, l_logConfigInfo, l_logTypeVector
        LoggingInitInfo_jcls():updateIfNeeded_0()
        l_allLogTypeVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := LoggingInitInfo_jcls():f_logConfigInfoList:size_0()
        l_index := 0
        jvforN72790 := .T.
        DO WHILE IIF( jvforN72790, ( jvforN72790 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_logConfigInfo := LoggingInitInfo_jcls():f_logConfigInfoList:f_objectArray[ l_index + 1 ]
            l_logTypeVector := l_logConfigInfo:getTypeVector_0()
            IF l_logConfigInfo:isEnabled_0()
                l_allLogTypeVector:addAllList_1( l_logTypeVector )
            ENDIF
        ENDDO
        RETURN l_allLogTypeVector

    
METHOD getTypeList_0() CLASS LoggingInitInfo_jstatics
   LOCAL l_allLogTypeVector, l_size, l_index, jvforN73225, l_logConfigInfo, l_logTypeVector
        LoggingInitInfo_jcls():updateIfNeeded_0()
        l_allLogTypeVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := LoggingInitInfo_jcls():f_logConfigInfoList:size_0()
        l_index := 0
        jvforN73225 := .T.
        DO WHILE IIF( jvforN73225, ( jvforN73225 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_logConfigInfo := LoggingInitInfo_jcls():f_logConfigInfoList:f_objectArray[ l_index + 1 ]
            l_logTypeVector := l_logConfigInfo:getTypeVector_0()
            IF l_logConfigInfo:isEnabled_0()
                l_allLogTypeVector:addAllList_1( l_logTypeVector )
            ENDIF
        ENDDO
        RETURN l_allLogTypeVector

    
METHOD getNumberOfLogConfigs_0() CLASS LoggingInitInfo
        RETURN LoggingInitInfo_jcls():f_logConfigInfoList:size_0()

    
METHOD toString_0() CLASS LoggingInitInfo
   LOCAL l_document, jvrv, jvx := "", jvcN73613, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_document := LoggingInitInfo_jcls():getDoc_0()
            jvrv := XmlDocumentHelper_jcls():toString_1( l_document )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73613
            IF ValType( jvcN73613 ) != "C"
                jvcN73613 := JR_Caught( jvcN73613 )
                IF JR_InstanceOf( jvcN73613, "Exception" )
                l_e := jvcN73613
            RETURN e"Error"
                ELSE
                    Break( jvcN73613 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



