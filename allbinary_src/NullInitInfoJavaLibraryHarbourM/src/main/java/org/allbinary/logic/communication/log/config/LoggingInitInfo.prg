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
   VAR f_logConfigInfoList
   VAR f_hasRead INIT .F.
   METHOD jclinit()
   METHOD write_0()
   METHOD read_0()
   METHOD setHasRead_1(l_value)
   METHOD updateIfNeeded_0()
   METHOD set_1(l_logConfigInfoList)
   METHOD get_0()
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
   RETURN Self

METHOD initFields_LoggingInitInfo() CLASS LoggingInitInfo
   LoggingInitInfo_jcls()
   RETURN Self

    
METHOD jinit_LoggingInitInfo_0() CLASS LoggingInitInfo
   ::JObject:jinit_JObject_0()
   ::initFields_LoggingInitInfo()
   RETURN Self

    
METHOD write_0() CLASS LoggingInitInfo_jstatics
   LOCAL jvcN66837, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            LoggingInitInfo_jcls():f_hasRead := .F.
        RECOVER USING jvcN66837
            IF ValType( jvcN66837 ) != "C"
                jvcN66837 := JR_Caught( jvcN66837 )
                IF JR_InstanceOf( jvcN66837, "Exception" )
                l_e := jvcN66837
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN66837 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD read_0() CLASS LoggingInitInfo_jstatics
   LOCAL jvcN66973, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
        RECOVER USING jvcN66973
            IF ValType( jvcN66973 ) != "C"
                jvcN66973 := JR_Caught( jvcN66973 )
                IF JR_InstanceOf( jvcN66973, "Exception" )
                l_e := jvcN66973
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN66973 )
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
   LOCAL jvrv, jvx := "", jvcN67335, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67335
            IF ValType( jvcN67335 ) != "C"
                jvcN67335 := JR_Caught( jvcN67335 )
                IF JR_InstanceOf( jvcN67335, "Exception" )
                l_e := jvcN67335
            RETURN .F.
                ELSE
                    Break( jvcN67335 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD set_1(l_logConfigInfoList) CLASS LoggingInitInfo_jstatics
        LoggingInitInfo_jcls():f_logConfigInfoList := l_logConfigInfoList
    RETURN NIL

    
METHOD get_0() CLASS LoggingInitInfo_jstatics
        LoggingInitInfo_jcls():updateIfNeeded_0()
        RETURN LoggingInitInfo_jcls():f_logConfigInfoList

    
METHOD getTypeList_0() CLASS LoggingInitInfo_jstatics
   LOCAL l_allLogTypeVector, l_size, l_index, jvforN67713, l_logConfigInfo, l_logTypeVector
        LoggingInitInfo_jcls():updateIfNeeded_0()
        l_allLogTypeVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := LoggingInitInfo_jcls():f_logConfigInfoList:size_0()
        l_index := 0
        jvforN67713 := .T.
        DO WHILE IIF( jvforN67713, ( jvforN67713 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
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
   LOCAL jvrv, jvx := "", jvcN68105, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := NIL
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68105
            IF ValType( jvcN68105 ) != "C"
                jvcN68105 := JR_Caught( jvcN68105 )
                IF JR_InstanceOf( jvcN68105, "Exception" )
                l_e := jvcN68105
            RETURN e"Error"
                ELSE
                    Break( jvcN68105 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



