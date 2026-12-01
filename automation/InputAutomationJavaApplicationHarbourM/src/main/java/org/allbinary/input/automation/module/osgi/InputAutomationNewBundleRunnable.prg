// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationNewBundleRunnable INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_inputAutomationBundleActivator
   VAR f_running INIT .F.
   VAR f_fileBasicArrayList
   MESSAGE initFields_InputAutomationNewBundleRunnable METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationNewBundleRunnable_1 METHOD jm2(l_inputAutomationBundleActivator)
   METHOD setThread_1(l_thread)
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD updateModules_0()
   METHOD getAllJarSymbolicNameHashMap_0()
   MESSAGE getJarModuleFileBasicArrayList_0 METHOD jm3()
   MESSAGE getInstalledJarSymbolicNameBasicArrayList_0 METHOD jm4()
   METHOD isInstalled_1(l_symbolicName)
   METHOD findNewModules_0()
   METHOD install_1(l_url)
   METHOD run_0()
ENDCLASS

CREATE CLASS InputAutomationNewBundleRunnable_jstatics
   VAR f_FILE INIT e"file:"
   VAR f_JAR_DIR_PROP INIT e"org.knopflerfish.gosg.jars"
   VAR f_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH INIT e"ia/auto"
   VAR f_MODULES_START_LEVEL INIT 8
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationNewBundleRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationNewBundleRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationNewBundleRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationNewBundleRunnable
   InputAutomationNewBundleRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InputAutomationNewBundleRunnable
   RETURN " RunnableInterface " + ::JObject:jifaces()

    
METHOD jm2(l_inputAutomationBundleActivator) CLASS InputAutomationNewBundleRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationNewBundleRunnable()
        Self:f_inputAutomationBundleActivator := l_inputAutomationBundleActivator
        Self:f_fileBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD setThread_1(l_thread) CLASS InputAutomationNewBundleRunnable
    RETURN NIL

    
METHOD isRunning_0() CLASS InputAutomationNewBundleRunnable
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS InputAutomationNewBundleRunnable
        Self:f_running := l_running
    RETURN NIL

    
METHOD updateModules_0() CLASS InputAutomationNewBundleRunnable
   LOCAL l_list, l_size, l_bundle, l_index, jvforN73655
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"updateModules" )
        l_list := ::findNewModules_0()
        l_size := l_list:size_0()
        l_bundle := NIL
        l_index := 0
        jvforN73655 := .T.
        DO WHILE IIF( jvforN73655, ( jvforN73655 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_bundle := ::install_1( l_list:get_1( l_index ) )
            IF ( l_bundle != NIL )
                l_bundle:start_1( InputAutomationNewBundleRunnable_jcls():f_MODULES_START_LEVEL )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD getAllJarSymbolicNameHashMap_0() CLASS InputAutomationNewBundleRunnable
   LOCAL l_hashMap, l_jarFileBasicArrayList, l_size, l_file, l_index, jvforN74184, l_fileInputStream, l_jarInputStream, l_manifest, l_symbolicName
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getAllJarSymbolicNameHashMap" )
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_jarFileBasicArrayList := ::getJarModuleFileBasicArrayList_0()
        Self:f_logUtil:putF_3( ( e"Jar Module Files: " + JR_Str( l_jarFileBasicArrayList ) ), Self, e"getAllJarSymbolicNameHashMap" )
        l_size := l_jarFileBasicArrayList:size_0()
        l_file := NIL
        l_index := 0
        jvforN74184 := .T.
        DO WHILE IIF( jvforN74184, ( jvforN74184 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_file := l_jarFileBasicArrayList:get_1( l_index )
            IF ( ! l_file:isDirectory_0() )
                l_fileInputStream := FileInputStream():jinit_FileInputStream_1( l_file )
                l_jarInputStream := JarInputStream():jinit_JarInputStream_1( l_fileInputStream )
                l_manifest := l_jarInputStream:getManifest_0()
                IF ( l_manifest == NIL )
                ELSE
                    l_symbolicName := l_manifest:getMainAttributes_0():getValue_1( Constants_jcls():f_BUNDLE_SYMBOLICNAME )
                    IF ( l_symbolicName != NIL )
                        l_hashMap:put_2( l_symbolicName, URL():jinit_URL_1( ( InputAutomationNewBundleRunnable_jcls():f_FILE + l_file:getAbsolutePath_0() ) ) )
                    ENDIF
                ENDIF
            ENDIF
        ENDDO
        RETURN l_hashMap

    
METHOD jm3() CLASS InputAutomationNewBundleRunnable
   LOCAL l_baseJarPath, l_jarFileFilter, l_path, l_file
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getJarModuleFileBasicArrayList" )
        l_baseJarPath := System_jcls():getProperty_1( InputAutomationNewBundleRunnable_jcls():f_JAR_DIR_PROP )
        IF l_baseJarPath:startsWith_1( InputAutomationNewBundleRunnable_jcls():f_FILE )
            l_baseJarPath := l_baseJarPath:substring_1( InputAutomationNewBundleRunnable_jcls():f_FILE:length_0() )
        ENDIF
        l_jarFileFilter := BasicFileFilterUtil_jcls():getInstance_1( e".jar" )
        l_path := ( l_baseJarPath + InputAutomationNewBundleRunnable_jcls():f_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH )
        Self:f_logUtil:putF_3( ( e"Path: " + l_path ), Self, e"getJarModuleFileBasicArrayList" )
        l_file := JFile():jinit_JFile_1( l_path )
        Self:f_logUtil:putF_3( ( ( ( e"File: " + l_file:getAbsolutePath_0() ) + e" isDirectory: " ) + JR_BoolString( l_file:isDirectory_0() ) ), Self, e"getJarModuleFileBasicArrayList" )
        RETURN SubDirectory_jcls():getInstance_0():search_2( l_jarFileFilter, FileWrapperUtil_jcls():wrapFile_1( l_file ) )

    
METHOD jm4() CLASS InputAutomationNewBundleRunnable
   LOCAL l_vector, l_bundleContext, l_bundleArray, l_index, jvforN75634, l_bundle
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getInstalledJarSymbolicNameBasicArrayList" )
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_bundleContext := InputAutomationBundleActivator_jcls():getBundleContext_0()
        l_bundleArray := l_bundleContext:getBundles_0()
        IF ( l_bundleArray != NIL )
            Self:f_logUtil:putF_3( ( e"bundleArray: " + JR_Str( Len( l_bundleArray ) ) ), Self, e"getInputAutomationModuleServices" )
            l_index := 0
            jvforN75634 := .T.
            DO WHILE IIF( jvforN75634, ( jvforN75634 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bundleArray ) ) )
                l_bundle := l_bundleArray[ l_index + 1 ]
                l_vector:add_1( l_bundle:getSymbolicName_0() )
            ENDDO
        ENDIF
        RETURN l_vector

    
METHOD isInstalled_1(l_symbolicName) CLASS InputAutomationNewBundleRunnable
   LOCAL l_list, l_size, l_nextSymbolicName, l_index, jvforN76047
        Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_START + l_symbolicName ), Self, e"isInstalled" )
        l_list := ::getInstalledJarSymbolicNameBasicArrayList_0()
        l_size := l_list:size_0()
        l_nextSymbolicName := NIL
        l_index := 0
        jvforN76047 := .T.
        DO WHILE IIF( jvforN76047, ( jvforN76047 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextSymbolicName := l_list:get_1( l_index )
            IF ( l_nextSymbolicName:compareTo_1( l_symbolicName ) == 0 )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD findNewModules_0() CLASS InputAutomationNewBundleRunnable
   LOCAL l_vector, l_hashMap, l_set, l_symbolicNameArray, l_size, l_index, jvforN76621, l_symbolicName
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"findNewModules" )
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_hashMap := ::getAllJarSymbolicNameHashMap_0()
        Self:f_logUtil:putF_3( ( e"All: " + JR_Str( l_hashMap ) ), Self, e"findNewModules" )
        l_set := l_hashMap:keySet_0()
        l_symbolicNameArray := l_set:toArray_0()
        l_size := Len( l_symbolicNameArray )
        l_index := 0
        jvforN76621 := .T.
        DO WHILE IIF( jvforN76621, ( jvforN76621 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_symbolicName := l_symbolicNameArray[ l_index + 1 ]
            IF ( ! ::isInstalled_1( l_symbolicName ) )
                l_vector:add_1( l_hashMap:get_1( l_symbolicName ) )
            ENDIF
        ENDDO
        RETURN l_vector

    
METHOD install_1(l_url) CLASS InputAutomationNewBundleRunnable
   LOCAL l_bundleContext
        Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_START + JR_Str( l_url ) ), Self, e"install" )
        l_bundleContext := InputAutomationBundleActivator_jcls():getBundleContext_0()
        RETURN l_bundleContext:installBundle_1( l_url:toString_0() )

    
METHOD run_0() CLASS InputAutomationNewBundleRunnable
   LOCAL l_timeHelper, jvcN77110, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            DO WHILE ::isRunning_0()
                l_timeHelper:setStartTimeTNT_0()
                Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_ELAPSED + JR_Str( l_timeHelper:getElapsedTNT_0() ) ), Self, Self:f_commonStrings:f_RUN )
                ::updateModules_0()
                EXIT
            ENDDO
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN77110
            IF ValType( jvcN77110 ) != "C"
                jvcN77110 := JR_Caught( jvcN77110 )
                IF JR_InstanceOf( jvcN77110, "Exception" )
                l_e := jvcN77110
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN77110 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



