// Generated Code Do Not Modify
// package org.allbinary.business.backup
#include "hbclass.ch"

CREATE CLASS BlisketBackupFactory INHERIT JObject
   VAR f_logUtil
   VAR f_stringUtil
   VAR f_commonStrings
   VAR f_directory
   METHOD initFields_BlisketBackupFactory()
   METHOD jinit_BlisketBackupFactory_0()
   METHOD getFileBasicArrayList_1(l_pathString)
   METHOD backup_0()
   METHOD backupViews_0()
   METHOD backupResources_0()
   METHOD backupJsps_0()
   METHOD backup_2(l_fileBasicArrayList, l_zipFile)
ENDCLASS

CREATE CLASS BlisketBackupFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BlisketBackupFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BlisketBackupFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BlisketBackupFactory_jstatics
    ::f_instance := BlisketBackupFactory():jinit_BlisketBackupFactory_0()
   RETURN Self

METHOD initFields_BlisketBackupFactory() CLASS BlisketBackupFactory
   BlisketBackupFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_directory := JDirectory_jcls():getInstance_0()
   RETURN Self

METHOD jinit_BlisketBackupFactory_0() CLASS BlisketBackupFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BlisketBackupFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BlisketBackupFactory_jstatics
        RETURN BlisketBackupFactory_jcls():f_instance

    
METHOD getFileBasicArrayList_1(l_pathString) CLASS BlisketBackupFactory
   LOCAL l_path, l_file
        l_path := AbPath():jinit_AbPath_2( l_pathString, Self:f_stringUtil:f_EMPTY_STRING )
        l_file := AbFile_jcls():createAbFileFromAbPath_1( l_path )
        RETURN Self:f_directory:search_2( l_file, .T. )

    
METHOD backup_0() CLASS BlisketBackupFactory
   LOCAL l_stringBuffer, l_backupPath, l_path, l_fileBasicArrayList, jvcN74358, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"backup()" )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
            l_stringBuffer:append_1( PATH_GLOBALS_jcls():getInstance_0():f_BACKUP_PATH )
            l_backupPath := l_stringBuffer:toString_0()
            l_path := AbPath():jinit_AbPath_2( l_backupPath, Self:f_stringUtil:f_EMPTY_STRING )
            l_fileBasicArrayList := ::getFileBasicArrayList_1( l_backupPath )
            ::backup_2( l_fileBasicArrayList, ( l_path:toFileSystemString_0() + e"backup.zip" ) )
        RECOVER USING jvcN74358
            IF ValType( jvcN74358 ) != "C"
                jvcN74358 := JR_Caught( jvcN74358 )
                IF JR_InstanceOf( jvcN74358, "Exception" )
                l_e := jvcN74358
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
                ELSE
                    Break( jvcN74358 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD backupViews_0() CLASS BlisketBackupFactory
   LOCAL l_stringBuffer, l_backupPath, l_path, l_fileBasicArrayList, l_storeFrontsEntity, l_storeFrontNamesBasicArrayList, l_size, l_nextStore, l_viewsPath, l_index, jvforN75451, jvcN74875, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"backupViews()" )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
            l_stringBuffer:append_1( PATH_GLOBALS_jcls():getInstance_0():f_BACKUP_PATH )
            l_backupPath := l_stringBuffer:toString_0()
            l_path := AbPath():jinit_AbPath_2( l_backupPath, Self:f_stringUtil:f_EMPTY_STRING )
            l_fileBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_storeFrontsEntity := StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0()
            l_storeFrontNamesBasicArrayList := l_storeFrontsEntity:getStoreFrontNames_0()
            l_size := l_storeFrontNamesBasicArrayList:size_0()
            l_nextStore := NIL
            l_viewsPath := NIL
            l_index := 0
            jvforN75451 := .T.
            DO WHILE IIF( jvforN75451, ( jvforN75451 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_nextStore := l_storeFrontNamesBasicArrayList:get_1( l_index )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
                l_stringBuffer:append_1( PATH_GLOBALS_jcls():getInstance_0():f_VIEWS_PATH )
                l_stringBuffer:append_1( l_nextStore )
                l_viewsPath := l_stringBuffer:toString_0()
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( e"Backup Store Views: " )
                l_stringBuffer:append_1( l_nextStore )
                l_stringBuffer:append_1( e" from: " )
                l_stringBuffer:append_1( l_viewsPath )
                PreLogUtil_jcls():put_3( l_stringBuffer:toString_0(), Self, e"backupViews()" )
                l_fileBasicArrayList:addAllList_1( ::getFileBasicArrayList_1( l_viewsPath ) )
            ENDDO
            ::backup_2( l_fileBasicArrayList, ( l_path:toFileSystemString_0() + e"backupViews.zip" ) )
        RECOVER USING jvcN74875
            IF ValType( jvcN74875 ) != "C"
                jvcN74875 := JR_Caught( jvcN74875 )
                IF JR_InstanceOf( jvcN74875, "Exception" )
                l_e := jvcN74875
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backupViews()", l_e )
                ELSE
                    Break( jvcN74875 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD backupResources_0() CLASS BlisketBackupFactory
   LOCAL l_stringBuffer, l_backupPath, l_path, l_fileBasicArrayList, l_storeFrontsEntity, l_storeFrontNamesBasicArrayList, l_size, l_nextStore, l_storeFrontInterface, l_resourcesPath, l_index, jvforN76802, jvcN76199, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"backupResources()" )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
            l_stringBuffer:append_1( PATH_GLOBALS_jcls():getInstance_0():f_BACKUP_PATH )
            l_backupPath := l_stringBuffer:toString_0()
            l_path := AbPath():jinit_AbPath_2( l_backupPath, Self:f_stringUtil:f_EMPTY_STRING )
            l_fileBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_storeFrontsEntity := StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0()
            l_storeFrontNamesBasicArrayList := l_storeFrontsEntity:getStoreFrontNames_0()
            l_size := l_storeFrontNamesBasicArrayList:size_0()
            l_nextStore := NIL
            l_storeFrontInterface := NIL
            l_resourcesPath := NIL
            l_index := 0
            jvforN76802 := .T.
            DO WHILE IIF( jvforN76802, ( jvforN76802 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_nextStore := l_storeFrontNamesBasicArrayList:get_1( l_index )
                l_storeFrontInterface := l_storeFrontsEntity:getStoreFrontInterface_1( l_nextStore )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
                l_stringBuffer:append_1( l_storeFrontInterface:getCurrentHostNamePath_0() )
                l_stringBuffer:append_1( l_storeFrontInterface:getCategoryPath_0() )
                l_resourcesPath := l_stringBuffer:toString_0()
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( e"Backup Store Resrouces: " )
                l_stringBuffer:append_1( l_nextStore )
                l_stringBuffer:append_1( e" from: " )
                l_stringBuffer:append_1( l_resourcesPath )
                PreLogUtil_jcls():put_3( l_stringBuffer:toString_0(), Self, e"backupResources()" )
                l_fileBasicArrayList:addAllList_1( ::getFileBasicArrayList_1( l_resourcesPath ) )
            ENDDO
            ::backup_2( l_fileBasicArrayList, ( l_path:toFileSystemString_0() + e"backupResources.zip" ) )
        RECOVER USING jvcN76199
            IF ValType( jvcN76199 ) != "C"
                jvcN76199 := JR_Caught( jvcN76199 )
                IF JR_InstanceOf( jvcN76199, "Exception" )
                l_e := jvcN76199
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backupResources()", l_e )
                ELSE
                    Break( jvcN76199 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD backupJsps_0() CLASS BlisketBackupFactory
   LOCAL l_stringBuffer, l_backupPath, l_path, l_fileBasicArrayList, l_storeFrontsEntity, l_storeFrontNamesBasicArrayList, l_size, l_nextStore, l_index, jvforN78143, jvcN77594, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"backupJsps()" )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
            l_stringBuffer:append_1( PATH_GLOBALS_jcls():getInstance_0():f_BACKUP_PATH )
            l_backupPath := l_stringBuffer:toString_0()
            l_path := AbPath():jinit_AbPath_2( l_backupPath, Self:f_stringUtil:f_EMPTY_STRING )
            l_fileBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
            l_storeFrontsEntity := StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0()
            l_storeFrontNamesBasicArrayList := l_storeFrontsEntity:getStoreFrontNames_0()
            l_size := l_storeFrontNamesBasicArrayList:size_0()
            l_nextStore := NIL
            l_index := 0
            jvforN78143 := .T.
            DO WHILE IIF( jvforN78143, ( jvforN78143 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_nextStore := l_storeFrontNamesBasicArrayList:get_1( l_index )
                PreLogUtil_jcls():put_3( ( e"Backup Store Jsps: " + l_nextStore ), Self, e"backupJsps()" )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
                l_stringBuffer:append_1( l_nextStore )
                l_fileBasicArrayList:addAllList_1( ::getFileBasicArrayList_1( l_stringBuffer:toString_0() ) )
            ENDDO
            ::backup_2( l_fileBasicArrayList, ( l_path:toFileSystemString_0() + e"backupJsps.zip" ) )
        RECOVER USING jvcN77594
            IF ValType( jvcN77594 ) != "C"
                jvcN77594 := JR_Caught( jvcN77594 )
                IF JR_InstanceOf( jvcN77594, "Exception" )
                l_e := jvcN77594
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backupJsps()", l_e )
                ELSE
                    Break( jvcN77594 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD backup_2(l_fileBasicArrayList, l_zipFile) CLASS BlisketBackupFactory
   LOCAL l_stringBuffer, jvcN78661, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( e"ZipFile: " )
            l_stringBuffer:append_1( l_zipFile )
            l_stringBuffer:append_1( e" BasicArrayList: " )
            l_stringBuffer:appendint_1( l_fileBasicArrayList:size_0() )
            PreLogUtil_jcls():put_3( ( e"Creating Backup Zip File: " + l_stringBuffer:toString_0() ), Self, e"backup()" )
            ZipFileUtil_jcls():getInstance_0():create_2( l_zipFile, l_fileBasicArrayList )
            Self:f_logUtil:putF_3( e"Created Backup Zip File", Self, e"backup()" )
        RECOVER USING jvcN78661
            IF ValType( jvcN78661 ) != "C"
                jvcN78661 := JR_Caught( jvcN78661 )
                IF JR_InstanceOf( jvcN78661, "Exception" )
                l_e := jvcN78661
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
                ELSE
                    Break( jvcN78661 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



