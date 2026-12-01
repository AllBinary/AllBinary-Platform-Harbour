// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me
#include "hbclass.ch"

CREATE CLASS MyFrame INHERIT JFrame
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_guiLog
   VAR f_xslHelper
   VAR f_JAVA_TEMPLATE
   VAR f_SAVEEXTENSION
   VAR f_JAVAEXTENSION
   VAR f_fileJDialog
   VAR f_rotateJDialog
   VAR f_animateJButton
   VAR f_autoDamageJMenuItem
   VAR f_autoExplodeJMenuItem
   VAR f_autoGrowJMenuItem
   VAR f_autoRotateGenerationJMenuItem
   VAR f_autoSheildMenuItem
   VAR f_autoShrinkJMenuItem
   VAR f_centerJMenuItem
   VAR f_copyJMenuItem1
   VAR f_exitJMenuItem
   VAR f_explodeAllJMenuItem
   VAR f_exportJMenuItem1
   VAR f_fileJMenu
   VAR f_frameJMenu
   VAR f_generateJMenu
   VAR f_insertAfterJMenuItem
   VAR f_insertBeforeJMenuItem
   VAR f_jButton1
   VAR f_jButton2
   VAR f_jButton3
   VAR f_jButton4
   VAR f_jButton41
   VAR f_jButton5
   VAR f_jMenu1
   VAR f_jMenuItem1
   VAR f_jPanel1
   VAR f_jTabbedPane
   VAR f_jToolBar1
   VAR f_mainJPanel
   VAR f_menuJMenuBar
   VAR f_newJMenuItem
   VAR f_nextFrameJMenuItem
   VAR f_objectJMenu
   VAR f_openJButton
   VAR f_openJMenuItem
   VAR f_playJButton
   VAR f_previousFrameJMenuItem
   VAR f_removeJMenuItem
   VAR f_saveAsJMenuItem
   VAR f_saveJButton
   VAR f_saveJMenuItem
   VAR f_statusJPanel
   VAR f_stopJjButton
   VAR f_viewJMenu
   VAR f_zoomInJMenuItem
   VAR f_zoomOutJMenuItem
   METHOD initFields_MyFrame()
   METHOD jifaces()
   METHOD jinit_MyFrame_0()
   METHOD initComponents_0()
   METHOD explodeAllJMenuItemMousePressed_1(l_evt)
   METHOD autoExplodeJMenuItemMousePressed_1(l_evt)
   METHOD stopJjButtonMousePressed_1(l_evt)
   METHOD playJButtonMousePressed_1(l_evt)
   METHOD autoRotateGenerationJMenuItemMousePressed_1(l_evt)
   METHOD zoomOutJMenuItemMousePressed_1(l_evt)
   METHOD zoomInJMenuItemMousePressed_1(l_evt)
   METHOD openJMenuItemActionPerformed_1(l_evt)
   METHOD exportJMenuItem1ActionPerformed_1(l_evt)
   METHOD saveJMenuItemMousePressed_1(l_evt)
   METHOD jTabbedPaneStateChanged_1(l_evt)
   METHOD frameJMenuActionPerformed_1(l_evt)
   METHOD exitJMenuItemActionPerformed_1(l_evt)
   METHOD newJMenuItemActionPerformed_1(l_evt)
   METHOD fileJMenuActionPerformed_1(l_evt)
   METHOD exitForm_1(l_evt)
   METHOD openJButtonActionPerformed_1(l_evt)
   METHOD jButton2ActionPerformed_1(l_evt)
   METHOD centerJMenuItemActionPerformed_1(l_evt)
   METHOD saveJButtonActionPerformed_1(l_evt)
   METHOD jButton1ActionPerformed_1(l_evt)
   METHOD jMenuItem1ActionPerformed_1(l_evt)
   METHOD onFiles_1(l_files)
   METHOD newGraphics_0()
   METHOD openGraphics_0()
   METHOD export_0()
   METHOD save_0()
   METHOD onHashMap_1(l_hashMap)
   METHOD getSelectedWorkArea_0()
   METHOD updateSelectedWorkArea_0()
   METHOD add_1(l_newCanvasInterface)
   METHOD keyPressed_1(l_keyEvent)
   METHOD keyReleased_1(l_keyEvent)
   METHOD keyTyped_1(l_keyEvent)
ENDCLASS

CREATE CLASS MyFrame_jstatics
   VAR f_MAXWORKAREAS INIT 10
   VAR f_numberOfWorkAreas INIT 0
   VAR f_PATH INIT e"G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"
   VAR f_SAVE_PATH
   VAR f_TEMPLATE_EXPORT_PATH
   VAR f_statusJLabel
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION MyFrame_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_jstatics
    ::f_SAVE_PATH := ( MyFrame_jcls():f_PATH + e"/save" )
    ::f_TEMPLATE_EXPORT_PATH := ( MyFrame_jcls():f_PATH + e"/templates/export" )
   RETURN Self

METHOD initFields_MyFrame() CLASS MyFrame
   MyFrame_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_guiLog := GuiLog_jcls():getInstance_0()
    ::f_xslHelper := XslHelper_jcls():getInstance_0()
    ::f_JAVA_TEMPLATE := e"svgExport.xsl"
    ::f_SAVEEXTENSION := e".gxml"
    ::f_JAVAEXTENSION := e".javax"
   RETURN Self

METHOD jifaces() CLASS MyFrame
   RETURN " FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener " + ::JFrame:jifaces()

    
METHOD jinit_MyFrame_0() CLASS MyFrame
   ::JFrame:jinit_JFrame_0()
   ::initFields_MyFrame()
        ::initComponents_0()
        ::setSize_1( Dimension():jinit_Dimension_2( 550, 400 ) )
        Self:f_mainJPanel:setSize_1( Dimension():jinit_Dimension_2( 550, 400 ) )
        Self:f_jTabbedPane:setSize_1( Dimension():jinit_Dimension_2( 550, 400 ) )
        Self:f_fileJDialog := FileJDialog():jinit_FileJDialog_0()
        Self:f_fileJDialog:addFinishedListener_1( Self )
        Self:f_rotateJDialog := RotateJDialog():jinit_RotateJDialog_2( Self, .F. )
   RETURN Self

    
METHOD initComponents_0() CLASS MyFrame
        ::f_jToolBar1 := JToolBar():jinit_JToolBar_0()
        Self:f_jButton2 := JButton():jinit_JButton_0()
        Self:f_saveJButton := JButton():jinit_JButton_0()
        Self:f_jButton1 := JButton():jinit_JButton_0()
        Self:f_openJButton := JButton():jinit_JButton_0()
        Self:f_jButton3 := JButton():jinit_JButton_0()
        Self:f_jButton4 := JButton():jinit_JButton_0()
        Self:f_jButton41 := JButton():jinit_JButton_0()
        Self:f_jButton5 := JButton():jinit_JButton_0()
        Self:f_animateJButton := JButton():jinit_JButton_0()
        Self:f_playJButton := JButton():jinit_JButton_0()
        Self:f_stopJjButton := JButton():jinit_JButton_0()
        Self:f_jPanel1 := JPanel():jinit_JPanel_0()
        Self:f_mainJPanel := JPanel():jinit_JPanel_0()
        Self:f_jTabbedPane := JTabbedPane():jinit_JTabbedPane_0()
        Self:f_statusJPanel := JPanel():jinit_JPanel_0()
        MyFrame_jcls():f_statusJLabel := JLabel():jinit_JLabel_0()
        Self:f_menuJMenuBar := JMenuBar():jinit_JMenuBar_0()
        Self:f_fileJMenu := JMenu():jinit_JMenu_0()
        Self:f_newJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_openJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_saveJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_saveAsJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_exportJMenuItem1 := JMenuItem():jinit_JMenuItem_0()
        Self:f_exitJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_viewJMenu := JMenu():jinit_JMenu_0()
        Self:f_zoomInJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_zoomOutJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_objectJMenu := JMenu():jinit_JMenu_0()
        Self:f_explodeAllJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_frameJMenu := JMenu():jinit_JMenu_0()
        Self:f_previousFrameJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_nextFrameJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_removeJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_copyJMenuItem1 := JMenuItem():jinit_JMenuItem_0()
        Self:f_insertAfterJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_insertBeforeJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_generateJMenu := JMenu():jinit_JMenu_0()
        Self:f_centerJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_autoDamageJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_autoExplodeJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_autoGrowJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_jMenuItem1 := JMenuItem():jinit_JMenuItem_0()
        Self:f_autoRotateGenerationJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_autoSheildMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_autoShrinkJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_jMenu1 := JMenu():jinit_JMenu_0()
        ::addWindowListener_1( MyFrame_MyFrame_Anon_initComponents_1():jinit_MyFrame_MyFrame_Anon_initC_45aaf6b157( Self ) )
        Self:f_jButton2:setText_1( e"New" )
        Self:f_jButton2:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_2():jinit_MyFrame_MyFrame_Anon_initC_45aaf6b518( Self ) )
        Self:f_jToolBar1:add_1( Self:f_jButton2 )
        Self:f_saveJButton:setText_1( e"Save" )
        Self:f_saveJButton:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_3():jinit_MyFrame_MyFrame_Anon_initC_45aaf6b8d9( Self ) )
        Self:f_jToolBar1:add_1( Self:f_saveJButton )
        Self:f_jButton1:setText_1( e"Export" )
        Self:f_jButton1:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_4():jinit_MyFrame_MyFrame_Anon_initC_45aaf6bc9a( Self ) )
        Self:f_jToolBar1:add_1( Self:f_jButton1 )
        Self:f_openJButton:setText_1( e"Open" )
        Self:f_openJButton:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_5():jinit_MyFrame_MyFrame_Anon_initC_45aaf6c05b( Self ) )
        Self:f_jToolBar1:add_1( Self:f_openJButton )
        Self:f_jButton3:setText_1( e"Copy" )
        Self:f_jToolBar1:add_1( Self:f_jButton3 )
        Self:f_jButton4:setText_1( e"Insert Before" )
        Self:f_jToolBar1:add_1( Self:f_jButton4 )
        Self:f_jButton41:setText_1( e"Insert After" )
        Self:f_jToolBar1:add_1( Self:f_jButton41 )
        Self:f_jButton5:setText_1( e"Delete" )
        Self:f_jToolBar1:add_1( Self:f_jButton5 )
        Self:f_animateJButton:setText_1( e"AnimateEdit" )
        Self:f_jToolBar1:add_1( Self:f_animateJButton )
        Self:f_playJButton:setText_1( e"Play" )
        Self:f_playJButton:addMouseListener_1( MyFrame_MyFrame_Anon_initComponents_6():jinit_MyFrame_MyFrame_Anon_initC_45aaf6c41c( Self ) )
        Self:f_jToolBar1:add_1( Self:f_playJButton )
        Self:f_stopJjButton:setText_1( e"Stop" )
        Self:f_stopJjButton:addMouseListener_1( MyFrame_MyFrame_Anon_initComponents_7():jinit_MyFrame_MyFrame_Anon_initC_45aaf6c7dd( Self ) )
        Self:f_jToolBar1:add_1( Self:f_stopJjButton )
        ::getContentPane_0():add_2( Self:f_jToolBar1, BorderLayout_jcls():f_NORTH )
        Self:f_jPanel1:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 0 ) )
        Self:f_mainJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 0 ) )
        Self:f_jTabbedPane:setMinimumSize_1( Dimension():jinit_Dimension_2( 550, 400 ) )
        Self:f_jTabbedPane:addChangeListener_1( MyFrame_MyFrame_Anon_initComponents_8():jinit_MyFrame_MyFrame_Anon_initC_45aaf6cb9e( Self ) )
        Self:f_mainJPanel:add_1( Self:f_jTabbedPane )
        Self:f_jPanel1:add_1( Self:f_mainJPanel )
        ::getContentPane_0():add_2( Self:f_jPanel1, BorderLayout_jcls():f_CENTER )
        Self:f_statusJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 0 ) )
        MyFrame_jcls():f_statusJLabel:setText_1( e"Status Bar" )
        Self:f_statusJPanel:add_1( MyFrame_jcls():f_statusJLabel )
        ::getContentPane_0():add_2( Self:f_statusJPanel, BorderLayout_jcls():f_SOUTH )
        Self:f_fileJMenu:setText_1( e"File" )
        Self:f_fileJMenu:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_9():jinit_MyFrame_MyFrame_Anon_initC_45aaf6cf5f( Self ) )
        Self:f_newJMenuItem:setText_1( e"New" )
        Self:f_newJMenuItem:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_10():jinit_MyFrame_MyFrame_Anon_initC_6fb3decedd( Self ) )
        Self:f_fileJMenu:add_1( Self:f_newJMenuItem )
        Self:f_openJMenuItem:setText_1( e"Open" )
        Self:f_openJMenuItem:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_11():jinit_MyFrame_MyFrame_Anon_initC_6fb3ded29e( Self ) )
        Self:f_fileJMenu:add_1( Self:f_openJMenuItem )
        Self:f_saveJMenuItem:setText_1( e"Save" )
        Self:f_saveJMenuItem:addMouseListener_1( MyFrame_MyFrame_Anon_initComponents_12():jinit_MyFrame_MyFrame_Anon_initC_6fb3ded65f( Self ) )
        Self:f_fileJMenu:add_1( Self:f_saveJMenuItem )
        Self:f_saveAsJMenuItem:setText_1( e"SaveAs" )
        Self:f_fileJMenu:add_1( Self:f_saveAsJMenuItem )
        Self:f_exportJMenuItem1:setText_1( e"Export" )
        Self:f_exportJMenuItem1:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_13():jinit_MyFrame_MyFrame_Anon_initC_6fb3deda20( Self ) )
        Self:f_fileJMenu:add_1( Self:f_exportJMenuItem1 )
        Self:f_exitJMenuItem:setText_1( e"Exit" )
        Self:f_exitJMenuItem:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_14():jinit_MyFrame_MyFrame_Anon_initC_6fb3dedde1( Self ) )
        Self:f_fileJMenu:add_1( Self:f_exitJMenuItem )
        Self:f_menuJMenuBar:add_1( Self:f_fileJMenu )
        Self:f_viewJMenu:setText_1( e"View" )
        Self:f_zoomInJMenuItem:setText_1( e"Zoom In" )
        Self:f_zoomInJMenuItem:addMouseListener_1( MyFrame_MyFrame_Anon_initComponents_15():jinit_MyFrame_MyFrame_Anon_initC_6fb3dee1a2( Self ) )
        Self:f_viewJMenu:add_1( Self:f_zoomInJMenuItem )
        Self:f_zoomOutJMenuItem:setText_1( e"Zoom Out" )
        Self:f_zoomOutJMenuItem:addMouseListener_1( MyFrame_MyFrame_Anon_initComponents_16():jinit_MyFrame_MyFrame_Anon_initC_6fb3dee563( Self ) )
        Self:f_viewJMenu:add_1( Self:f_zoomOutJMenuItem )
        Self:f_menuJMenuBar:add_1( Self:f_viewJMenu )
        Self:f_objectJMenu:setText_1( e"Objects" )
        Self:f_explodeAllJMenuItem:setText_1( e"Explode All" )
        Self:f_explodeAllJMenuItem:addMouseListener_1( MyFrame_MyFrame_Anon_initComponents_17():jinit_MyFrame_MyFrame_Anon_initC_6fb3dee924( Self ) )
        Self:f_objectJMenu:add_1( Self:f_explodeAllJMenuItem )
        Self:f_menuJMenuBar:add_1( Self:f_objectJMenu )
        Self:f_frameJMenu:setText_1( e"Frame" )
        Self:f_frameJMenu:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_18():jinit_MyFrame_MyFrame_Anon_initC_6fb3deece5( Self ) )
        Self:f_previousFrameJMenuItem:setText_1( e"Previous" )
        Self:f_frameJMenu:add_1( Self:f_previousFrameJMenuItem )
        Self:f_nextFrameJMenuItem:setText_1( CommonLabels_jcls():getInstance_0():f_NEXT )
        Self:f_frameJMenu:add_1( Self:f_nextFrameJMenuItem )
        Self:f_removeJMenuItem:setText_1( e"Remove" )
        Self:f_frameJMenu:add_1( Self:f_removeJMenuItem )
        Self:f_copyJMenuItem1:setText_1( e"Copy" )
        Self:f_frameJMenu:add_1( Self:f_copyJMenuItem1 )
        Self:f_insertAfterJMenuItem:setText_1( e"Ins After" )
        Self:f_frameJMenu:add_1( Self:f_insertAfterJMenuItem )
        Self:f_insertBeforeJMenuItem:setText_1( e"Ins Before" )
        Self:f_frameJMenu:add_1( Self:f_insertBeforeJMenuItem )
        Self:f_menuJMenuBar:add_1( Self:f_frameJMenu )
        Self:f_generateJMenu:setText_1( e"Generate" )
        Self:f_centerJMenuItem:setText_1( e"Center" )
        Self:f_centerJMenuItem:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_19():jinit_MyFrame_MyFrame_Anon_initC_6fb3def0a6( Self ) )
        Self:f_generateJMenu:add_1( Self:f_centerJMenuItem )
        Self:f_autoDamageJMenuItem:setText_1( e"Damage" )
        Self:f_generateJMenu:add_1( Self:f_autoDamageJMenuItem )
        Self:f_autoExplodeJMenuItem:setText_1( e"Explode" )
        Self:f_autoExplodeJMenuItem:addMouseListener_1( MyFrame_MyFrame_Anon_initComponents_20():jinit_MyFrame_MyFrame_Anon_initC_6fb3df433c( Self ) )
        Self:f_generateJMenu:add_1( Self:f_autoExplodeJMenuItem )
        Self:f_autoGrowJMenuItem:setText_1( e"Grow" )
        Self:f_generateJMenu:add_1( Self:f_autoGrowJMenuItem )
        Self:f_jMenuItem1:setText_1( e"Mirror" )
        Self:f_jMenuItem1:addActionListener_1( MyFrame_MyFrame_Anon_initComponents_21():jinit_MyFrame_MyFrame_Anon_initC_6fb3df46fd( Self ) )
        Self:f_generateJMenu:add_1( Self:f_jMenuItem1 )
        Self:f_autoRotateGenerationJMenuItem:setText_1( e"Rotate" )
        Self:f_autoRotateGenerationJMenuItem:addMouseListener_1( MyFrame_MyFrame_Anon_initComponents_22():jinit_MyFrame_MyFrame_Anon_initC_6fb3df4abe( Self ) )
        Self:f_generateJMenu:add_1( Self:f_autoRotateGenerationJMenuItem )
        Self:f_autoSheildMenuItem:setText_1( e"Shield" )
        Self:f_generateJMenu:add_1( Self:f_autoSheildMenuItem )
        Self:f_autoShrinkJMenuItem:setText_1( e"Shrink" )
        Self:f_generateJMenu:add_1( Self:f_autoShrinkJMenuItem )
        Self:f_menuJMenuBar:add_1( Self:f_generateJMenu )
        Self:f_jMenu1:setText_1( e"Help" )
        Self:f_menuJMenuBar:add_1( Self:f_jMenu1 )
        ::setJMenuBar_1( Self:f_menuJMenuBar )
        ::pack_0()
    RETURN NIL

    
METHOD explodeAllJMenuItemMousePressed_1(l_evt) CLASS MyFrame
   LOCAL jvcN88308, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            MyCanvasEventService_jcls():fire_1( MyCanvasEvent():jinit_MyCanvasEvent_1( MyCanvasEventSource():jinit_MyCanvasEventSource_2( MyCanvasEventService_jcls():f_EXPLODE, NIL ) ) )
        RECOVER USING jvcN88308
            IF ValType( jvcN88308 ) != "C"
                jvcN88308 := JR_Caught( jvcN88308 )
                IF JR_InstanceOf( jvcN88308, "Exception" )
                l_e := jvcN88308
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"explodeAllJMenuItemMousePressed", l_e )
                ELSE
                    Break( jvcN88308 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD autoExplodeJMenuItemMousePressed_1(l_evt) CLASS MyFrame
   LOCAL jvcN88562, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            MyCanvasEventService_jcls():fire_1( MyCanvasEvent():jinit_MyCanvasEvent_1( MyCanvasEventSource():jinit_MyCanvasEventSource_2( MyCanvasEventService_jcls():f_AUTOEXPLODE, NIL ) ) )
        RECOVER USING jvcN88562
            IF ValType( jvcN88562 ) != "C"
                jvcN88562 := JR_Caught( jvcN88562 )
                IF JR_InstanceOf( jvcN88562, "Exception" )
                l_e := jvcN88562
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"autoExplodeJMenuItemMousePressed", l_e )
                ELSE
                    Break( jvcN88562 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD stopJjButtonMousePressed_1(l_evt) CLASS MyFrame
        ::getSelectedWorkArea_0():stop_0()
    RETURN NIL

    
METHOD playJButtonMousePressed_1(l_evt) CLASS MyFrame
        ::getSelectedWorkArea_0():play_0()
    RETURN NIL

    
METHOD autoRotateGenerationJMenuItemMousePressed_1(l_evt) CLASS MyFrame
        Self:f_rotateJDialog:setVisible_1( .T. )
    RETURN NIL

    
METHOD zoomOutJMenuItemMousePressed_1(l_evt) CLASS MyFrame
        ::getSelectedWorkArea_0():changeZoom_1( JR_I32( - ( 1 ) ) )
    RETURN NIL

    
METHOD zoomInJMenuItemMousePressed_1(l_evt) CLASS MyFrame
        ::getSelectedWorkArea_0():changeZoom_1( 1 )
    RETURN NIL

    
METHOD openJMenuItemActionPerformed_1(l_evt) CLASS MyFrame
        ::openGraphics_0()
    RETURN NIL

    
METHOD exportJMenuItem1ActionPerformed_1(l_evt) CLASS MyFrame
        ::export_0()
    RETURN NIL

    
METHOD saveJMenuItemMousePressed_1(l_evt) CLASS MyFrame
        ::save_0()
    RETURN NIL

    
METHOD jTabbedPaneStateChanged_1(l_evt) CLASS MyFrame
        ::updateSelectedWorkArea_0()
    RETURN NIL

    
METHOD frameJMenuActionPerformed_1(l_evt) CLASS MyFrame
    RETURN NIL

    
METHOD exitJMenuItemActionPerformed_1(l_evt) CLASS MyFrame
        System_jcls():exit_1( 0 )
    RETURN NIL

    
METHOD newJMenuItemActionPerformed_1(l_evt) CLASS MyFrame
        ::newGraphics_0()
    RETURN NIL

    
METHOD fileJMenuActionPerformed_1(l_evt) CLASS MyFrame
    RETURN NIL

    
METHOD exitForm_1(l_evt) CLASS MyFrame
        System_jcls():exit_1( 0 )
    RETURN NIL

    
METHOD openJButtonActionPerformed_1(l_evt) CLASS MyFrame
        ::openGraphics_0()
    RETURN NIL

    
METHOD jButton2ActionPerformed_1(l_evt) CLASS MyFrame
        ::newGraphics_0()
    RETURN NIL

    
METHOD centerJMenuItemActionPerformed_1(l_evt) CLASS MyFrame
   LOCAL jvcN90146, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            MyCanvasEventService_jcls():fire_1( MyCanvasEvent():jinit_MyCanvasEvent_1( MyCanvasEventSource():jinit_MyCanvasEventSource_2( MyCanvasEventService_jcls():f_CENTER, NIL ) ) )
        RECOVER USING jvcN90146
            IF ValType( jvcN90146 ) != "C"
                jvcN90146 := JR_Caught( jvcN90146 )
                IF JR_InstanceOf( jvcN90146, "Exception" )
                l_e := jvcN90146
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"centerJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN90146 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD saveJButtonActionPerformed_1(l_evt) CLASS MyFrame
        ::save_0()
    RETURN NIL

    
METHOD jButton1ActionPerformed_1(l_evt) CLASS MyFrame
        ::export_0()
    RETURN NIL

    
METHOD jMenuItem1ActionPerformed_1(l_evt) CLASS MyFrame
   LOCAL jvcN90524, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::getSelectedWorkArea_0():autoMirror_0()
        RECOVER USING jvcN90524
            IF ValType( jvcN90524 ) != "C"
                jvcN90524 := JR_Caught( jvcN90524 )
                IF JR_InstanceOf( jvcN90524, "Exception" )
                l_e := jvcN90524
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"centerJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN90524 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onFiles_1(l_files) CLASS MyFrame
   LOCAL l_index, jvforN90761, l_document, l_workAreaJPanel, jvcN90703, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( ( e"Reading: " + JR_Str( l_files ) ), Self, e"onFiles" )
            l_index := 0
            jvforN90761 := .T.
            DO WHILE IIF( jvforN90761, ( jvforN90761 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_files ) ) )
                l_document := DomHelper_jcls():getInstance_0():createDocument_1( l_files[ l_index + 1 ] )
                l_workAreaJPanel := WorkAreaJPanel():jinit_WorkAreaJPanel_2( WorkAreaDom():jinit_WorkAreaDom_1( l_document ), ::getSize_0() )
                l_workAreaJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 1 ) )
                ::add_1( l_workAreaJPanel )
            ENDDO
            Self:f_fileJDialog:setVisible_1( .F. )
        RECOVER USING jvcN90703
            IF ValType( jvcN90703 ) != "C"
                jvcN90703 := JR_Caught( jvcN90703 )
                IF JR_InstanceOf( jvcN90703, "Exception" )
                l_e := jvcN90703
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onFiles", l_e )
                ELSE
                    Break( jvcN90703 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD newGraphics_0() CLASS MyFrame
   LOCAL l_newName, l_dim, l_newDialog, jvcN91256, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_newName := ( e"graphic" + JR_Str( MyFrame_jcls():f_numberOfWorkAreas ) )
            l_dim := ::getSize_0()
            l_newDialog := NewWorkAreaJDialog():jinit_NewWorkAreaJDialog_4( Self, .F., l_dim, l_newName )
        RECOVER USING jvcN91256
            IF ValType( jvcN91256 ) != "C"
                jvcN91256 := JR_Caught( jvcN91256 )
                IF JR_InstanceOf( jvcN91256, "Exception" )
                l_e := jvcN91256
            IF LOGGING_jcls():contains_1( LOGGING_jcls():f_MENUEVENT )
                Self:f_guiLog:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"newJMenuItemActionPerformed", l_e )
            ENDIF
                ELSE
                    Break( jvcN91256 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD openGraphics_0() CLASS MyFrame
   LOCAL jvcN91585, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Starting", Self, e"openImageJMenuItemActionPerformed" )
            Self:f_fileJDialog:setVisible_1( .T. )
        RECOVER USING jvcN91585
            IF ValType( jvcN91585 ) != "C"
                jvcN91585 := JR_Caught( jvcN91585 )
                IF JR_InstanceOf( jvcN91585, "Exception" )
                l_e := jvcN91585
            IF LOGGING_jcls():contains_1( LOGGING_jcls():f_MENUEVENT )
                Self:f_guiLog:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"open", l_e )
            ENDIF
                ELSE
                    Break( jvcN91585 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD export_0() CLASS MyFrame
   LOCAL l_workAreaJPanel, l_file, l_document, jvcN91826, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_workAreaJPanel := Self:f_jTabbedPane:getSelectedComponent_0()
            l_file := JFile():jinit_JFile_1( ( ( ( MyFrame_jcls():f_SAVE_PATH + e"/" ) + l_workAreaJPanel:getName_0() ) + Self:f_JAVAEXTENSION ) )
            l_document := l_workAreaJPanel:toDocument_0()
            Self:f_logUtil:putF_3( ( e"Export: " + DomHelper_jcls():getInstance_0():toString_1( l_document ) ), Self, e"exportJMenuItem1ActionPerformed" )
            Self:f_xslHelper:export_3( l_file, ( ( MyFrame_jcls():f_TEMPLATE_EXPORT_PATH + e"/" ) + Self:f_JAVA_TEMPLATE ), l_document )
        RECOVER USING jvcN91826
            IF ValType( jvcN91826 ) != "C"
                jvcN91826 := JR_Caught( jvcN91826 )
                IF JR_InstanceOf( jvcN91826, "Exception" )
                l_e := jvcN91826
            IF LOGGING_jcls():contains_1( LOGGING_jcls():f_MENUEVENT )
                Self:f_guiLog:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"export", l_e )
            ENDIF
                ELSE
                    Break( jvcN91826 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD save_0() CLASS MyFrame
   LOCAL l_workAreaJPanel, jvcN92360, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_workAreaJPanel := Self:f_jTabbedPane:getSelectedComponent_0()
            DomHelper_jcls():getInstance_0():save_2( JFile():jinit_JFile_1( ( ( ( MyFrame_jcls():f_SAVE_PATH + e"/" ) + l_workAreaJPanel:getName_0() ) + Self:f_SAVEEXTENSION ) ), l_workAreaJPanel:toDocument_0() )
        RECOVER USING jvcN92360
            IF ValType( jvcN92360 ) != "C"
                jvcN92360 := JR_Caught( jvcN92360 )
                IF JR_InstanceOf( jvcN92360, "Exception" )
                l_e := jvcN92360
            IF LOGGING_jcls():contains_1( LOGGING_jcls():f_MENUEVENT )
                Self:f_guiLog:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_SAVE, l_e )
            ENDIF
                ELSE
                    Break( jvcN92360 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onHashMap_1(l_hashMap) CLASS MyFrame
   LOCAL l_angleIncrementInteger, l_totalRotationInteger
        l_angleIncrementInteger := l_hashMap:get_1( Integer_jcls():valueOf_1( 0 ) )
        l_totalRotationInteger := l_hashMap:get_1( Integer_jcls():valueOf_1( 1 ) )
        ::getSelectedWorkArea_0():autoRotate_2( l_angleIncrementInteger:intValue_0(), l_totalRotationInteger:intValue_0() )
    RETURN NIL

    
METHOD getSelectedWorkArea_0() CLASS MyFrame
        RETURN Self:f_jTabbedPane:getSelectedComponent_0()

    
METHOD updateSelectedWorkArea_0() CLASS MyFrame
   LOCAL l_numberOfTabs, l_index, jvforN93111, l_workAreaJPanel
        l_numberOfTabs := Self:f_jTabbedPane:getTabCount_0()
        l_index := 0
        jvforN93111 := .T.
        DO WHILE IIF( jvforN93111, ( jvforN93111 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfTabs ) )
            l_workAreaJPanel := Self:f_jTabbedPane:getComponentAt_1( l_index )
            l_workAreaJPanel:deselect_0()
        ENDDO
        l_workAreaJPanel := Self:f_jTabbedPane:getSelectedComponent_0()
        IF ( l_workAreaJPanel != NIL )
            l_workAreaJPanel:select_0()
        ENDIF
    RETURN NIL

    
METHOD add_1(l_newCanvasInterface) CLASS MyFrame
   LOCAL l_animationThread, jvcN93405, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            MyFrame_jcls():f_numberOfWorkAreas++
            IF ( MyFrame_jcls():f_numberOfWorkAreas == MyFrame_jcls():f_MAXWORKAREAS )
                Break( JR_Throwable( Exception():jinit_Exception_0() ) )
            ENDIF
            Self:f_jTabbedPane:addTab_2( l_newCanvasInterface:getName_0(), l_newCanvasInterface )
            Self:f_jTabbedPane:setSelectedComponent_1( l_newCanvasInterface )
            l_animationThread := JThread():jinit_JThread_1( l_newCanvasInterface )
            l_animationThread:start_0()
            ::updateSelectedWorkArea_0()
        RECOVER USING jvcN93405
            IF ValType( jvcN93405 ) != "C"
                jvcN93405 := JR_Caught( jvcN93405 )
                IF JR_InstanceOf( jvcN93405, "Exception" )
                l_e := jvcN93405
            IF LOGGING_jcls():contains_1( LOGGING_jcls():f_GRAPHICSCREATION )
                Self:f_guiLog:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"addNewCanvas", l_e )
            ENDIF
                ELSE
                    Break( jvcN93405 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD keyPressed_1(l_keyEvent) CLASS MyFrame
        ::getSelectedWorkArea_0():keyPressed_1( l_keyEvent )
    RETURN NIL

    
METHOD keyReleased_1(l_keyEvent) CLASS MyFrame
    RETURN NIL

    
METHOD keyTyped_1(l_keyEvent) CLASS MyFrame
    RETURN NIL

    
METHOD main_1(l_args) CLASS MyFrame_jstatics
   LOCAL jvcN94062, l_e, l_logUtil
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            AngleFactory_jcls():getInstance_0()
            SmallIntegerSingletonFactory_jcls():getInstance_0():init_0()
            MyFrame():jinit_MyFrame_0():show_0()
        RECOVER USING jvcN94062
            IF ValType( jvcN94062 ) != "C"
                jvcN94062 := JR_Caught( jvcN94062 )
                IF JR_InstanceOf( jvcN94062, "Exception" )
                l_e := jvcN94062
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_logUtil:put_4( CommonStrings_jcls():getInstance_0():f_EXCEPTION, NIL, e"main", l_e )
                ELSE
                    Break( jvcN94062 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_1 INHERIT WindowAdapter
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__8c241b41fe METHOD jm1()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_45aaf6b157 METHOD jm2(l_jouter)
   METHOD windowClosing_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_1_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_1
   MyFrame_MyFrame_Anon_initComponents_1_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_1
            ::WindowAdapter:jinit_WindowAdapter_0(  )
            ::initFields_MyFrame_MyFrame_Anon__8c241b41fe()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD windowClosing_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_1
            ::f_jouter:exitForm_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_2 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__8c241b41ff METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_45aaf6b518 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_2_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_2
   MyFrame_MyFrame_Anon_initComponents_2_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_2
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_2
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__8c241b41ff()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_2
            ::f_jouter:jButton2ActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_3 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__8c241b4200 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_45aaf6b8d9 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_3_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_3_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_3
   MyFrame_MyFrame_Anon_initComponents_3_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_3
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_3
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__8c241b4200()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_3
            ::f_jouter:saveJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_4 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__8c241b4201 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_45aaf6bc9a METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_4_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_4_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_4_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_4_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_4
   MyFrame_MyFrame_Anon_initComponents_4_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_4
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_4
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__8c241b4201()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_4
            ::f_jouter:jButton1ActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_5 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__8c241b4202 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_45aaf6c05b METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_5_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_5_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_5_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_5_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_5
   MyFrame_MyFrame_Anon_initComponents_5_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_5
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_5
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__8c241b4202()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_5
            ::f_jouter:openJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_6 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__8c241b4203 METHOD jm1()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_45aaf6c41c METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_6_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_6_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_6_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_6_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_6
   MyFrame_MyFrame_Anon_initComponents_6_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_6
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_MyFrame_MyFrame_Anon__8c241b4203()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_6
            ::f_jouter:playJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_7 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__8c241b4204 METHOD jm1()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_45aaf6c7dd METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_7_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_7_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_7_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_7_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_7
   MyFrame_MyFrame_Anon_initComponents_7_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_7
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_MyFrame_MyFrame_Anon__8c241b4204()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_7
            ::f_jouter:stopJjButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_8 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__8c241b4205 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_45aaf6cb9e METHOD jm2(l_jouter)
   METHOD stateChanged_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_8_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_8_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_8_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_8_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_8
   MyFrame_MyFrame_Anon_initComponents_8_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_8
   RETURN " ChangeListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_8
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__8c241b4205()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD stateChanged_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_8
            ::f_jouter:jTabbedPaneStateChanged_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_9 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__8c241b4206 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_45aaf6cf5f METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_9_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_9_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_9_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_9_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_9
   MyFrame_MyFrame_Anon_initComponents_9_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_9
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_9
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__8c241b4206()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_9
            ::f_jouter:fileJMenuActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_10 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfdf2 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3decedd METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_10_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_10_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_10_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_10_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_10
   MyFrame_MyFrame_Anon_initComponents_10_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_10
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_10
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__f85f4cfdf2()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_10
            ::f_jouter:newJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_11 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfdf3 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3ded29e METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_11_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_11_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_11_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_11_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_11
   MyFrame_MyFrame_Anon_initComponents_11_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_11
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_11
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__f85f4cfdf3()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_11
            ::f_jouter:openJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_12 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfdf4 METHOD jm1()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3ded65f METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_12_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_12_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_12_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_12_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_12
   MyFrame_MyFrame_Anon_initComponents_12_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_12
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_MyFrame_MyFrame_Anon__f85f4cfdf4()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_12
            ::f_jouter:saveJMenuItemMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_13 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfdf5 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3deda20 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_13_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_13_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_13_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_13_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_13
   MyFrame_MyFrame_Anon_initComponents_13_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_13
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_13
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__f85f4cfdf5()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_13
            ::f_jouter:exportJMenuItem1ActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_14 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfdf6 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3dedde1 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_14_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_14_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_14_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_14_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_14
   MyFrame_MyFrame_Anon_initComponents_14_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_14
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_14
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__f85f4cfdf6()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_14
            ::f_jouter:exitJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_15 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfdf7 METHOD jm1()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3dee1a2 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_15_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_15_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_15_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_15_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_15
   MyFrame_MyFrame_Anon_initComponents_15_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_15
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_MyFrame_MyFrame_Anon__f85f4cfdf7()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_15
            ::f_jouter:zoomInJMenuItemMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_16 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfdf8 METHOD jm1()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3dee563 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_16_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_16_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_16_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_16_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_16
   MyFrame_MyFrame_Anon_initComponents_16_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_16
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_MyFrame_MyFrame_Anon__f85f4cfdf8()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_16
            ::f_jouter:zoomOutJMenuItemMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_17 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfdf9 METHOD jm1()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3dee924 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_17_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_17_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_17_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_17_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_17
   MyFrame_MyFrame_Anon_initComponents_17_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_17
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_MyFrame_MyFrame_Anon__f85f4cfdf9()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_17
            ::f_jouter:explodeAllJMenuItemMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_18 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfdfa METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3deece5 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_18_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_18_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_18_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_18_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_18
   MyFrame_MyFrame_Anon_initComponents_18_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_18
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_18
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__f85f4cfdfa()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_18
            ::f_jouter:frameJMenuActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_19 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfdfb METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3def0a6 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_19_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_19_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_19_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_19_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_19
   MyFrame_MyFrame_Anon_initComponents_19_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_19
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_19
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__f85f4cfdfb()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_19
            ::f_jouter:centerJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_20 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfe11 METHOD jm1()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3df433c METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_20_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_20_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_20_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_20_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_20
   MyFrame_MyFrame_Anon_initComponents_20_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_20
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_MyFrame_MyFrame_Anon__f85f4cfe11()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_20
            ::f_jouter:autoExplodeJMenuItemMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_21 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfe12 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3df46fd METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_21_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_21_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_21_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_21_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_21
   MyFrame_MyFrame_Anon_initComponents_21_jcls()
   RETURN Self

METHOD jifaces() CLASS MyFrame_MyFrame_Anon_initComponents_21
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_21
   ::JObject:jinit_JObject_0()
   ::initFields_MyFrame_MyFrame_Anon__f85f4cfe12()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_21
            ::f_jouter:jMenuItem1ActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS MyFrame_MyFrame_Anon_initComponents_22 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_MyFrame_MyFrame_Anon__f85f4cfe13 METHOD jm1()
   MESSAGE jinit_MyFrame_MyFrame_Anon_initC_6fb3df4abe METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS MyFrame_MyFrame_Anon_initComponents_22_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyFrame_MyFrame_Anon_initComponents_22_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFrame_MyFrame_Anon_initComponents_22_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFrame_MyFrame_Anon_initComponents_22_jstatics
   RETURN Self

METHOD jm1() CLASS MyFrame_MyFrame_Anon_initComponents_22
   MyFrame_MyFrame_Anon_initComponents_22_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS MyFrame_MyFrame_Anon_initComponents_22
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_MyFrame_MyFrame_Anon__f85f4cfe13()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS MyFrame_MyFrame_Anon_initComponents_22
            ::f_jouter:autoRotateGenerationJMenuItemMousePressed_1( l_evt )
        RETURN NIL



