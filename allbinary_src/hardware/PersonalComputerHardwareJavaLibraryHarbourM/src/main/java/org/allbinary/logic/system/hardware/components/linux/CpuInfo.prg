// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS CpuInfo INHERIT JObject
   VAR f_name
   METHOD initFields_CpuInfo()
   METHOD jinit_CpuInfo_1(l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS CpuInfo_jstatics
   VAR f_PROCESSOR
   VAR f_VENDORID
   VAR f_CPUFAMILY
   VAR f_MODEL
   VAR f_MODELNAME
   VAR f_STEPPING
   VAR f_CPUMHZ
   VAR f_CACHESIZE
   VAR f_FDIVBUG
   VAR f_HLTBUG
   VAR f_F00FBUG
   VAR f_COMABUG
   VAR f_FPU
   VAR f_FPUEXCEPTION
   VAR f_CPUIDLEVEL
   VAR f_WP
   VAR f_FLAGS
   VAR f_BOGOMIPS
   METHOD jclinit()
ENDCLASS

FUNCTION CpuInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CpuInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CpuInfo_jstatics
    ::f_PROCESSOR := CpuInfo():jinit_CpuInfo_1( e"processor" )
    ::f_VENDORID := CpuInfo():jinit_CpuInfo_1( e"vendor_id" )
    ::f_CPUFAMILY := CpuInfo():jinit_CpuInfo_1( e"cpu family" )
    ::f_MODEL := CpuInfo():jinit_CpuInfo_1( e"model" )
    ::f_MODELNAME := CpuInfo():jinit_CpuInfo_1( e"model name" )
    ::f_STEPPING := CpuInfo():jinit_CpuInfo_1( e"stepping" )
    ::f_CPUMHZ := CpuInfo():jinit_CpuInfo_1( e"cpu MHz" )
    ::f_CACHESIZE := CpuInfo():jinit_CpuInfo_1( e"cache size" )
    ::f_FDIVBUG := CpuInfo():jinit_CpuInfo_1( e"fdiv_bug" )
    ::f_HLTBUG := CpuInfo():jinit_CpuInfo_1( e"hlt_bug" )
    ::f_F00FBUG := CpuInfo():jinit_CpuInfo_1( e"f00f_bug" )
    ::f_COMABUG := CpuInfo():jinit_CpuInfo_1( e"coma_bug" )
    ::f_FPU := CpuInfo():jinit_CpuInfo_1( e"fpu" )
    ::f_FPUEXCEPTION := CpuInfo():jinit_CpuInfo_1( e"fpu_exception" )
    ::f_CPUIDLEVEL := CpuInfo():jinit_CpuInfo_1( e"cache size" )
    ::f_WP := CpuInfo():jinit_CpuInfo_1( e"yes" )
    ::f_FLAGS := CpuInfo():jinit_CpuInfo_1( e"flags" )
    ::f_BOGOMIPS := CpuInfo():jinit_CpuInfo_1( e"bogomips" )
   RETURN Self

METHOD initFields_CpuInfo() CLASS CpuInfo
   CpuInfo_jcls()
   RETURN Self

    
METHOD jinit_CpuInfo_1(l_name) CLASS CpuInfo
   ::JObject:jinit_JObject_0()
   ::initFields_CpuInfo()
        Self:f_name := l_name
   RETURN Self

    
METHOD toString_0() CLASS CpuInfo
        RETURN Self:f_name



