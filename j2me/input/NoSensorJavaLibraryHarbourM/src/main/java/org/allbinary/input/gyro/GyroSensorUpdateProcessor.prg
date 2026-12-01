// Generated Code Do Not Modify
// package org.allbinary.input.gyro
#include "hbclass.ch"

CREATE CLASS GyroSensorUpdateProcessor INHERIT Processor
   METHOD initFields_GyroSensorUpdateProcessor()
   METHOD jinit_GyroSensorUpdateProcessor_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS GyroSensorUpdateProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GyroSensorUpdateProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GyroSensorUpdateProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GyroSensorUpdateProcessor_jstatics
   RETURN Self

METHOD initFields_GyroSensorUpdateProcessor() CLASS GyroSensorUpdateProcessor
   GyroSensorUpdateProcessor_jcls()
   RETURN Self

METHOD jinit_GyroSensorUpdateProcessor_0() CLASS GyroSensorUpdateProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_GyroSensorUpdateProcessor()
   RETURN Self

    
METHOD process_0() CLASS GyroSensorUpdateProcessor
    RETURN NIL



