// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.linux
#include "hbclass.ch"

CREATE CLASS PCComponentFactory INHERIT JObject
   VAR f_logUtil
   VAR f_componentFactory
   METHOD initFields_PCComponentFactory()
   METHOD jinit_PCComponentFactory_0()
   METHOD getInstance_2(l_component, l_componentData)
   METHOD getComponentType_1(l_component)
ENDCLASS

CREATE CLASS PCComponentFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PCComponentFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PCComponentFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PCComponentFactory_jstatics
    ::f_instance := PCComponentFactory():jinit_PCComponentFactory_0()
   RETURN Self

METHOD initFields_PCComponentFactory() CLASS PCComponentFactory
   PCComponentFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_componentFactory := ComponentFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS PCComponentFactory_jstatics
        RETURN PCComponentFactory_jcls():f_instance

    
METHOD jinit_PCComponentFactory_0() CLASS PCComponentFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PCComponentFactory()
   RETURN Self

    
METHOD getInstance_2(l_component, l_componentData) CLASS PCComponentFactory
   LOCAL jvrv, jvx := "", jvcN71388, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_component != NIL )
                IF ( l_component:compareTo_1( Self:f_componentFactory:f_ETHERNET:toString_0() ) == 0 )
                    jvrv := Ethernet():jinit_Ethernet_1( l_componentData )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSEIF ( l_component:compareTo_1( Self:f_componentFactory:f_BRIDGE:toString_0() ) == 0 )
                    jvrv := Bridge():jinit_Bridge_1( l_componentData )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSEIF ( l_component:compareTo_1( Self:f_componentFactory:f_IDE:toString_0() ) == 0 )
                    jvrv := HardDriveController():jinit_HardDriveController_1( l_componentData )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSEIF ( l_component:compareTo_1( Self:f_componentFactory:f_MULTIMEDIA:toString_0() ) == 0 )
                    jvrv := Media():jinit_Media_1( l_componentData )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSEIF ( l_component:compareTo_1( Self:f_componentFactory:f_SCSI:toString_0() ) == 0 )
                    jvrv := HardDriveController():jinit_HardDriveController_1( l_componentData )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSEIF ( l_component:compareTo_1( Self:f_componentFactory:f_USB:toString_0() ) == 0 )
                    jvrv := Usb():jinit_Usb_1( l_componentData )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSEIF ( l_component:compareTo_1( Self:f_componentFactory:f_VGA:toString_0() ) == 0 )
                    jvrv := Video():jinit_Video_1( l_componentData )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSEIF ( l_component:compareTo_1( Self:f_componentFactory:f_PCI:toString_0() ) == 0 )
                    jvrv := PCI():jinit_PCI_1( l_componentData )
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            jvrv := Unknown():jinit_Unknown_1( l_componentData )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71388
            IF ValType( jvcN71388 ) != "C"
                jvcN71388 := JR_Caught( jvcN71388 )
                IF JR_InstanceOf( jvcN71388, "Exception" )
                l_e := jvcN71388
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN Unknown():jinit_Unknown_1( l_commonStrings:f_EXCEPTION )
                ELSE
                    Break( jvcN71388 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getComponentType_1(l_component) CLASS PCComponentFactory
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
        ELSEIF ( l_component:compareTo_1( Self:f_componentFactory:f_PCI:toString_0() ) == 0 )
            RETURN Self:f_componentFactory:f_PCI:toString_0()
        ENDIF
        RETURN Self:f_componentFactory:f_UNKNOWN:toString_0()



