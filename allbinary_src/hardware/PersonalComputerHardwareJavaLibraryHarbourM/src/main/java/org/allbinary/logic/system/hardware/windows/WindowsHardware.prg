// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.windows
#include "hbclass.ch"

CREATE CLASS WindowsHardware INHERIT JObject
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
   VAR f_componentFactory
   METHOD initFields_WindowsHardware()
   METHOD jifaces()
   METHOD jinit_WindowsHardware_0()
   METHOD getComponentType_1(l_component)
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
ENDCLASS

CREATE CLASS WindowsHardware_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WindowsHardware_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WindowsHardware_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WindowsHardware_jstatics
   RETURN Self

METHOD initFields_WindowsHardware() CLASS WindowsHardware
   WindowsHardware_jcls()
    ::f_NAME := e"Windows Hardware Profile"
    ::f_MINHARDWARE := 0
    ::f_componentFactory := ComponentFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS WindowsHardware
   RETURN " HardwareInterface " + ::JObject:jifaces()

    
METHOD jinit_WindowsHardware_0() CLASS WindowsHardware
   LOCAL jvcN69597, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_WindowsHardware()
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
            IF ( Self:f_componentInterfaceVector:size_0() < Self:f_MINHARDWARE )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Enough Data For A Valid License On Windows" ) ) )
            ENDIF
        RECOVER USING jvcN69597
            IF ValType( jvcN69597 ) != "C"
                jvcN69597 := JR_Caught( jvcN69597 )
                IF JR_InstanceOf( jvcN69597, "Exception" )
                l_e := jvcN69597
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69597 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD getComponentType_1(l_component) CLASS WindowsHardware
        IF ( l_component:indexOf_1( Self:f_componentFactory:f_ETHERNET:toString_0() ) >= 0 )
            RETURN Self:f_componentFactory:f_ETHERNET:toString_0()
        ELSEIF ( l_component:indexOf_1( Self:f_componentFactory:f_BRIDGE:toString_0() ) >= 0 )
            RETURN Self:f_componentFactory:f_BRIDGE:toString_0()
        ELSEIF ( l_component:indexOf_1( Self:f_componentFactory:f_IDE:toString_0() ) >= 0 )
            RETURN Self:f_componentFactory:f_IDE:toString_0()
        ELSEIF ( l_component:indexOf_1( Self:f_componentFactory:f_MULTIMEDIA:toString_0() ) >= 0 )
            RETURN Self:f_componentFactory:f_MULTIMEDIA:toString_0()
        ELSEIF ( l_component:indexOf_1( Self:f_componentFactory:f_SCSI:toString_0() ) >= 0 )
            RETURN Self:f_componentFactory:f_SCSI:toString_0()
        ELSEIF ( l_component:indexOf_1( Self:f_componentFactory:f_USB:toString_0() ) >= 0 )
            RETURN Self:f_componentFactory:f_USB:toString_0()
        ELSEIF ( l_component:indexOf_1( Self:f_componentFactory:f_VGA:toString_0() ) >= 0 )
            RETURN Self:f_componentFactory:f_VGA:toString_0()
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD getMultimedia_1(l_index) CLASS WindowsHardware
        RETURN Self:f_multimediaInterfaceVector:get_1( l_index )

    
METHOD getBridge_1(l_index) CLASS WindowsHardware
        RETURN Self:f_bridgeInterfaceVector:get_1( l_index )

    
METHOD getCpu_1(l_index) CLASS WindowsHardware
        RETURN Self:f_cpuInterfaceVector:get_1( l_index )

    
METHOD getEthernet_1(l_index) CLASS WindowsHardware
        RETURN Self:f_ethernetInterfaceVector:get_1( l_index )

    
METHOD getFireWire_1(l_index) CLASS WindowsHardware
        RETURN Self:f_fireWireInterfaceVector:get_1( l_index )

    
METHOD getHardDriveController_1(l_index) CLASS WindowsHardware
        RETURN Self:f_hardDriveControllerInterfaceVector:get_1( l_index )

    
METHOD getHardDrive_1(l_index) CLASS WindowsHardware
        RETURN Self:f_hardDriveInterfaceVector:get_1( l_index )

    
METHOD getMachineAccessControlAddress_1(l_index) CLASS WindowsHardware
        RETURN Self:f_macInterfaceVector:get_1( l_index )

    
METHOD getMonitor_1(l_index) CLASS WindowsHardware
        RETURN Self:f_monitorInterfaceVector:get_1( l_index )

    
METHOD getUsb_1(l_index) CLASS WindowsHardware
        RETURN Self:f_usbInterfaceVector:get_1( l_index )

    
METHOD getVideo_1(l_index) CLASS WindowsHardware
        RETURN Self:f_videoInterfaceVector:get_1( l_index )

    
METHOD getComponent_1(l_index) CLASS WindowsHardware
        RETURN Self:f_componentInterfaceVector:get_1( l_index )

    
METHOD toString_0() CLASS WindowsHardware
   LOCAL l_hardwareBuffer, l_size, l_index, jvforN72079, l_componentInterface
        l_hardwareBuffer := StringMaker():jinit_StringMaker_0()
        l_size := Self:f_componentInterfaceVector:size_0()
        l_index := 0
        jvforN72079 := .T.
        DO WHILE IIF( jvforN72079, ( jvforN72079 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_componentInterface := Self:f_componentInterfaceVector:get_1( l_index )
            l_hardwareBuffer:append_1( l_componentInterface:toString_0() )
            l_hardwareBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        ENDDO
        RETURN l_hardwareBuffer:toString_0()

    
METHOD compareTo_1(l_hardwareInterface) CLASS WindowsHardware
        RETURN .T.

    
METHOD difference_1(l_hardwareInterface) CLASS WindowsHardware
        RETURN StdUtil_jcls():getInstance_0():f_NULL_TABLE



