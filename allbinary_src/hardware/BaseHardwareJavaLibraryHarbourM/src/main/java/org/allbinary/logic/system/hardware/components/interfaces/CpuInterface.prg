// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS CpuInterface INHERIT JObject
   METHOD jinit_CpuInterface_0()
   METHOD getProcessor_0()
   METHOD getVendorId_0()
   METHOD getCpuFamily_0()
   METHOD getModel_0()
   METHOD getModelName_0()
   METHOD getStepping_0()
   METHOD getCpuSpeed_0()
   METHOD getCacheSize_0()
   METHOD compareTo_1(l_cpuInterface)
ENDCLASS

CREATE CLASS CpuInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CpuInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CpuInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CpuInterface_jstatics
   RETURN Self

METHOD jinit_CpuInterface_0() CLASS CpuInterface
   RETURN Self

    
METHOD getProcessor_0() CLASS CpuInterface
   Break( JR_AbstractMethod( "getProcessor" ) )
   RETURN NIL

    
METHOD getVendorId_0() CLASS CpuInterface
   Break( JR_AbstractMethod( "getVendorId" ) )
   RETURN NIL

    
METHOD getCpuFamily_0() CLASS CpuInterface
   Break( JR_AbstractMethod( "getCpuFamily" ) )
   RETURN NIL

    
METHOD getModel_0() CLASS CpuInterface
   Break( JR_AbstractMethod( "getModel" ) )
   RETURN NIL

    
METHOD getModelName_0() CLASS CpuInterface
   Break( JR_AbstractMethod( "getModelName" ) )
   RETURN NIL

    
METHOD getStepping_0() CLASS CpuInterface
   Break( JR_AbstractMethod( "getStepping" ) )
   RETURN NIL

    
METHOD getCpuSpeed_0() CLASS CpuInterface
   Break( JR_AbstractMethod( "getCpuSpeed" ) )
   RETURN NIL

    
METHOD getCacheSize_0() CLASS CpuInterface
   Break( JR_AbstractMethod( "getCacheSize" ) )
   RETURN NIL

    
METHOD compareTo_1(l_cpuInterface) CLASS CpuInterface
   Break( JR_AbstractMethod( "compareTo" ) )
   RETURN NIL



