// Generated Code Do Not Modify
// package org.allbinary.logic.system.os
#include "hbclass.ch"

CREATE CLASS OperatingSystemInterface INHERIT JObject
   METHOD jinit_OperatingSystemInterface_0()
   METHOD getName_0()
   METHOD getVersion_0()
   METHOD getArch_0()
   METHOD getCharacterSet_0()
   METHOD isOverScan_0()
   METHOD getOverScanXPercent_0()
   METHOD getOverScanYPercent_0()
   METHOD isScalable_0()
   METHOD isAutoHide_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS OperatingSystemInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OperatingSystemInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OperatingSystemInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OperatingSystemInterface_jstatics
   RETURN Self

METHOD jinit_OperatingSystemInterface_0() CLASS OperatingSystemInterface
   RETURN Self

    
METHOD getName_0() CLASS OperatingSystemInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getVersion_0() CLASS OperatingSystemInterface
   Break( JR_AbstractMethod( "getVersion" ) )
   RETURN NIL

    
METHOD getArch_0() CLASS OperatingSystemInterface
   Break( JR_AbstractMethod( "getArch" ) )
   RETURN NIL

    
METHOD getCharacterSet_0() CLASS OperatingSystemInterface
   Break( JR_AbstractMethod( "getCharacterSet" ) )
   RETURN NIL

    
METHOD isOverScan_0() CLASS OperatingSystemInterface
   Break( JR_AbstractMethod( "isOverScan" ) )
   RETURN NIL

    
METHOD getOverScanXPercent_0() CLASS OperatingSystemInterface
   Break( JR_AbstractMethod( "getOverScanXPercent" ) )
   RETURN NIL

    
METHOD getOverScanYPercent_0() CLASS OperatingSystemInterface
   Break( JR_AbstractMethod( "getOverScanYPercent" ) )
   RETURN NIL

    
METHOD isScalable_0() CLASS OperatingSystemInterface
   Break( JR_AbstractMethod( "isScalable" ) )
   RETURN NIL

    
METHOD isAutoHide_0() CLASS OperatingSystemInterface
   Break( JR_AbstractMethod( "isAutoHide" ) )
   RETURN NIL

    
METHOD toString_0() CLASS OperatingSystemInterface
   Break( JR_AbstractMethod( "toString" ) )
   RETURN NIL



