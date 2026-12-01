// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.linux
#include "hbclass.ch"

CREATE CLASS LinuxHardware INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_componentInterfaceVector
   VAR f_videoInterfaceVector
   VAR f_hardDriveControllerInterfaceVector
   VAR f_cpuInterfaceVector
   VAR f_usbInterfaceVector
   VAR f_ethernetInterfaceVector
   VAR f_multimediaInterfaceVector
   VAR f_fireWireInterfaceVector
   VAR f_bridgeInterfaceVector
   VAR f_hardDriveInterfaceVector
   VAR f_macInterfaceVector
   VAR f_monitorInterfaceVector
   VAR f_NAME
   VAR f_MINHARDWARE INIT 0
   METHOD initFields_LinuxHardware()
   METHOD jifaces()
   METHOD jinit_LinuxHardware_1(l_path)
   METHOD jinit_LinuxHardware_0()
   METHOD init_1(l_filePath)
   METHOD init_2(l_lineNumberReader, l_filePath)
   METHOD getMultimedia_1(l_index)
   METHOD getBridge_1(l_index)
   METHOD getCpu_1(l_index)
   METHOD getEthernet_1(l_index)
   METHOD getFireWire_1(l_index)
   METHOD getHardDriveController_1(l_index)
   METHOD getHardDrive_1(l_index)
   METHOD getMachineAccessControlAddress_1(l_index)
   METHOD getMonitor_1(l_index)
   METHOD getUsb_1(l_index)
   METHOD getVideo_1(l_index)
   METHOD getComponent_1(l_index)
   METHOD toString_0()
   METHOD compareTo_1(l_hardwareInterface)
   METHOD difference_1(l_hardwareInterface)
   METHOD isNextHardware_1(l_nextLine)
ENDCLASS

CREATE CLASS LinuxHardware_jstatics
   VAR f_PCIFILE INIT e"/proc/pci"
   METHOD jclinit()
ENDCLASS

FUNCTION LinuxHardware_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LinuxHardware_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LinuxHardware_jstatics
   RETURN Self

METHOD initFields_LinuxHardware() CLASS LinuxHardware
   LinuxHardware_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_NAME := e"Linux Hardware Profile"
    ::f_MINHARDWARE := 5
   RETURN Self

METHOD jifaces() CLASS LinuxHardware
   RETURN " HardwareInterface " + ::JObject:jifaces()

    
METHOD jinit_LinuxHardware_1(l_path) CLASS LinuxHardware
   ::JObject:jinit_JObject_0()
   ::initFields_LinuxHardware()
        ::init_1( l_path )
   RETURN Self

    
METHOD jinit_LinuxHardware_0() CLASS LinuxHardware
   LOCAL l_cpu
   ::JObject:jinit_JObject_0()
   ::initFields_LinuxHardware()
        ::init_1( LinuxHardware_jcls():f_PCIFILE )
        IF ( Self:f_componentInterfaceVector:size_0() < Self:f_MINHARDWARE )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Enough Data For A Valid License On Linux" ) ) )
        ENDIF
        l_cpu := Cpu():jinit_Cpu_0()
        IF ( l_cpu != NIL )
            Self:f_cpuInterfaceVector:add_1( l_cpu )
            Self:f_componentInterfaceVector:add_1( l_cpu )
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OS )
            Self:f_logUtil:putF_3( ( e"Hardware Data: " + ::toString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD init_1(l_filePath) CLASS LinuxHardware
   LOCAL l_lineNumberReader, jvcN91020, l_e
        l_lineNumberReader := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::init_2( l_lineNumberReader, l_filePath )
        RECOVER USING jvcN91020
            IF ValType( jvcN91020 ) != "C"
                jvcN91020 := JR_Caught( jvcN91020 )
                IF JR_InstanceOf( jvcN91020, "Exception" )
                l_e := jvcN91020
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OS )
                Self:f_logUtil:put_4( ( e"Hardware Data: " + ::toString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN91020 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD init_2(l_lineNumberReader, l_filePath) CLASS LinuxHardware
   LOCAL l_pciFile, l_fileVector, l_file, l_nextLine, l_componentData, l_componentType, l_componentInterface, jvcN91303
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_componentInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_videoInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_hardDriveControllerInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_cpuInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_usbInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_ethernetInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_multimediaInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_fireWireInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_bridgeInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_hardDriveInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_macInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            Self:f_monitorInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_pciFile := FileReader():jinit_FileReader_1( l_filePath )
            l_lineNumberReader := LineNumberReader():jinit_LineNumberReader_1( l_pciFile )
            IF ( l_lineNumberReader == NIL )
                l_fileVector := SubDirectory_jcls():getInstance_0():search_2( l_filePath, AbFile_jcls():createAbFile_1( FilePathData_jcls():getInstance_0():f_PATH_START ) )
                IF ( ! l_fileVector:isEmpty_0() )
                    l_file := l_fileVector:get_1( 0 )
                    l_lineNumberReader := LineNumberReader():jinit_LineNumberReader_1( FileReader():jinit_FileReader_1( l_file:getPath_0() ) )
                ENDIF
                IF ( l_lineNumberReader == NIL )
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"No Linux File Data" ) ) )
                ENDIF
            ENDIF
            IF ( l_lineNumberReader != NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OS )
                    Self:f_logUtil:putF_3( e"PCI File Found", Self, Self:f_commonStrings:f_CONSTRUCTOR )
                ENDIF
                l_nextLine := l_lineNumberReader:readLine_0()
                DO WHILE ( l_nextLine != NIL )
                    IF ::isNextHardware_1( l_nextLine )
                        EXIT
                    ENDIF
                    l_nextLine := l_lineNumberReader:readLine_0()
                ENDDO
                DO WHILE ::isNextHardware_1( l_nextLine )
                    l_componentData := StringMaker():jinit_StringMaker_0()
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OS )
                        Self:f_logUtil:putF_3( ( e"Found Hardware Device: " + JR_Str( Self:f_componentInterfaceVector:size_0() ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
                    ENDIF
                    l_componentData:append_1( l_nextLine )
                    l_componentData:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
                    l_nextLine := l_lineNumberReader:readLine_0()
                    l_componentType := PCComponentFactory_jcls():getInstance_0():getComponentType_1( l_nextLine )
                    DO WHILE .T.
                        l_componentData:append_1( l_nextLine )
                        l_componentData:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
                        l_nextLine := l_lineNumberReader:readLine_0()
                        IF ( ( l_nextLine == NIL ) .OR. ::isNextHardware_1( l_nextLine ) )
                            EXIT
                        ENDIF
                    ENDDO
                    l_componentInterface := PCComponentFactory_jcls():getInstance_0():getInstance_2( l_componentType, l_componentData:toString_0() )
                    IF ( l_componentInterface != NIL )
                        Self:f_componentInterfaceVector:add_1( l_componentInterface )
                    ENDIF
                ENDDO
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OS )
                    Self:f_logUtil:putF_3( e"Could not load PCI File", Self, Self:f_commonStrings:f_CONSTRUCTOR )
                ENDIF
            ENDIF
            l_lineNumberReader:close_0()
        RECOVER USING jvcN91303
            IF ValType( jvcN91303 ) != "C"
                Break( jvcN91303 )
            ENDIF
        ALWAYS
            IF ( l_lineNumberReader != NIL )
                l_lineNumberReader:close_0()
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getMultimedia_1(l_index) CLASS LinuxHardware
        RETURN Self:f_multimediaInterfaceVector:get_1( l_index )

    
METHOD getBridge_1(l_index) CLASS LinuxHardware
        RETURN Self:f_bridgeInterfaceVector:get_1( l_index )

    
METHOD getCpu_1(l_index) CLASS LinuxHardware
        RETURN Self:f_cpuInterfaceVector:get_1( l_index )

    
METHOD getEthernet_1(l_index) CLASS LinuxHardware
        RETURN Self:f_ethernetInterfaceVector:get_1( l_index )

    
METHOD getFireWire_1(l_index) CLASS LinuxHardware
        RETURN Self:f_fireWireInterfaceVector:get_1( l_index )

    
METHOD getHardDriveController_1(l_index) CLASS LinuxHardware
        RETURN Self:f_hardDriveControllerInterfaceVector:get_1( l_index )

    
METHOD getHardDrive_1(l_index) CLASS LinuxHardware
        RETURN Self:f_hardDriveInterfaceVector:get_1( l_index )

    
METHOD getMachineAccessControlAddress_1(l_index) CLASS LinuxHardware
        RETURN Self:f_macInterfaceVector:get_1( l_index )

    
METHOD getMonitor_1(l_index) CLASS LinuxHardware
        RETURN Self:f_monitorInterfaceVector:get_1( l_index )

    
METHOD getUsb_1(l_index) CLASS LinuxHardware
        RETURN Self:f_usbInterfaceVector:get_1( l_index )

    
METHOD getVideo_1(l_index) CLASS LinuxHardware
        RETURN Self:f_videoInterfaceVector:get_1( l_index )

    
METHOD getComponent_1(l_index) CLASS LinuxHardware
        RETURN Self:f_componentInterfaceVector:get_1( l_index )

    
METHOD toString_0() CLASS LinuxHardware
   LOCAL l_hardwareBuffer, l_size, l_index, jvforN94638, l_componentInterface
        l_hardwareBuffer := StringMaker():jinit_StringMaker_0()
        l_size := Self:f_componentInterfaceVector:size_0()
        l_index := 0
        jvforN94638 := .T.
        DO WHILE IIF( jvforN94638, ( jvforN94638 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_componentInterface := Self:f_componentInterfaceVector:get_1( l_index )
            l_hardwareBuffer:append_1( e"Component " )
            l_hardwareBuffer:appendint_1( l_index )
            l_hardwareBuffer:append_1( e": \n" )
            l_hardwareBuffer:append_1( l_componentInterface:toString_0() )
            l_hardwareBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        ENDDO
        RETURN l_hardwareBuffer:toString_0()

    
METHOD compareTo_1(l_hardwareInterface) CLASS LinuxHardware
        RETURN .T.

    
METHOD difference_1(l_hardwareInterface) CLASS LinuxHardware
        RETURN StdUtil_jcls():getInstance_0():f_NULL_TABLE

    
METHOD isNextHardware_1(l_nextLine) CLASS LinuxHardware
   LOCAL l_index
        IF ( l_nextLine != NIL )
            l_index := l_nextLine:indexOf_1( e"Bus" )
            IF ( ( l_index >= 0 ) .AND. ( l_index < 4 ) )
                RETURN .T.
            ENDIF
        ENDIF
        RETURN .F.



