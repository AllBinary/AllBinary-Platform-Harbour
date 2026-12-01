// Generated Code Do Not Modify
// package org.allbinary.android.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonAndroidResources INHERIT Init
   MESSAGE initFields_TouchButtonAndroidResources METHOD jm1()
   METHOD jinit_TouchButtonAndroidResources_0()
   METHOD init_0()
ENDCLASS

CREATE CLASS TouchButtonAndroidResources_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonAndroidResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonAndroidResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonAndroidResources_jstatics
   RETURN Self

METHOD jm1() CLASS TouchButtonAndroidResources
   TouchButtonAndroidResources_jcls()
   RETURN Self

METHOD jinit_TouchButtonAndroidResources_0() CLASS TouchButtonAndroidResources
   ::Init:jinit_Init_0()
   ::initFields_TouchButtonAndroidResources()
   RETURN Self

    
METHOD init_0() CLASS TouchButtonAndroidResources
    RETURN NIL



