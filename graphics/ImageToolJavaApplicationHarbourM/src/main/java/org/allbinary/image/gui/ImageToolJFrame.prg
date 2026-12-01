// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS ImageToolJFrame INHERIT JFrame
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_fileJDialog
   VAR f_imageProcessorInput
   VAR f_analysisActionJDialog
   VAR f_analyzeJMenuItem
   VAR f_blueJLabel
   VAR f_colorRangeJLabel
   VAR f_createStripImageJMenuItem
   VAR f_fileJMenu
   VAR f_generateSpriteSplitterMenuItem
   VAR f_generateRotationMenuItem
   VAR f_generateMirrorSpriteMenuItem
   VAR f_generateRotationSpriteJMenuItem
   VAR f_greenJLabel
   VAR f_jPanel1
   VAR f_mainJMenuBar
   VAR f_maxBlueJTextField
   VAR f_maxGreenJTextField
   VAR f_maxJLabel
   VAR f_maxRedJTextField
   VAR f_minBlueJTextField
   VAR f_minGreenJTextField
   VAR f_minJLabel
   VAR f_minRedJTextField
   VAR f_mirrorJMenuItem
   VAR f_okJButton
   VAR f_openImageJMenuItem
   VAR f_processingJMenu
   VAR f_redJLabel
   VAR f_scaleImagesJMenuItem
   VAR f_canvasImagesJMenuItem
   VAR f_createIconImagesJMenuItem
   VAR f_titleJLabel
   METHOD initFields_ImageToolJFrame()
   METHOD jifaces()
   METHOD jinit_ImageToolJFrame_0()
   METHOD initComponents_0()
   METHOD createStripImageJMenuItemActionPerformed_1(l_evt)
   METHOD okJButtonActionPerformed_1(l_evt)
   METHOD processingJMenuActionPerformed_1(l_evt)
   METHOD openImageJMenuItemActionPerformed_1(l_evt)
   METHOD onFiles_1(l_files)
   METHOD fileJMenuActionPerformed_1(l_evt)
   METHOD analyzeJMenuItemActionPerformed_1(l_evt)
   METHOD generateRotationSpriteJMenuItemA_7378f45bdd(l_evt)
   METHOD generateSpriteSplitterMenuItemAc_c818e7c764(l_evt)
   METHOD generateRotationMenuItemActionPerformed_1(l_evt)
   METHOD scaleImagesJMenuItemActionPerformed_1(l_evt)
   METHOD createIconsJMenuItemActionPerformed_1(l_evt)
   METHOD canvasImagesJMenuItemActionPerformed_1(l_evt)
   METHOD generateMirrorSpriteMenuItemActi_6aa01b392c(l_evt)
   METHOD mirrorJMenuItemActionPerformed_1(l_evt)
   METHOD getColorRangeInterface_0()
   METHOD getMaxBlueJTextField_0()
   METHOD setMaxBlueJTextField_1(l_maxBlueJTextField)
   METHOD getMaxGreenJTextField_0()
   METHOD setMaxGreenJTextField_1(l_maxGreenJTextField)
   METHOD getMaxRedJTextField_0()
   METHOD setMaxRedJTextField_1(l_maxRedJTextField)
   METHOD getMinBlueJTextField_0()
   METHOD setMinBlueJTextField_1(l_minBlueJTextField)
   METHOD getMinGreenJTextField_0()
   METHOD setMinGreenJTextField_1(l_minGreenJTextField)
   METHOD getMinRedJTextField_0()
   METHOD setMinRedJTextField_1(l_minRedJTextField)
ENDCLASS

CREATE CLASS ImageToolJFrame_jstatics
   VAR f_imageProcessorInputCompositeInterface
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_jstatics
   RETURN Self

METHOD initFields_ImageToolJFrame() CLASS ImageToolJFrame
   ImageToolJFrame_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame
   RETURN " FileJDialogListenerInterface " + ::JFrame:jifaces()

    
METHOD jinit_ImageToolJFrame_0() CLASS ImageToolJFrame
   LOCAL l_commonPhoneStrings
   ::JFrame:jinit_JFrame_0()
   ::initFields_ImageToolJFrame()
        ::initComponents_0()
        l_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
        ::setSize_2( 640, 480 )
        ::getMaxRedJTextField_0():setText_1( e"255" )
        ::getMaxGreenJTextField_0():setText_1( e"255" )
        ::getMaxBlueJTextField_0():setText_1( e"255" )
        ::getMinRedJTextField_0():setText_1( l_commonPhoneStrings:f_ZERO )
        ::getMinGreenJTextField_0():setText_1( l_commonPhoneStrings:f_ZERO )
        ::getMinBlueJTextField_0():setText_1( l_commonPhoneStrings:f_ZERO )
        Self:f_fileJDialog := FileJDialog():jinit_FileJDialog_0()
        Self:f_fileJDialog:addFinishedListener_1( Self )
   RETURN Self

    
METHOD initComponents_0() CLASS ImageToolJFrame
   LOCAL l_analysisActionJDialogLayout
        ::f_analysisActionJDialog := JDialog():jinit_JDialog_0()
        Self:f_titleJLabel := JLabel():jinit_JLabel_0()
        Self:f_colorRangeJLabel := JLabel():jinit_JLabel_0()
        Self:f_redJLabel := JLabel():jinit_JLabel_0()
        Self:f_minJLabel := JLabel():jinit_JLabel_0()
        Self:f_maxJLabel := JLabel():jinit_JLabel_0()
        Self:f_greenJLabel := JLabel():jinit_JLabel_0()
        Self:f_blueJLabel := JLabel():jinit_JLabel_0()
        Self:f_minRedJTextField := JTextField():jinit_JTextField_0()
        Self:f_maxRedJTextField := JTextField():jinit_JTextField_0()
        Self:f_maxGreenJTextField := JTextField():jinit_JTextField_0()
        Self:f_minBlueJTextField := JTextField():jinit_JTextField_0()
        Self:f_maxBlueJTextField := JTextField():jinit_JTextField_0()
        Self:f_okJButton := JButton():jinit_JButton_0()
        Self:f_minGreenJTextField := JTextField():jinit_JTextField_0()
        Self:f_jPanel1 := JPanel():jinit_JPanel_0()
        Self:f_mainJMenuBar := JMenuBar():jinit_JMenuBar_0()
        Self:f_fileJMenu := JMenu():jinit_JMenu_0()
        Self:f_openImageJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_processingJMenu := JMenu():jinit_JMenu_0()
        Self:f_analyzeJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_generateSpriteSplitterMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_generateRotationMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_generateMirrorSpriteMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_generateRotationSpriteJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_createStripImageJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_mirrorJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_scaleImagesJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_canvasImagesJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_createIconImagesJMenuItem := JMenuItem():jinit_JMenuItem_0()
        Self:f_analysisActionJDialog:setMinimumSize_1( Dimension():jinit_Dimension_2( 350, 250 ) )
        Self:f_titleJLabel:setText_1( e"              Color At Action Options            " )
        Self:f_colorRangeJLabel:setText_1( e"Color Range" )
        Self:f_redJLabel:setText_1( e"Red:" )
        Self:f_minJLabel:setText_1( e"Minimum" )
        Self:f_maxJLabel:setText_1( e"Maximum" )
        Self:f_greenJLabel:setText_1( e"Green:" )
        Self:f_blueJLabel:setText_1( e"Blue:" )
        Self:f_okJButton:setText_1( e"OK" )
        Self:f_okJButton:addActionListener_1( ImageToolJFrame_ImageToolJFrame__c6e4543094():jinit_ImageToolJFrame_ImageToolJ_61c00b8a41( Self ) )
        l_analysisActionJDialogLayout := GroupLayout():jinit_GroupLayout_1( Self:f_analysisActionJDialog:getContentPane_0() )
        Self:f_analysisActionJDialog:getContentPane_0():setLayout_1( l_analysisActionJDialogLayout )
        l_analysisActionJDialogLayout:setHorizontalGroup_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_analysisActionJDialogLayout:createSequentialGroup_0():addContainerGap_0():add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_analysisActionJDialogLayout:createSequentialGroup_0():add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( ::f_blueJLabel ):add_1( ::f_greenJLabel ):add_1( ::f_redJLabel ):add_1( ::f_colorRangeJLabel ) ):add_3( 29, 29, 29 ):add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_5( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING, ::f_minJLabel, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, 58, Short_jcls():f_MAX_VALUE ):add_1( l_analysisActionJDialogLayout:createParallelGroup_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING, .F. ):add_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING, ::f_minBlueJTextField ):add_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING, ::f_minGreenJTextField ):add_5( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING, ::f_minRedJTextField, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, 42, Short_jcls():f_MAX_VALUE ):add_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING, ::f_okJButton ) ) ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING ):add_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING, l_analysisActionJDialogLayout:createSequentialGroup_0():add_1( l_analysisActionJDialogLayout:createParallelGroup_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING, .F. ):add_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING, ::f_maxRedJTextField ):add_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING, l_analysisActionJDialogLayout:createSequentialGroup_0():add_3( 1, 1, 1 ):add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( ::f_maxBlueJTextField ):add_4( ::f_maxGreenJTextField, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, 43, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ) ) ) ):addPreferredGap_3( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED, 17, Short_jcls():f_MAX_VALUE ) ):add_5( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING, ::f_maxJLabel, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, 61, Short_jcls():f_MAX_VALUE ) ):addContainerGap_0() ):add_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING, l_analysisActionJDialogLayout:createSequentialGroup_0():add_1( ::f_titleJLabel ):add_3( 25, 25, 25 ) ) ) ) )
        l_analysisActionJDialogLayout:setVerticalGroup_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_analysisActionJDialogLayout:createSequentialGroup_0():add_1( ::f_titleJLabel ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_BASELINE ):add_1( ::f_minJLabel ):add_1( ::f_colorRangeJLabel ):add_1( ::f_maxJLabel ) ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING ):add_1( ::f_redJLabel ):add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_BASELINE ):add_4( ::f_minRedJTextField, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):add_4( ::f_maxRedJTextField, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ) ) ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING ):add_1( ::f_greenJLabel ):add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_BASELINE ):add_4( ::f_minGreenJTextField, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):add_4( ::f_maxGreenJTextField, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ) ) ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING ):add_1( ::f_blueJLabel ):add_1( l_analysisActionJDialogLayout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_BASELINE ):add_4( ::f_minBlueJTextField, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):add_4( ::f_maxBlueJTextField, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ) ) ):add_3( 16, 16, 16 ):add_1( ::f_okJButton ):addContainerGap_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        ::setDefaultCloseOperation_1( WindowConstants_jcls():f_EXIT_ON_CLOSE )
        ::getContentPane_0():setLayout_1( GridLayout():jinit_GridLayout_2( 1, 0 ) )
        Self:f_jPanel1:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 0 ) )
        ::getContentPane_0():add_1( Self:f_jPanel1 )
        Self:f_fileJMenu:setText_1( e"File" )
        Self:f_fileJMenu:addActionListener_1( ImageToolJFrame_ImageToolJFrame__c6e4543095():jinit_ImageToolJFrame_ImageToolJ_61c00b8e02( Self ) )
        Self:f_openImageJMenuItem:setText_1( e"Open" )
        Self:f_openImageJMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__c6e4543096():jinit_ImageToolJFrame_ImageToolJ_61c00b91c3( Self ) )
        Self:f_fileJMenu:add_1( Self:f_openImageJMenuItem )
        Self:f_mainJMenuBar:add_1( Self:f_fileJMenu )
        Self:f_processingJMenu:setText_1( e"Processing" )
        Self:f_processingJMenu:addActionListener_1( ImageToolJFrame_ImageToolJFrame__c6e4543097():jinit_ImageToolJFrame_ImageToolJ_61c00b9584( Self ) )
        Self:f_analyzeJMenuItem:setText_1( e"Image Analyze" )
        Self:f_analyzeJMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__c6e4543098():jinit_ImageToolJFrame_ImageToolJ_61c00b9945( Self ) )
        Self:f_processingJMenu:add_1( Self:f_analyzeJMenuItem )
        Self:f_generateMirrorSpriteMenuItem:setText_1( e"Mirror Sprite Generator" )
        Self:f_generateMirrorSpriteMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__c6e4543099():jinit_ImageToolJFrame_ImageToolJ_61c00b9d06( Self ) )
        Self:f_processingJMenu:add_1( Self:f_generateMirrorSpriteMenuItem )
        Self:f_generateRotationSpriteJMenuItem:setText_1( e"Rotation Sprite Generator" )
        Self:f_generateRotationSpriteJMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__c6e454309a():jinit_ImageToolJFrame_ImageToolJ_61c00ba0c7( Self ) )
        Self:f_processingJMenu:add_1( Self:f_generateRotationSpriteJMenuItem )
        Self:f_generateSpriteSplitterMenuItem:setText_1( e"Sprite Splitter Generator" )
        Self:f_generateSpriteSplitterMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__c6e454309b():jinit_ImageToolJFrame_ImageToolJ_61c00ba488( Self ) )
        Self:f_processingJMenu:add_1( Self:f_generateSpriteSplitterMenuItem )
        Self:f_generateRotationMenuItem:setText_1( e"Rotate Image Generator" )
        Self:f_generateRotationMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__c6e454309c():jinit_ImageToolJFrame_ImageToolJ_61c00ba849( Self ) )
        Self:f_processingJMenu:add_1( Self:f_generateRotationMenuItem )
        Self:f_createStripImageJMenuItem:setText_1( e"Multi Image Unifier" )
        Self:f_createStripImageJMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__15a631e21c():jinit_ImageToolJFrame_ImageToolJ_d641651333( Self ) )
        Self:f_processingJMenu:add_1( Self:f_createStripImageJMenuItem )
        Self:f_mirrorJMenuItem:setText_1( e"Mirror Image(s)" )
        Self:f_mirrorJMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__15a631e21d():jinit_ImageToolJFrame_ImageToolJ_d6416516f4( Self ) )
        Self:f_processingJMenu:add_1( Self:f_mirrorJMenuItem )
        Self:f_scaleImagesJMenuItem:setText_1( e"Scale Image(s)" )
        Self:f_scaleImagesJMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__15a631e21e():jinit_ImageToolJFrame_ImageToolJ_d641651ab5( Self ) )
        Self:f_processingJMenu:add_1( Self:f_scaleImagesJMenuItem )
        Self:f_canvasImagesJMenuItem:setText_1( e"Canvas Image(s)" )
        Self:f_canvasImagesJMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__15a631e21f():jinit_ImageToolJFrame_ImageToolJ_d641651e76( Self ) )
        Self:f_processingJMenu:add_1( Self:f_canvasImagesJMenuItem )
        Self:f_createIconImagesJMenuItem:setText_1( e"Create Icon Image(s)" )
        Self:f_createIconImagesJMenuItem:addActionListener_1( ImageToolJFrame_ImageToolJFrame__15a631e220():jinit_ImageToolJFrame_ImageToolJ_d641652237( Self ) )
        Self:f_processingJMenu:add_1( Self:f_createIconImagesJMenuItem )
        Self:f_mainJMenuBar:add_1( Self:f_processingJMenu )
        ::setJMenuBar_1( Self:f_mainJMenuBar )
        ::pack_0()
    RETURN NIL

    
METHOD createStripImageJMenuItemActionPerformed_1(l_evt) CLASS ImageToolJFrame
   LOCAL l_imageUnifierJPanel, jvcN79264, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_imageUnifierJPanel := ImageUnifierJPanel():jinit_ImageUnifierJPanel_1( Self:f_imageProcessorInput )
            Self:f_jPanel1:removeAll_0()
            Self:f_jPanel1:add_1( l_imageUnifierJPanel )
            Self:f_jPanel1:updateUI_0()
            ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface := l_imageUnifierJPanel
        RECOVER USING jvcN79264
            IF ValType( jvcN79264 ) != "C"
                jvcN79264 := JR_Caught( jvcN79264 )
                IF JR_InstanceOf( jvcN79264, "Exception" )
                l_e := jvcN79264
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"createStripImageJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN79264 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD okJButtonActionPerformed_1(l_evt) CLASS ImageToolJFrame
   LOCAL l_imageAnalysisResultsArray, jvcN79600, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Starting", Self, e"okJButtonActionPerformed" )
            l_imageAnalysisResultsArray := ImageAnalysis_jcls():getInstance_0():process_2( Self:f_imageProcessorInput:getBufferedImageArray_0(), ::getColorRangeInterface_0() )
            Self:f_jPanel1:removeAll_0()
            Self:f_jPanel1:add_1( ImageAnalysisResultsJPanel():jinit_ImageAnalysisResultsJPanel_1( l_imageAnalysisResultsArray ) )
            Self:f_jPanel1:updateUI_0()
            Self:f_analysisActionJDialog:setVisible_1( .F. )
            ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface := NIL
        RECOVER USING jvcN79600
            IF ValType( jvcN79600 ) != "C"
                jvcN79600 := JR_Caught( jvcN79600 )
                IF JR_InstanceOf( jvcN79600, "Exception" )
                l_e := jvcN79600
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"okJButtonActionPerformed", l_e )
                ELSE
                    Break( jvcN79600 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processingJMenuActionPerformed_1(l_evt) CLASS ImageToolJFrame
    RETURN NIL

    
METHOD openImageJMenuItemActionPerformed_1(l_evt) CLASS ImageToolJFrame
   LOCAL jvcN80116, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Starting", Self, e"openImageJMenuItemActionPerformed" )
            Self:f_fileJDialog:setVisible_1( .T. )
        RECOVER USING jvcN80116
            IF ValType( jvcN80116 ) != "C"
                jvcN80116 := JR_Caught( jvcN80116 )
                IF JR_InstanceOf( jvcN80116, "Exception" )
                l_e := jvcN80116
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"openImageJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN80116 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onFiles_1(l_files) CLASS ImageToolJFrame
   LOCAL l_bufferedImageArray, l_index, jvforN80545, jvcN80353, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( ( ( e"Reading " + JR_Str( Len( l_files ) ) ) + e" files." ), Self, e"onFiles" )
            Arrays_jcls():sort_2( l_files, ImageToolJFrame_ImageToolJFrame__1900f4feee():jinit_ImageToolJFrame_ImageToolJ_13a7d57884() )
            l_bufferedImageArray := JR_NewArray( Len( l_files ), NIL )
            l_index := 0
            jvforN80545 := .T.
            DO WHILE IIF( jvforN80545, ( jvforN80545 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_files ) ) )
                l_bufferedImageArray[ l_index + 1 ] := ImageIO_jcls():read_1( l_files[ l_index + 1 ] )
                IF ( l_bufferedImageArray[ l_index + 1 ] == NIL )
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Unable to read file: " + JR_Str( l_files[ l_index + 1 ]:getPath_0() ) ) ) ) )
                ENDIF
            ENDDO
            Self:f_imageProcessorInput := ImageProcessorInput():jinit_ImageProcessorInput_2( l_files, l_bufferedImageArray )
            Self:f_fileJDialog:setVisible_1( .F. )
            IF ( ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface != NIL )
                ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface:setImageProcessorInput_1( Self:f_imageProcessorInput )
            ENDIF
        RECOVER USING jvcN80353
            IF ValType( jvcN80353 ) != "C"
                jvcN80353 := JR_Caught( jvcN80353 )
                IF JR_InstanceOf( jvcN80353, "Exception" )
                l_e := jvcN80353
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onFiles", l_e )
                ELSE
                    Break( jvcN80353 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD fileJMenuActionPerformed_1(l_evt) CLASS ImageToolJFrame
    RETURN NIL

    
METHOD analyzeJMenuItemActionPerformed_1(l_evt) CLASS ImageToolJFrame
   LOCAL jvcN81153, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Starting", Self, e"analyzeJMenuItemActionPerformed" )
            Self:f_analysisActionJDialog:setVisible_1( .T. )
        RECOVER USING jvcN81153
            IF ValType( jvcN81153 ) != "C"
                jvcN81153 := JR_Caught( jvcN81153 )
                IF JR_InstanceOf( jvcN81153, "Exception" )
                l_e := jvcN81153
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"analyzeJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN81153 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD generateRotationSpriteJMenuItemA_7378f45bdd(l_evt) CLASS ImageToolJFrame
   LOCAL l_spriteImageJPanel, jvcN81390, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Starting", Self, e"generateRotationSpriteJMenuItemA_0c1b905eeb" )
            l_spriteImageJPanel := RotationSpriteImageJPanel():jinit_RotationSpriteImageJPanel_1( Self:f_imageProcessorInput )
            Self:f_jPanel1:removeAll_0()
            Self:f_jPanel1:add_1( l_spriteImageJPanel )
            Self:f_jPanel1:updateUI_0()
            ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface := l_spriteImageJPanel
        RECOVER USING jvcN81390
            IF ValType( jvcN81390 ) != "C"
                jvcN81390 := JR_Caught( jvcN81390 )
                IF JR_InstanceOf( jvcN81390, "Exception" )
                l_e := jvcN81390
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"generateRotationSpriteJMenuItemA_0c1b905eeb", l_e )
                ELSE
                    Break( jvcN81390 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD generateSpriteSplitterMenuItemAc_c818e7c764(l_evt) CLASS ImageToolJFrame
   LOCAL l_imageJPanel, jvcN81763, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Starting", Self, e"generateRotationSpriteJMenuItemA_0c1b905eeb" )
            l_imageJPanel := SpriteSplitterImageJPanel():jinit_SpriteSplitterImageJPanel_1( Self:f_imageProcessorInput )
            Self:f_jPanel1:removeAll_0()
            Self:f_jPanel1:add_1( l_imageJPanel )
            Self:f_jPanel1:updateUI_0()
            ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface := l_imageJPanel
        RECOVER USING jvcN81763
            IF ValType( jvcN81763 ) != "C"
                jvcN81763 := JR_Caught( jvcN81763 )
                IF JR_InstanceOf( jvcN81763, "Exception" )
                l_e := jvcN81763
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"generateRotationMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN81763 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD generateRotationMenuItemActionPerformed_1(l_evt) CLASS ImageToolJFrame
   LOCAL l_rotationImageJPanel, jvcN82136, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Starting", Self, e"generateRotationSpriteJMenuItemA_0c1b905eeb" )
            l_rotationImageJPanel := RotationImageJPanel():jinit_RotationImageJPanel_1( Self:f_imageProcessorInput )
            Self:f_jPanel1:removeAll_0()
            Self:f_jPanel1:add_1( l_rotationImageJPanel )
            Self:f_jPanel1:updateUI_0()
            ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface := l_rotationImageJPanel
        RECOVER USING jvcN82136
            IF ValType( jvcN82136 ) != "C"
                jvcN82136 := JR_Caught( jvcN82136 )
                IF JR_InstanceOf( jvcN82136, "Exception" )
                l_e := jvcN82136
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"generateRotationMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN82136 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD scaleImagesJMenuItemActionPerformed_1(l_evt) CLASS ImageToolJFrame
   LOCAL l_resizeImageJPanel, jvcN82509, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"scaleImagesJMenuItemActionPerformed" )
            l_resizeImageJPanel := ResizeImageJPanel():jinit_ResizeImageJPanel_1( Self:f_imageProcessorInput )
            Self:f_jPanel1:removeAll_0()
            Self:f_jPanel1:add_1( l_resizeImageJPanel )
            Self:f_jPanel1:updateUI_0()
            ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface := l_resizeImageJPanel
        RECOVER USING jvcN82509
            IF ValType( jvcN82509 ) != "C"
                jvcN82509 := JR_Caught( jvcN82509 )
                IF JR_InstanceOf( jvcN82509, "Exception" )
                l_e := jvcN82509
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"scaleImagesJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN82509 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createIconsJMenuItemActionPerformed_1(l_evt) CLASS ImageToolJFrame
   LOCAL l_createIconImagesJPanel, jvcN82890, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"createIconsJMenuItemActionPerformed" )
            l_createIconImagesJPanel := CreateIconImagesJPanel():jinit_CreateIconImagesJPanel_1( Self:f_imageProcessorInput )
            Self:f_jPanel1:removeAll_0()
            Self:f_jPanel1:add_1( l_createIconImagesJPanel )
            Self:f_jPanel1:updateUI_0()
            ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface := l_createIconImagesJPanel
        RECOVER USING jvcN82890
            IF ValType( jvcN82890 ) != "C"
                jvcN82890 := JR_Caught( jvcN82890 )
                IF JR_InstanceOf( jvcN82890, "Exception" )
                l_e := jvcN82890
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"scaleImagesJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN82890 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD canvasImagesJMenuItemActionPerformed_1(l_evt) CLASS ImageToolJFrame
   LOCAL l_resizeImageJPanel, jvcN83271, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"canvasImagesJMenuItemActionPerformed" )
            l_resizeImageJPanel := CanvasImageJPanel():jinit_CanvasImageJPanel_1( Self:f_imageProcessorInput )
            Self:f_jPanel1:removeAll_0()
            Self:f_jPanel1:add_1( l_resizeImageJPanel )
            Self:f_jPanel1:updateUI_0()
            ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface := l_resizeImageJPanel
        RECOVER USING jvcN83271
            IF ValType( jvcN83271 ) != "C"
                jvcN83271 := JR_Caught( jvcN83271 )
                IF JR_InstanceOf( jvcN83271, "Exception" )
                l_e := jvcN83271
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"scaleImagesJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN83271 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD generateMirrorSpriteMenuItemActi_6aa01b392c(l_evt) CLASS ImageToolJFrame
   LOCAL l_spriteImageJPanel, jvcN83652, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Starting", Self, e"generateMirrorSpriteJMenuItemActionPerformed" )
            l_spriteImageJPanel := MirrorSpriteImageJPanel():jinit_MirrorSpriteImageJPanel_1( Self:f_imageProcessorInput )
            Self:f_jPanel1:removeAll_0()
            Self:f_jPanel1:add_1( l_spriteImageJPanel )
            Self:f_jPanel1:updateUI_0()
            ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface := l_spriteImageJPanel
        RECOVER USING jvcN83652
            IF ValType( jvcN83652 ) != "C"
                jvcN83652 := JR_Caught( jvcN83652 )
                IF JR_InstanceOf( jvcN83652, "Exception" )
                l_e := jvcN83652
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"generateMirrorSpriteJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN83652 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD mirrorJMenuItemActionPerformed_1(l_evt) CLASS ImageToolJFrame
   LOCAL l_mirrorImageJPanel, jvcN84007, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Starting", Self, e"generateMirrorJMenuItemActionPerformed" )
            l_mirrorImageJPanel := MirrorImageJPanel():jinit_MirrorImageJPanel_1( Self:f_imageProcessorInput )
            Self:f_jPanel1:removeAll_0()
            Self:f_jPanel1:add_1( l_mirrorImageJPanel )
            Self:f_jPanel1:updateUI_0()
            ImageToolJFrame_jcls():f_imageProcessorInputCompositeInterface := l_mirrorImageJPanel
        RECOVER USING jvcN84007
            IF ValType( jvcN84007 ) != "C"
                jvcN84007 := JR_Caught( jvcN84007 )
                IF JR_InstanceOf( jvcN84007, "Exception" )
                l_e := jvcN84007
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"generateMirrorJMenuItemActionPerformed", l_e )
                ELSE
                    Break( jvcN84007 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getColorRangeInterface_0() CLASS ImageToolJFrame
   LOCAL l_colorRangeInterface
        l_colorRangeInterface := ColorRange():jinit_ColorRange_0()
        l_colorRangeInterface:setMinRed_1( ::getMinRedJTextField_0():getText_0():intValue_0() )
        l_colorRangeInterface:setMaxRed_1( ::getMaxRedJTextField_0():getText_0():intValue_0() )
        l_colorRangeInterface:setMinGreen_1( ::getMinGreenJTextField_0():getText_0():intValue_0() )
        l_colorRangeInterface:setMaxGreen_1( ::getMaxGreenJTextField_0():getText_0():intValue_0() )
        l_colorRangeInterface:setMinBlue_1( ::getMinBlueJTextField_0():getText_0():intValue_0() )
        l_colorRangeInterface:setMaxBlue_1( ::getMaxBlueJTextField_0():getText_0():intValue_0() )
        RETURN l_colorRangeInterface

    
METHOD getMaxBlueJTextField_0() CLASS ImageToolJFrame
        RETURN Self:f_maxBlueJTextField

    
METHOD setMaxBlueJTextField_1(l_maxBlueJTextField) CLASS ImageToolJFrame
        Self:f_maxBlueJTextField := Self:f_maxBlueJTextField
    RETURN NIL

    
METHOD getMaxGreenJTextField_0() CLASS ImageToolJFrame
        RETURN Self:f_maxGreenJTextField

    
METHOD setMaxGreenJTextField_1(l_maxGreenJTextField) CLASS ImageToolJFrame
        Self:f_maxGreenJTextField := Self:f_maxGreenJTextField
    RETURN NIL

    
METHOD getMaxRedJTextField_0() CLASS ImageToolJFrame
        RETURN Self:f_maxRedJTextField

    
METHOD setMaxRedJTextField_1(l_maxRedJTextField) CLASS ImageToolJFrame
        Self:f_maxRedJTextField := Self:f_maxRedJTextField
    RETURN NIL

    
METHOD getMinBlueJTextField_0() CLASS ImageToolJFrame
        RETURN Self:f_minBlueJTextField

    
METHOD setMinBlueJTextField_1(l_minBlueJTextField) CLASS ImageToolJFrame
        Self:f_minBlueJTextField := Self:f_minBlueJTextField
    RETURN NIL

    
METHOD getMinGreenJTextField_0() CLASS ImageToolJFrame
        RETURN Self:f_minGreenJTextField

    
METHOD setMinGreenJTextField_1(l_minGreenJTextField) CLASS ImageToolJFrame
        Self:f_minGreenJTextField := Self:f_minGreenJTextField
    RETURN NIL

    
METHOD getMinRedJTextField_0() CLASS ImageToolJFrame
        RETURN Self:f_minRedJTextField

    
METHOD setMinRedJTextField_1(l_minRedJTextField) CLASS ImageToolJFrame
        Self:f_minRedJTextField := Self:f_minRedJTextField
    RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543094 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_37e84dfb68 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_61c00b8a41 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543094_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__c6e4543094_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__c6e4543094_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543094_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543094
   ImageToolJFrame_ImageToolJFrame__c6e4543094_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543094
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543094
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_37e84dfb68()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543094
            ::f_jouter:okJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543095 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_37e84dfb69 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_61c00b8e02 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543095_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__c6e4543095_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__c6e4543095_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543095_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543095
   ImageToolJFrame_ImageToolJFrame__c6e4543095_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543095
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543095
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_37e84dfb69()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543095
            ::f_jouter:fileJMenuActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543096 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_37e84dfb6a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_61c00b91c3 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543096_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__c6e4543096_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__c6e4543096_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543096_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543096
   ImageToolJFrame_ImageToolJFrame__c6e4543096_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543096
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543096
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_37e84dfb6a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543096
            ::f_jouter:openImageJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543097 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_37e84dfb6b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_61c00b9584 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543097_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__c6e4543097_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__c6e4543097_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543097_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543097
   ImageToolJFrame_ImageToolJFrame__c6e4543097_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543097
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543097
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_37e84dfb6b()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543097
            ::f_jouter:processingJMenuActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543098 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_37e84dfb6c METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_61c00b9945 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543098_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__c6e4543098_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__c6e4543098_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543098_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543098
   ImageToolJFrame_ImageToolJFrame__c6e4543098_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543098
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543098
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_37e84dfb6c()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543098
            ::f_jouter:analyzeJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543099 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_37e84dfb6d METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_61c00b9d06 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e4543099_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__c6e4543099_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__c6e4543099_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543099_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543099
   ImageToolJFrame_ImageToolJFrame__c6e4543099_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__c6e4543099
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543099
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_37e84dfb6d()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__c6e4543099
            ::f_jouter:generateMirrorSpriteMenuItemActi_6aa01b392c( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e454309a INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_37e84dfb6e METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_61c00ba0c7 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e454309a_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__c6e454309a_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__c6e454309a_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__c6e454309a_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__c6e454309a
   ImageToolJFrame_ImageToolJFrame__c6e454309a_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__c6e454309a
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__c6e454309a
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_37e84dfb6e()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__c6e454309a
            ::f_jouter:generateRotationSpriteJMenuItemA_7378f45bdd( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e454309b INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_37e84dfb6f METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_61c00ba488 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e454309b_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__c6e454309b_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__c6e454309b_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__c6e454309b_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__c6e454309b
   ImageToolJFrame_ImageToolJFrame__c6e454309b_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__c6e454309b
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__c6e454309b
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_37e84dfb6f()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__c6e454309b
            ::f_jouter:generateSpriteSplitterMenuItemAc_c818e7c764( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e454309c INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_37e84dfb70 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_61c00ba849 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__c6e454309c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__c6e454309c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__c6e454309c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__c6e454309c_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__c6e454309c
   ImageToolJFrame_ImageToolJFrame__c6e454309c_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__c6e454309c
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__c6e454309c
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_37e84dfb70()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__c6e454309c
            ::f_jouter:generateRotationMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__15a631e21c INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_c5217171c8 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_d641651333 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__15a631e21c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__15a631e21c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__15a631e21c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21c_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21c
   ImageToolJFrame_ImageToolJFrame__15a631e21c_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21c
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__15a631e21c
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_c5217171c8()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__15a631e21c
            ::f_jouter:createStripImageJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__15a631e21d INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_c5217171c9 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_d6416516f4 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__15a631e21d_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__15a631e21d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__15a631e21d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21d_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21d
   ImageToolJFrame_ImageToolJFrame__15a631e21d_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21d
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__15a631e21d
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_c5217171c9()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__15a631e21d
            ::f_jouter:mirrorJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__15a631e21e INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_c5217171ca METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_d641651ab5 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__15a631e21e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__15a631e21e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__15a631e21e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21e_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21e
   ImageToolJFrame_ImageToolJFrame__15a631e21e_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21e
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__15a631e21e
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_c5217171ca()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__15a631e21e
            ::f_jouter:scaleImagesJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__15a631e21f INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_c5217171cb METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_d641651e76 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__15a631e21f_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__15a631e21f_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__15a631e21f_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21f_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21f
   ImageToolJFrame_ImageToolJFrame__15a631e21f_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__15a631e21f
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__15a631e21f
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_c5217171cb()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__15a631e21f
            ::f_jouter:canvasImagesJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__15a631e220 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_ImageToolJFrame_Image_c5217171cc METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_d641652237 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__15a631e220_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__15a631e220_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__15a631e220_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__15a631e220_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__15a631e220
   ImageToolJFrame_ImageToolJFrame__15a631e220_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__15a631e220
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS ImageToolJFrame_ImageToolJFrame__15a631e220
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_c5217171cc()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS ImageToolJFrame_ImageToolJFrame__15a631e220
            ::f_jouter:createIconsJMenuItemActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS ImageToolJFrame_ImageToolJFrame__1900f4feee INHERIT JObject
   MESSAGE initFields_ImageToolJFrame_Image_a4a464fa9a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageToolJFrame_ImageToolJ_13a7d57884 METHOD jm2()
   METHOD compare_2(l_file1, l_file2)
   MESSAGE extractIndexNumberIfAnyFromFileName_1 METHOD jm3(l_name)
ENDCLASS

CREATE CLASS ImageToolJFrame_ImageToolJFrame__1900f4feee_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageToolJFrame_ImageToolJFrame__1900f4feee_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageToolJFrame_ImageToolJFrame__1900f4feee_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageToolJFrame_ImageToolJFrame__1900f4feee_jstatics
   RETURN Self

METHOD jm1() CLASS ImageToolJFrame_ImageToolJFrame__1900f4feee
   ImageToolJFrame_ImageToolJFrame__1900f4feee_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageToolJFrame_ImageToolJFrame__1900f4feee
   RETURN " Comparator " + ::JObject:jifaces()

        
METHOD jm2() CLASS ImageToolJFrame_ImageToolJFrame__1900f4feee
   ::JObject:jinit_JObject_0()
   ::initFields_ImageToolJFrame_Image_a4a464fa9a()
   RETURN Self

        
METHOD compare_2(l_file1, l_file2) CLASS ImageToolJFrame_ImageToolJFrame__1900f4feee
   LOCAL l_fileNameIndexValue1, l_fileNameIndexValue2
            l_fileNameIndexValue1 := ::extractIndexNumberIfAnyFromFileName_1( l_file1:getName_0() )
            l_fileNameIndexValue2 := ::extractIndexNumberIfAnyFromFileName_1( l_file2:getName_0() )
            RETURN JR_I32( l_fileNameIndexValue1 - l_fileNameIndexValue2 )

        
METHOD jm3(l_name) CLASS ImageToolJFrame_ImageToolJFrame__1900f4feee
   LOCAL l_i, l_start, l_end, l_number, jvcN89336, l_e
            l_i := 0
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_start := JR_I32( l_name:lastIndexOf_1( JR_CharString( 95 ) ) + 1 )
                l_end := l_name:lastIndexOf_1( JR_CharString( 46 ) )
                l_number := l_name:substring_2( l_start, l_end )
                l_i := Integer_jcls():parseInt_1( l_number )
            RECOVER USING jvcN89336
                IF ValType( jvcN89336 ) != "C"
                    jvcN89336 := JR_Caught( jvcN89336 )
                    IF JR_InstanceOf( jvcN89336, "Exception" )
                    l_e := jvcN89336
                l_i := 0
                    ELSE
                        Break( jvcN89336 )
                    ENDIF
                ENDIF
            END SEQUENCE
            RETURN l_i



