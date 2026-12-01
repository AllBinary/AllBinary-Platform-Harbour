// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.android
#include "hbclass.ch"

CREATE CLASS AndroidHardware INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_componentInterfaceVector
   VAR f_PROC_BUS_INPUT_DIRECTORY
   VAR f_DEVICES
   VAR f_MINHARDWARE INIT 0
   METHOD initFields_AndroidHardware()
   METHOD jifaces()
   METHOD jinit_AndroidHardware_0()
   METHOD init_1(l_filePath)
   METHOD get_1(l_filePath)
   METHOD getComponent_1(l_index)
   METHOD toString_0()
   METHOD compareTo_1(l_hardwareInterface)
   METHOD difference_1(l_hardwareInterface)
ENDCLASS

CREATE CLASS AndroidHardware_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidHardware_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidHardware_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidHardware_jstatics
   RETURN Self

METHOD initFields_AndroidHardware() CLASS AndroidHardware
   AndroidHardware_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_componentInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_PROC_BUS_INPUT_DIRECTORY := e"/proc/bus/input/"
    ::f_DEVICES := ( Self:f_PROC_BUS_INPUT_DIRECTORY + e"devices/" )
    ::f_MINHARDWARE := 3
   RETURN Self

METHOD jifaces() CLASS AndroidHardware
   RETURN " HardwareInterface " + ::JObject:jifaces()

    
METHOD jinit_AndroidHardware_0() CLASS AndroidHardware
   LOCAL l_size
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidHardware()
        ::init_1( Self:f_DEVICES )
        l_size := Self:f_componentInterfaceVector:size_0()
        IF ( l_size < Self:f_MINHARDWARE )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Enough Data For A Valid License On Linux" ) ) )
        ENDIF
   RETURN Self

    
METHOD init_1(l_filePath) CLASS AndroidHardware
   LOCAL l_lineNumberReader, jvcN69944, l_e
        l_lineNumberReader := NullCloseable_jcls():f_NULL_CLOSEABLE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_lineNumberReader := ::get_1( l_filePath )
        RECOVER USING jvcN69944
            IF ValType( jvcN69944 ) != "C"
                jvcN69944 := JR_Caught( jvcN69944 )
                IF JR_InstanceOf( jvcN69944, "Exception" )
                l_e := jvcN69944
            Self:f_logUtil:put_4( ( e"Hardware Data: " + ::toString_0() ), Self, Self:f_commonStrings:f_INIT, l_e )
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69944 )
                ENDIF
            ENDIF
        ALWAYS
            IF ( l_lineNumberReader != NIL )
                l_lineNumberReader:close_0()
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD get_1(l_filePath) CLASS AndroidHardware
   LOCAL l_pciFile, l_lineNumberReader, l_nextLine
        Self:f_componentInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_pciFile := FileReader():jinit_FileReader_1( l_filePath )
        l_lineNumberReader := LineNumberReader():jinit_LineNumberReader_1( l_pciFile )
        Self:f_logUtil:putF_3( e"File Found", Self, Self:f_commonStrings:f_CONSTRUCTOR )
        l_nextLine := l_lineNumberReader:readLine_0()
        DO WHILE ( l_nextLine != NIL )
            l_nextLine := l_lineNumberReader:readLine_0()
            Self:f_componentInterfaceVector:add_1( UnknownHardware():jinit_UnknownHardware_1( l_nextLine ) )
        ENDDO
        RETURN l_lineNumberReader

    
METHOD getComponent_1(l_index) CLASS AndroidHardware
        RETURN Self:f_componentInterfaceVector:get_1( l_index )

    
METHOD toString_0() CLASS AndroidHardware
   LOCAL l_stringBuilder, l_size, l_index, jvforN70881, l_componentInterface
        l_stringBuilder := StringMaker():jinit_StringMaker_0()
        l_size := Self:f_componentInterfaceVector:size_0()
        l_index := 0
        jvforN70881 := .T.
        DO WHILE IIF( jvforN70881, ( jvforN70881 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_componentInterface := Self:f_componentInterfaceVector:get_1( l_index )
            l_stringBuilder:append_1( l_componentInterface:toString_0() )
            l_stringBuilder:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        ENDDO
        RETURN l_stringBuilder:toString_0()

    
METHOD compareTo_1(l_hardwareInterface) CLASS AndroidHardware
        RETURN .T.

    
METHOD difference_1(l_hardwareInterface) CLASS AndroidHardware
        RETURN StdUtil_jcls():getInstance_0():f_NULL_TABLE



