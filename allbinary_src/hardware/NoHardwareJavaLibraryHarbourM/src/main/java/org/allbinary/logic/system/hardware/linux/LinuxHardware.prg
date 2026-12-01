// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.linux
#include "hbclass.ch"

CREATE CLASS LinuxHardware INHERIT JObject
   METHOD initFields_LinuxHardware()
   METHOD jifaces()
   METHOD jinit_LinuxHardware_0()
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
   RETURN Self

METHOD jifaces() CLASS LinuxHardware
   RETURN " HardwareInterface " + ::JObject:jifaces()

    
METHOD jinit_LinuxHardware_0() CLASS LinuxHardware
   ::JObject:jinit_JObject_0()
   ::initFields_LinuxHardware()
   RETURN Self

    
METHOD getMultimedia_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getBridge_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getCpu_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getEthernet_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getFireWire_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getHardDriveController_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getHardDrive_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getMachineAccessControlAddress_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getMonitor_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getUsb_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getVideo_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getComponent_1(l_index) CLASS LinuxHardware
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD toString_0() CLASS LinuxHardware
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD compareTo_1(l_hardwareInterface) CLASS LinuxHardware
        RETURN .T.

    
METHOD difference_1(l_hardwareInterface) CLASS LinuxHardware
        RETURN StdUtil_jcls():getInstance_0():f_NULL_TABLE

    
METHOD isNextHardware_1(l_nextLine) CLASS LinuxHardware
        RETURN .F.



