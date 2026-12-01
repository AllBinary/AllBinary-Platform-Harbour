// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components
#include "hbclass.ch"

CREATE CLASS ComponentFactory INHERIT JObject
   VAR f_VGA
   VAR f_IDE
   VAR f_SCSI
   VAR f_BRIDGE
   VAR f_ETHERNET
   VAR f_USB
   VAR f_MULTIMEDIA
   VAR f_PCI
   VAR f_RAID
   VAR f_SMBUS
   VAR f_PIC
   VAR f_Class
   VAR f_UNKNOWN
   METHOD initFields_ComponentFactory()
   METHOD jinit_ComponentFactory_0()
ENDCLASS

CREATE CLASS ComponentFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ComponentFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ComponentFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ComponentFactory_jstatics
    ::f_instance := ComponentFactory():jinit_ComponentFactory_0()
   RETURN Self

METHOD initFields_ComponentFactory() CLASS ComponentFactory
   ComponentFactory_jcls()
    ::f_VGA := Component():jinit_Component_1( e"VGA" )
    ::f_IDE := Component():jinit_Component_1( e"IDE" )
    ::f_SCSI := Component():jinit_Component_1( e"SCSI" )
    ::f_BRIDGE := Component():jinit_Component_1( e"bridge" )
    ::f_ETHERNET := Component():jinit_Component_1( e"Ethernet" )
    ::f_USB := Component():jinit_Component_1( e"USB" )
    ::f_MULTIMEDIA := Component():jinit_Component_1( e"Multimedia" )
    ::f_PCI := Component():jinit_Component_1( e"PCI" )
    ::f_RAID := Component():jinit_Component_1( e"RAID" )
    ::f_SMBUS := Component():jinit_Component_1( e"SMBus" )
    ::f_PIC := Component():jinit_Component_1( e"PIC" )
    ::f_Class := Component():jinit_Component_1( e"Class" )
    ::f_UNKNOWN := Component():jinit_Component_1( CommonStrings_jcls():getInstance_0():f_UNKNOWN )
   RETURN Self

METHOD jinit_ComponentFactory_0() CLASS ComponentFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ComponentFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ComponentFactory_jstatics
        RETURN ComponentFactory_jcls():f_instance



