// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS Cpu INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_CPUFILE
   VAR f_cpuHashMap
   METHOD initFields_Cpu()
   METHOD jifaces()
   METHOD jinit_Cpu_1(l_filePath)
   METHOD jinit_Cpu_0()
   METHOD init_1(l_filePath)
   METHOD init_2(l_lineNumberReader, l_filePath)
   METHOD getProcessor_0()
   METHOD getVendorId_0()
   METHOD getCpuFamily_0()
   METHOD getModel_0()
   METHOD getModelName_0()
   METHOD getStepping_0()
   METHOD getCpuSpeed_0()
   METHOD getCacheSize_0()
   METHOD compareTo_1_CpuInterface(l_cpuInterface)
   METHOD compareTo_1_HardwareComponentInterface(l_componentInterface)
   METHOD toString_0()
   METHOD compareTo_1(a1)
ENDCLASS

CREATE CLASS Cpu_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Cpu_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Cpu_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Cpu_jstatics
   RETURN Self

METHOD initFields_Cpu() CLASS Cpu
   Cpu_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_CPUFILE := e"/proc/cpuinfo"
   RETURN Self

METHOD jifaces() CLASS Cpu
   RETURN " CpuInterface HardwareComponentInterface " + ::JObject:jifaces()

    
METHOD jinit_Cpu_1(l_filePath) CLASS Cpu
   ::JObject:jinit_JObject_0()
   ::initFields_Cpu()
        ::init_1( l_filePath )
   RETURN Self

    
METHOD jinit_Cpu_0() CLASS Cpu
   ::JObject:jinit_JObject_0()
   ::initFields_Cpu()
        ::init_1( Self:f_CPUFILE )
   RETURN Self

    
METHOD init_1(l_filePath) CLASS Cpu
   LOCAL l_lineNumberReader, jvcN89126, l_e
        l_lineNumberReader := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::init_2( l_lineNumberReader, l_filePath )
        RECOVER USING jvcN89126
            IF ValType( jvcN89126 ) != "C"
                jvcN89126 := JR_Caught( jvcN89126 )
                IF JR_InstanceOf( jvcN89126, "Exception" )
                l_e := jvcN89126
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OS )
                Self:f_logUtil:put_4( StringMaker():jinit_StringMaker_0():append_1( e"Cpu Data: " ):append_1( ::toString_0() ):toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN89126 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD init_2(l_lineNumberReader, l_filePath) CLASS Cpu
   LOCAL l_fileReader, l_fileVector, l_file, l_nextLine, l_index, l_key, l_valueIndex, l_value, jvcN89446
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_fileReader := FileReader():jinit_FileReader_1( l_filePath )
            l_lineNumberReader := LineNumberReader():jinit_LineNumberReader_1( l_fileReader )
            Self:f_cpuHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            IF ( l_lineNumberReader == NIL )
                l_fileVector := SubDirectory_jcls():getInstance_0():search_2( l_filePath, AbFile_jcls():createAbFile_1( FilePathData_jcls():getInstance_0():f_PATH_START ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OS )
                    Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Cpu File BasicArrayList Size: " ):appendint_1( l_fileVector:size_0() ):toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
                ENDIF
                IF ( ! l_fileVector:isEmpty_0() )
                    l_file := l_fileVector:get_1( 0 )
                    l_lineNumberReader := LineNumberReader():jinit_LineNumberReader_1( FileReader():jinit_FileReader_1( l_file:getPath_0() ) )
                ENDIF
            ENDIF
            IF ( l_lineNumberReader != NIL )
                l_nextLine := l_lineNumberReader:readLine_0()
                DO WHILE ( l_nextLine != NIL )
                    l_index := l_nextLine:indexOf_1( JR_CharString( 58 ) )
                    IF ( l_index >= 0 )
                        l_key := l_nextLine:substring_2( 0, l_index )
                        l_valueIndex := JR_I32( l_index + 1 )
                        l_value := l_nextLine:substring_2( l_valueIndex, l_nextLine:length_0() )
                        IF ( l_key:indexOf_1( CpuInfo_jcls():f_PROCESSOR:toString_0() ) >= 0 )
                            Self:f_cpuHashMap:put_2( CpuInfo_jcls():f_PROCESSOR, l_value )
                        ENDIF
                        IF ( l_key:indexOf_1( CpuInfo_jcls():f_VENDORID:toString_0() ) >= 0 )
                            Self:f_cpuHashMap:put_2( CpuInfo_jcls():f_VENDORID, l_value )
                        ENDIF
                        IF ( l_key:indexOf_1( CpuInfo_jcls():f_CPUFAMILY:toString_0() ) >= 0 )
                            Self:f_cpuHashMap:put_2( CpuInfo_jcls():f_CPUFAMILY, l_value )
                        ENDIF
                        IF ( l_key:indexOf_1( CpuInfo_jcls():f_MODEL:toString_0() ) >= 0 )
                            Self:f_cpuHashMap:put_2( CpuInfo_jcls():f_MODEL, l_value )
                        ENDIF
                        IF ( l_key:indexOf_1( CpuInfo_jcls():f_MODELNAME:toString_0() ) >= 0 )
                            Self:f_cpuHashMap:put_2( CpuInfo_jcls():f_MODELNAME, l_value )
                        ENDIF
                        IF ( l_key:indexOf_1( CpuInfo_jcls():f_STEPPING:toString_0() ) >= 0 )
                            Self:f_cpuHashMap:put_2( CpuInfo_jcls():f_STEPPING, l_value )
                        ENDIF
                        IF ( l_key:indexOf_1( CpuInfo_jcls():f_CPUMHZ:toString_0() ) >= 0 )
                            Self:f_cpuHashMap:put_2( CpuInfo_jcls():f_CPUMHZ, l_value )
                        ENDIF
                        IF ( l_key:indexOf_1( CpuInfo_jcls():f_CACHESIZE:toString_0() ) >= 0 )
                            Self:f_cpuHashMap:put_2( CpuInfo_jcls():f_CACHESIZE, l_value )
                        ENDIF
                    ENDIF
                    l_nextLine := l_lineNumberReader:readLine_0()
                ENDDO
            ENDIF
        RECOVER USING jvcN89446
            IF ValType( jvcN89446 ) != "C"
                Break( jvcN89446 )
            ENDIF
        ALWAYS
            IF ( l_lineNumberReader != NIL )
                l_lineNumberReader:close_0()
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getProcessor_0() CLASS Cpu
        RETURN Self:f_cpuHashMap:get_1( CpuInfo_jcls():f_PROCESSOR )

    
METHOD getVendorId_0() CLASS Cpu
        RETURN Self:f_cpuHashMap:get_1( CpuInfo_jcls():f_VENDORID )

    
METHOD getCpuFamily_0() CLASS Cpu
        RETURN Self:f_cpuHashMap:get_1( CpuInfo_jcls():f_CPUFAMILY )

    
METHOD getModel_0() CLASS Cpu
        RETURN Self:f_cpuHashMap:get_1( CpuInfo_jcls():f_MODEL )

    
METHOD getModelName_0() CLASS Cpu
        RETURN Self:f_cpuHashMap:get_1( CpuInfo_jcls():f_MODELNAME )

    
METHOD getStepping_0() CLASS Cpu
        RETURN Self:f_cpuHashMap:get_1( CpuInfo_jcls():f_STEPPING )

    
METHOD getCpuSpeed_0() CLASS Cpu
        RETURN Self:f_cpuHashMap:get_1( CpuInfo_jcls():f_CPUMHZ )

    
METHOD getCacheSize_0() CLASS Cpu
        RETURN Self:f_cpuHashMap:get_1( CpuInfo_jcls():f_CACHESIZE )

    
METHOD compareTo_1_CpuInterface(l_cpuInterface) CLASS Cpu
        RETURN .T.

    
METHOD compareTo_1_HardwareComponentInterface(l_componentInterface) CLASS Cpu
        RETURN .T.

    
METHOD toString_0() CLASS Cpu
   LOCAL l_commonLabels, l_commonSeps, l_stringMaker
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_stringMaker:append_1( CpuInfo_jcls():f_PROCESSOR:toString_0() ):append_1( l_commonLabels:f_COLON_SEP ):append_1( ::getProcessor_0() )
        l_stringMaker:append_1( l_commonSeps:f_NEW_LINE )
        l_stringMaker:append_1( CpuInfo_jcls():f_VENDORID:toString_0() ):append_1( l_commonLabels:f_COLON_SEP ):append_1( ::getVendorId_0() )
        l_stringMaker:append_1( l_commonSeps:f_NEW_LINE )
        l_stringMaker:append_1( CpuInfo_jcls():f_CPUFAMILY:toString_0() ):append_1( l_commonLabels:f_COLON_SEP ):append_1( ::getCpuFamily_0() )
        l_stringMaker:append_1( l_commonSeps:f_NEW_LINE )
        l_stringMaker:append_1( CpuInfo_jcls():f_MODEL:toString_0() ):append_1( l_commonLabels:f_COLON_SEP ):append_1( ::getModel_0() )
        l_stringMaker:append_1( l_commonSeps:f_NEW_LINE )
        l_stringMaker:append_1( CpuInfo_jcls():f_MODELNAME:toString_0() ):append_1( l_commonLabels:f_COLON_SEP ):append_1( ::getModelName_0() )
        l_stringMaker:append_1( l_commonSeps:f_NEW_LINE )
        l_stringMaker:append_1( CpuInfo_jcls():f_STEPPING:toString_0() ):append_1( l_commonLabels:f_COLON_SEP ):append_1( ::getStepping_0() )
        l_stringMaker:append_1( l_commonSeps:f_NEW_LINE )
        l_stringMaker:append_1( CpuInfo_jcls():f_CPUMHZ:toString_0() ):append_1( l_commonLabels:f_COLON_SEP ):append_1( ::getCpuSpeed_0() )
        l_stringMaker:append_1( l_commonSeps:f_NEW_LINE )
        l_stringMaker:append_1( CpuInfo_jcls():f_CACHESIZE:toString_0() ):append_1( l_commonLabels:f_COLON_SEP ):append_1( ::getCacheSize_0() )
        RETURN l_stringMaker:toString_0()


METHOD compareTo_1(a1) CLASS Cpu
    IF JR_IsA(a1, "CpuInterface")
        RETURN ::compareTo_1_CpuInterface(a1)
    ENDIF
    IF JR_IsA(a1, "HardwareComponentInterface")
        RETURN ::compareTo_1_HardwareComponentInterface(a1)
    ENDIF
    RETURN ::compareTo_1_CpuInterface(a1)


