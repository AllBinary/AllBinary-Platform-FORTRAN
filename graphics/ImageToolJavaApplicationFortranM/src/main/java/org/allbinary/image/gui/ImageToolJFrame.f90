!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.image.gui
module ImageToolJFrame_m
  use JR_m
  use BufferedImage_m
  use File_m
  use Arrays_m
  use Comparator_m
  use FileJDialog_m
  use FileJDialogListenerInterface_m
  use LogUtil_m
  use ImageProcessorInput_m
  use ImageProcessorInputCompositeInterface_m
  use ColorRange_m
  use ColorRangeInterface_m
  use ImageAnalysis_m
  use ImageAnalysisResults_m
  use CommonPhoneStrings_m
  use CommonStrings_m
  use Dimension_m
  use GridLayout_m
  use ActionEvent_m
  use ActionListener_m
  use Integer_m
  use Short_m
  use ImageUnifierJPanel_m
  use ImageAnalysisResultsJPanel_m
  use RotationSpriteImageJPanel_m
  use SpriteSplitterImageJPanel_m
  use RotationImageJPanel_m
  use ResizeImageJPanel_m
  use CreateIconImagesJPanel_m
  use CanvasImageJPanel_m
  use MirrorSpriteImageJPanel_m
  use MirrorImageJPanel_m
  use Integer_m
  implicit none

  type, extends(JFrame) :: ImageToolJFrame
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(FileJDialog), pointer :: f_fileJDialog => null()
    class(ImageProcessorInput), pointer :: f_imageProcessorInput => null()
    class(JDialog), pointer :: f_analysisActionJDialog => null()
    class(JMenuItem), pointer :: f_analyzeJMenuItem => null()
    class(JLabel), pointer :: f_blueJLabel => null()
    class(JLabel), pointer :: f_colorRangeJLabel => null()
    class(JMenuItem), pointer :: f_createStripImageJMenuItem => null()
    class(JMenu), pointer :: f_fileJMenu => null()
    class(JMenuItem), pointer :: f_generateSpriteSplitterMenuItem => null()
    class(JMenuItem), pointer :: f_generateRotationMenuItem => null()
    class(JMenuItem), pointer :: f_generateMirrorSpriteMenuItem => null()
    class(JMenuItem), pointer :: f_generateRotationSpriteJMenuItem => null()
    class(JLabel), pointer :: f_greenJLabel => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JMenuBar), pointer :: f_mainJMenuBar => null()
    class(JTextField), pointer :: f_maxBlueJTextField => null()
    class(JTextField), pointer :: f_maxGreenJTextField => null()
    class(JLabel), pointer :: f_maxJLabel => null()
    class(JTextField), pointer :: f_maxRedJTextField => null()
    class(JTextField), pointer :: f_minBlueJTextField => null()
    class(JTextField), pointer :: f_minGreenJTextField => null()
    class(JLabel), pointer :: f_minJLabel => null()
    class(JTextField), pointer :: f_minRedJTextField => null()
    class(JMenuItem), pointer :: f_mirrorJMenuItem => null()
    class(JButton), pointer :: f_okJButton => null()
    class(JMenuItem), pointer :: f_openImageJMenuItem => null()
    class(JMenu), pointer :: f_processingJMenu => null()
    class(JLabel), pointer :: f_redJLabel => null()
    class(JMenuItem), pointer :: f_scaleImagesJMenuItem => null()
    class(JMenuItem), pointer :: f_canvasImagesJMenuItem => null()
    class(JMenuItem), pointer :: f_createIconImagesJMenuItem => null()
    class(JLabel), pointer :: f_titleJLabel => null()
  contains
    procedure :: jm_initComponents_0 => ImageToolJFrame_jm_initComponents_0
    procedure :: jm_createStripImageJMenuItemActionPerformed_1 => ImageToolJFrame_jm_createStripImageJMenuItemActionPerformed_1
    procedure :: jm_okJButtonActionPerformed_1 => ImageToolJFrame_jm_okJButtonActionPerformed_1
    procedure :: jm_processingJMenuActionPerformed_1 => ImageToolJFrame_jm_processingJMenuActionPerformed_1
    procedure :: jm_openImageJMenuItemActionPerformed_1 => ImageToolJFrame_jm_openImageJMenuItemActionPerformed_1
    procedure :: jm_onFiles_1 => ImageToolJFrame_jm_onFiles_1
    procedure :: jm_fileJMenuActionPerformed_1 => ImageToolJFrame_jm_fileJMenuActionPerformed_1
    procedure :: jm_analyzeJMenuItemActionPerformed_1 => ImageToolJFrame_jm_analyzeJMenuItemActionPerformed_1
    procedure :: jm_generateRotationSpriteJMenuItemActionPerformed_1 => ImageToolJFrame_jm_generateRotationSpriteJMenuItemActi_99369e2b
    procedure :: jm_generateSpriteSplitterMenuItemActionPerformed_1 => ImageToolJFrame_jm_generateSpriteSplitterMenuItemActio_854d0356
    procedure :: jm_generateRotationMenuItemActionPerformed_1 => ImageToolJFrame_jm_generateRotationMenuItemActionPerformed_1
    procedure :: jm_scaleImagesJMenuItemActionPerformed_1 => ImageToolJFrame_jm_scaleImagesJMenuItemActionPerformed_1
    procedure :: jm_createIconsJMenuItemActionPerformed_1 => ImageToolJFrame_jm_createIconsJMenuItemActionPerformed_1
    procedure :: jm_canvasImagesJMenuItemActionPerformed_1 => ImageToolJFrame_jm_canvasImagesJMenuItemActionPerformed_1
    procedure :: jm_generateMirrorSpriteMenuItemActionPerformed_1 => ImageToolJFrame_jm_generateMirrorSpriteMenuItemActionP_f022c99e
    procedure :: jm_mirrorJMenuItemActionPerformed_1 => ImageToolJFrame_jm_mirrorJMenuItemActionPerformed_1
    procedure :: jm_getColorRangeInterface_0 => ImageToolJFrame_jm_getColorRangeInterface_0
    procedure :: jm_getMaxBlueJTextField_0 => ImageToolJFrame_jm_getMaxBlueJTextField_0
    procedure :: jm_setMaxBlueJTextField_1 => ImageToolJFrame_jm_setMaxBlueJTextField_1
    procedure :: jm_getMaxGreenJTextField_0 => ImageToolJFrame_jm_getMaxGreenJTextField_0
    procedure :: jm_setMaxGreenJTextField_1 => ImageToolJFrame_jm_setMaxGreenJTextField_1
    procedure :: jm_getMaxRedJTextField_0 => ImageToolJFrame_jm_getMaxRedJTextField_0
    procedure :: jm_setMaxRedJTextField_1 => ImageToolJFrame_jm_setMaxRedJTextField_1
    procedure :: jm_getMinBlueJTextField_0 => ImageToolJFrame_jm_getMinBlueJTextField_0
    procedure :: jm_setMinBlueJTextField_1 => ImageToolJFrame_jm_setMinBlueJTextField_1
    procedure :: jm_getMinGreenJTextField_0 => ImageToolJFrame_jm_getMinGreenJTextField_0
    procedure :: jm_setMinGreenJTextField_1 => ImageToolJFrame_jm_setMinGreenJTextField_1
    procedure :: jm_getMinRedJTextField_0 => ImageToolJFrame_jm_getMinRedJTextField_0
    procedure :: jm_setMinRedJTextField_1 => ImageToolJFrame_jm_setMinRedJTextField_1
  end type

  ! ImageToolJFrame used as a FileJDialogListenerInterface
  type, extends(FileJDialogListenerInterface) :: ImageToolJFrame_jas_FileJDialogListenerInterface
    class(ImageToolJFrame), pointer :: jtarget => null()
  contains
    procedure :: jm_onFiles_1 => ImageToolJFrame_jas_FileJDialogListenerInterface_jm_onFiles_1
  end type

  class(ImageProcessorInputCompositeInterface), pointer, save :: ImageToolJFrame_jcell_imageProcessorInputCompositeInterface => null()
  logical, save :: ImageToolJFrame_jset_imageProcessorInputCompositeInterface = .false.

contains

  function ImageToolJFrame_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageToolJFrame), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageToolJFrame)
      jresult => object
    class is (ImageToolJFrame_jas_FileJDialogListenerInterface)
      jresult => object%jtarget
    end select
  end function

  function ImageToolJFrame_jas_FileJDialogListenerInterface_jnew(object) result(jresult)
    class(ImageToolJFrame), target :: object
    class(ImageToolJFrame_jas_FileJDialogListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ImageToolJFrame'
    jresult%jtarget => object
  end function

  recursive subroutine ImageToolJFrame_jas_FileJDialogListenerInterface_jm_onFiles_1(this, j_files)
    class(ImageToolJFrame_jas_FileJDialogListenerInterface), target :: this
    type(JRef) :: j_files(:)
    call this%jtarget%jm_onFiles_1(j_files)
  end subroutine

  function ImageToolJFrame_jstatic_imageProcessorInputCompositeInterface() result(jresult)
    class(ImageProcessorInputCompositeInterface), pointer :: jresult
    if (.not. ImageToolJFrame_jset_imageProcessorInputCompositeInterface) then
      ImageToolJFrame_jset_imageProcessorInputCompositeInterface = .true.
    end if
    jresult => ImageToolJFrame_jcell_imageProcessorInputCompositeInterface
  end function

  subroutine ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(jvalue)
    class(ImageProcessorInputCompositeInterface), target, optional :: jvalue
    ImageToolJFrame_jset_imageProcessorInputCompositeInterface = .true.
    if (present(jvalue)) then
      ImageToolJFrame_jcell_imageProcessorInputCompositeInterface => jvalue
    else
      ImageToolJFrame_jcell_imageProcessorInputCompositeInterface => null()
    end if
  end subroutine

  recursive function ImageToolJFrame_jnew_0() result(this)
    class(ImageToolJFrame), pointer :: this
    class(CommonPhoneStrings), pointer :: j_commonPhoneStrings
    class(JTextField), pointer :: jtemp1
    class(JTextField), pointer :: jtemp2
    class(JTextField), pointer :: jtemp3
    class(JTextField), pointer :: jtemp4
    class(JTextField), pointer :: jtemp5
    class(JTextField), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageToolJFrame'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
        j_commonPhoneStrings => CommonPhoneStrings_jm_getInstance_0()
        call this%jm_setSize_2(640, 480)
        jtemp1 => this%jm_getMaxRedJTextField_0()
        call jtemp1%jm_setText_1('255')
        jtemp2 => this%jm_getMaxGreenJTextField_0()
        call jtemp2%jm_setText_1('255')
        jtemp3 => this%jm_getMaxBlueJTextField_0()
        call jtemp3%jm_setText_1('255')
        jtemp4 => this%jm_getMinRedJTextField_0()
        call jtemp4%jm_setText_1(j_commonPhoneStrings%f_ZERO)
        jtemp5 => this%jm_getMinGreenJTextField_0()
        call jtemp5%jm_setText_1(j_commonPhoneStrings%f_ZERO)
        jtemp6 => this%jm_getMinBlueJTextField_0()
        call jtemp6%jm_setText_1(j_commonPhoneStrings%f_ZERO)
        this%f_fileJDialog => FileJDialog_jnew_0()
        call this%f_fileJDialog%jm_addFinishedListener_1(ImageToolJFrame_jas_FileJDialogListenerInterface_jnew(this))
  end function

  recursive subroutine ImageToolJFrame_jm_initComponents_0(this)
    class(ImageToolJFrame), target :: this
    class(GroupLayout), pointer :: j_analysisActionJDialogLayout
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JObject), pointer :: jtemp20
    class(JObject), pointer :: jtemp21
    class(JObject), pointer :: jtemp22
    class(JObject), pointer :: jtemp23
    class(JObject), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(JObject), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(JObject), pointer :: jtemp29
    class(JObject), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(JObject), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(JObject), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(JObject), pointer :: jtemp37
    class(JObject), pointer :: jtemp38
    class(JObject), pointer :: jtemp39
    class(JObject), pointer :: jtemp40
    class(JObject), pointer :: jtemp41
    class(JObject), pointer :: jtemp42
    class(JObject), pointer :: jtemp43
    class(JObject), pointer :: jtemp44
    class(JObject), pointer :: jtemp45
    class(JObject), pointer :: jtemp46
    class(JObject), pointer :: jtemp47
    class(JObject), pointer :: jtemp48
    class(JObject), pointer :: jtemp49
    class(JObject), pointer :: jtemp50
    class(JObject), pointer :: jtemp51
    class(JObject), pointer :: jtemp52
    class(JObject), pointer :: jtemp53
    class(JObject), pointer :: jtemp54
    class(JObject), pointer :: jtemp55
    class(JObject), pointer :: jtemp56
    class(JObject), pointer :: jtemp57
    class(JObject), pointer :: jtemp58
    class(JObject), pointer :: jtemp59
    class(JObject), pointer :: jtemp60
    class(JObject), pointer :: jtemp61
    class(JObject), pointer :: jtemp62
    class(JObject), pointer :: jtemp63
    class(JObject), pointer :: jtemp64
    class(JObject), pointer :: jtemp65
    class(JObject), pointer :: jtemp66
    class(JObject), pointer :: jtemp67
    class(JObject), pointer :: jtemp68
    class(JObject), pointer :: jtemp69
    class(JObject), pointer :: jtemp70
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_analysisActionJDialog => JDialog_jnew_0()
        this%f_titleJLabel => JLabel_jnew_0()
        this%f_colorRangeJLabel => JLabel_jnew_0()
        this%f_redJLabel => JLabel_jnew_0()
        this%f_minJLabel => JLabel_jnew_0()
        this%f_maxJLabel => JLabel_jnew_0()
        this%f_greenJLabel => JLabel_jnew_0()
        this%f_blueJLabel => JLabel_jnew_0()
        this%f_minRedJTextField => JTextField_jnew_0()
        this%f_maxRedJTextField => JTextField_jnew_0()
        this%f_maxGreenJTextField => JTextField_jnew_0()
        this%f_minBlueJTextField => JTextField_jnew_0()
        this%f_maxBlueJTextField => JTextField_jnew_0()
        this%f_okJButton => JButton_jnew_0()
        this%f_minGreenJTextField => JTextField_jnew_0()
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_mainJMenuBar => JMenuBar_jnew_0()
        this%f_fileJMenu => JMenu_jnew_0()
        this%f_openImageJMenuItem => JMenuItem_jnew_0()
        this%f_processingJMenu => JMenu_jnew_0()
        this%f_analyzeJMenuItem => JMenuItem_jnew_0()
        this%f_generateSpriteSplitterMenuItem => JMenuItem_jnew_0()
        this%f_generateRotationMenuItem => JMenuItem_jnew_0()
        this%f_generateMirrorSpriteMenuItem => JMenuItem_jnew_0()
        this%f_generateRotationSpriteJMenuItem => JMenuItem_jnew_0()
        this%f_createStripImageJMenuItem => JMenuItem_jnew_0()
        this%f_mirrorJMenuItem => JMenuItem_jnew_0()
        this%f_scaleImagesJMenuItem => JMenuItem_jnew_0()
        this%f_canvasImagesJMenuItem => JMenuItem_jnew_0()
        this%f_createIconImagesJMenuItem => JMenuItem_jnew_0()
        call this%f_analysisActionJDialog%jm_setMinimumSize_1(Dimension_jnew_2(350, 250))
        call this%f_titleJLabel%jm_setText_1('              Color At Action Options            ')
        call this%f_colorRangeJLabel%jm_setText_1('Color Range')
        call this%f_redJLabel%jm_setText_1('Red:')
        call this%f_minJLabel%jm_setText_1('Minimum')
        call this%f_maxJLabel%jm_setText_1('Maximum')
        call this%f_greenJLabel%jm_setText_1('Green:')
        call this%f_blueJLabel%jm_setText_1('Blue:')
        call this%f_okJButton%jm_setText_1('OK')
        call this%f_okJButton%jm_addActionListener_1(ActionListener_jnew_0())
        j_analysisActionJDialogLayout => GroupLayout_jnew_1(this%f_analysisActionJDialog%jm_getContentPane_0())
        jtemp7 => this%f_analysisActionJDialog%jm_getContentPane_0()
        call jtemp7%jm_setLayout_1(j_analysisActionJDialogLayout)
        associate (jstaticref1 => org_jstatic_jdesktop())
        jtemp38 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref1%f_layout%f_GroupLayout%f_LEADING)
        end associate
        jtemp37 => jtemp38%jm_add_1(this%f_maxBlueJTextField)
        jtemp36 => j_analysisActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp35 => jtemp36%jm_add_3(1, 1, 1)
        associate (jstaticref2 => org_jstatic_jdesktop())
        jtemp22 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref2%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref3 => org_jstatic_jdesktop())
        jtemp28 => j_analysisActionJDialogLayout%jm_createParallelGroup_2(jstaticref3%f_layout%f_GroupLayout%f_TRAILING, .false.)
        end associate
        associate (jstaticref4 => org_jstatic_jdesktop())
        jtemp34 => j_analysisActionJDialogLayout%jm_createParallelGroup_2(jstaticref4%f_layout%f_GroupLayout%f_TRAILING, .false.)
        end associate
        jtemp21 => jtemp22%jm_add_1(this%f_blueJLabel)
        associate (jstaticref5 => org_jstatic_jdesktop())
        jtemp27 => jtemp28%jm_add_2(jstaticref5%f_layout%f_GroupLayout%f_LEADING, this%f_minBlueJTextField)
        end associate
        associate (jstaticref6 => org_jstatic_jdesktop())
        jtemp33 => jtemp34%jm_add_2(jstaticref6%f_layout%f_GroupLayout%f_LEADING, this%f_maxRedJTextField)
        end associate
        jtemp20 => jtemp21%jm_add_1(this%f_greenJLabel)
        associate (jstaticref7 => org_jstatic_jdesktop())
        jtemp26 => jtemp27%jm_add_2(jstaticref7%f_layout%f_GroupLayout%f_LEADING, this%f_minGreenJTextField)
        end associate
        jtemp19 => jtemp20%jm_add_1(this%f_redJLabel)
        associate (jstaticref8 => org_jstatic_jdesktop())
        jtemp25 => jtemp26%jm_add_5(jstaticref8%f_layout%f_GroupLayout%f_LEADING, this%f_minRedJTextField, jstaticref8%f_layout%f_GroupLayout%f_DEFAULT_SIZE, 42, Short_jstatic_MAX_VALUE())
        end associate
        jtemp32 => j_analysisActionJDialogLayout%jm_createSequentialGroup_0()
        associate (jstaticref9 => org_jstatic_jdesktop())
        jtemp24 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref9%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref10 => org_jstatic_jdesktop())
        jtemp31 => jtemp32%jm_add_1(jtemp33%jm_add_2(jstaticref10%f_layout%f_GroupLayout%f_LEADING, jtemp35%jm_add_1(jtemp37%jm_add_4(this%f_maxGreenJTextField, jstaticref10%f_layout%f_GroupLayout%f_PREFERRED_SIZE, 43, jstaticref10%f_layout%f_GroupLayout%f_PREFERRED_SIZE))))
        end associate
        jtemp18 => j_analysisActionJDialogLayout%jm_createSequentialGroup_0()
        associate (jstaticref11 => org_jstatic_jdesktop())
        jtemp23 => jtemp24%jm_add_5(jstaticref11%f_layout%f_GroupLayout%f_TRAILING, this%f_minJLabel, jstaticref11%f_layout%f_GroupLayout%f_DEFAULT_SIZE, 58, Short_jstatic_MAX_VALUE())
        end associate
        jtemp17 => jtemp18%jm_add_1(jtemp19%jm_add_1(this%f_colorRangeJLabel))
        associate (jstaticref12 => org_jstatic_jdesktop())
        jtemp30 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref12%f_layout%f_GroupLayout%f_TRAILING)
        end associate
        jtemp16 => jtemp17%jm_add_3(29, 29, 29)
        associate (jstaticref13 => org_jstatic_jdesktop())
        jtemp29 => jtemp30%jm_add_2(jstaticref13%f_layout%f_GroupLayout%f_LEADING, jtemp31%jm_addPreferredGap_3(jstaticref13%f_layout%f_LayoutStyle%f_RELATED, 17, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstaticref14 => org_jstatic_jdesktop())
        jtemp15 => jtemp16%jm_add_1(jtemp23%jm_add_1(jtemp25%jm_add_2(jstaticref14%f_layout%f_GroupLayout%f_LEADING, this%f_okJButton)))
        end associate
        associate (jstaticref15 => org_jstatic_jdesktop())
        jtemp14 => jtemp15%jm_addPreferredGap_1(jstaticref15%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref16 => org_jstatic_jdesktop())
        jtemp13 => jtemp14%jm_add_1(jtemp29%jm_add_5(jstaticref16%f_layout%f_GroupLayout%f_LEADING, this%f_maxJLabel, jstaticref16%f_layout%f_GroupLayout%f_DEFAULT_SIZE, 61, Short_jstatic_MAX_VALUE()))
        end associate
        jtemp40 => j_analysisActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp39 => jtemp40%jm_add_1(this%f_titleJLabel)
        associate (jstaticref17 => org_jstatic_jdesktop())
        jtemp12 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref17%f_layout%f_GroupLayout%f_LEADING)
        end associate
        jtemp11 => jtemp12%jm_add_1(jtemp13%jm_addContainerGap_0())
        jtemp10 => j_analysisActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp9 => jtemp10%jm_addContainerGap_0()
        associate (jstaticref18 => org_jstatic_jdesktop())
        jtemp8 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref18%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref19 => org_jstatic_jdesktop())
        call j_analysisActionJDialogLayout%jm_setHorizontalGroup_1(jtemp8%jm_add_1(jtemp9%jm_add_1(jtemp11%jm_add_2(jstaticref19%f_layout%f_GroupLayout%f_TRAILING, jtemp39%jm_add_3(25, 25, 25)))))
        end associate
        associate (jstaticref20 => org_jstatic_jdesktop())
        jtemp56 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref20%f_layout%f_GroupLayout%f_BASELINE)
        end associate
        jtemp55 => jtemp56%jm_add_1(this%f_minJLabel)
        associate (jstaticref21 => org_jstatic_jdesktop())
        jtemp60 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref21%f_layout%f_GroupLayout%f_BASELINE)
        end associate
        jtemp53 => j_analysisActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp54 => jtemp55%jm_add_1(this%f_colorRangeJLabel)
        associate (jstaticref22 => org_jstatic_jdesktop())
        jtemp59 => jtemp60%jm_add_4(this%f_minRedJTextField, jstaticref22%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref22%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref22%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        jtemp52 => jtemp53%jm_add_1(this%f_titleJLabel)
        associate (jstaticref23 => org_jstatic_jdesktop())
        jtemp58 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref23%f_layout%f_GroupLayout%f_TRAILING)
        end associate
        associate (jstaticref24 => org_jstatic_jdesktop())
        jtemp64 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref24%f_layout%f_GroupLayout%f_BASELINE)
        end associate
        associate (jstaticref25 => org_jstatic_jdesktop())
        jtemp51 => jtemp52%jm_addPreferredGap_1(jstaticref25%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp57 => jtemp58%jm_add_1(this%f_redJLabel)
        associate (jstaticref26 => org_jstatic_jdesktop())
        jtemp63 => jtemp64%jm_add_4(this%f_minGreenJTextField, jstaticref26%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref26%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref26%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        jtemp50 => jtemp51%jm_add_1(jtemp54%jm_add_1(this%f_maxJLabel))
        associate (jstaticref27 => org_jstatic_jdesktop())
        jtemp62 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref27%f_layout%f_GroupLayout%f_TRAILING)
        end associate
        associate (jstaticref28 => org_jstatic_jdesktop())
        jtemp68 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref28%f_layout%f_GroupLayout%f_BASELINE)
        end associate
        associate (jstaticref29 => org_jstatic_jdesktop())
        jtemp49 => jtemp50%jm_addPreferredGap_1(jstaticref29%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp61 => jtemp62%jm_add_1(this%f_greenJLabel)
        associate (jstaticref30 => org_jstatic_jdesktop())
        jtemp67 => jtemp68%jm_add_4(this%f_minBlueJTextField, jstaticref30%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref30%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref30%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref31 => org_jstatic_jdesktop())
        jtemp48 => jtemp49%jm_add_1(jtemp57%jm_add_1(jtemp59%jm_add_4(this%f_maxRedJTextField, jstaticref31%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref31%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref31%f_layout%f_GroupLayout%f_PREFERRED_SIZE)))
        end associate
        associate (jstaticref32 => org_jstatic_jdesktop())
        jtemp66 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref32%f_layout%f_GroupLayout%f_TRAILING)
        end associate
        associate (jstaticref33 => org_jstatic_jdesktop())
        jtemp47 => jtemp48%jm_addPreferredGap_1(jstaticref33%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp65 => jtemp66%jm_add_1(this%f_blueJLabel)
        associate (jstaticref34 => org_jstatic_jdesktop())
        jtemp46 => jtemp47%jm_add_1(jtemp61%jm_add_1(jtemp63%jm_add_4(this%f_maxGreenJTextField, jstaticref34%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref34%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref34%f_layout%f_GroupLayout%f_PREFERRED_SIZE)))
        end associate
        associate (jstaticref35 => org_jstatic_jdesktop())
        jtemp45 => jtemp46%jm_addPreferredGap_1(jstaticref35%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref36 => org_jstatic_jdesktop())
        jtemp44 => jtemp45%jm_add_1(jtemp65%jm_add_1(jtemp67%jm_add_4(this%f_maxBlueJTextField, jstaticref36%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref36%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref36%f_layout%f_GroupLayout%f_PREFERRED_SIZE)))
        end associate
        jtemp43 => jtemp44%jm_add_3(16, 16, 16)
        jtemp42 => jtemp43%jm_add_1(this%f_okJButton)
        associate (jstaticref37 => org_jstatic_jdesktop())
        jtemp41 => j_analysisActionJDialogLayout%jm_createParallelGroup_1(jstaticref37%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref38 => org_jstatic_jdesktop())
        call j_analysisActionJDialogLayout%jm_setVerticalGroup_1(jtemp41%jm_add_1(jtemp42%jm_addContainerGap_2(jstaticref38%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())))
        end associate
        call this%jm_setDefaultCloseOperation_1(WindowConstants_jstatic_EXIT_ON_CLOSE())
        jtemp69 => this%jm_getContentPane_0()
        call jtemp69%jm_setLayout_1(GridLayout_jnew_2(1, 0))
        call this%f_jPanel1%jm_setLayout_1(GridLayout_jnew_2(1, 0))
        jtemp70 => this%jm_getContentPane_0()
        jdiscardBoolean = jtemp70%jm_add_1(this%f_jPanel1)
        call this%f_fileJMenu%jm_setText_1('File')
        call this%f_fileJMenu%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_openImageJMenuItem%jm_setText_1('Open')
        call this%f_openImageJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_fileJMenu%jm_add_1(this%f_openImageJMenuItem)
        jdiscardBoolean = this%f_mainJMenuBar%jm_add_1(this%f_fileJMenu)
        call this%f_processingJMenu%jm_setText_1('Processing')
        call this%f_processingJMenu%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_analyzeJMenuItem%jm_setText_1('Image Analyze')
        call this%f_analyzeJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_analyzeJMenuItem)
        call this%f_generateMirrorSpriteMenuItem%jm_setText_1('Mirror Sprite Generator')
        call this%f_generateMirrorSpriteMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_generateMirrorSpriteMenuItem)
        call this%f_generateRotationSpriteJMenuItem%jm_setText_1('Rotation Sprite Generator')
        call this%f_generateRotationSpriteJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_generateRotationSpriteJMenuItem)
        call this%f_generateSpriteSplitterMenuItem%jm_setText_1('Sprite Splitter Generator')
        call this%f_generateSpriteSplitterMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_generateSpriteSplitterMenuItem)
        call this%f_generateRotationMenuItem%jm_setText_1('Rotate Image Generator')
        call this%f_generateRotationMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_generateRotationMenuItem)
        call this%f_createStripImageJMenuItem%jm_setText_1('Multi Image Unifier')
        call this%f_createStripImageJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_createStripImageJMenuItem)
        call this%f_mirrorJMenuItem%jm_setText_1('Mirror Image(s)')
        call this%f_mirrorJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_mirrorJMenuItem)
        call this%f_scaleImagesJMenuItem%jm_setText_1('Scale Image(s)')
        call this%f_scaleImagesJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_scaleImagesJMenuItem)
        call this%f_canvasImagesJMenuItem%jm_setText_1('Canvas Image(s)')
        call this%f_canvasImagesJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_canvasImagesJMenuItem)
        call this%f_createIconImagesJMenuItem%jm_setText_1('Create Icon Image(s)')
        call this%f_createIconImagesJMenuItem%jm_addActionListener_1(ActionListener_jnew_0())
        jdiscardBoolean = this%f_processingJMenu%jm_add_1(this%f_createIconImagesJMenuItem)
        jdiscardBoolean = this%f_mainJMenuBar%jm_add_1(this%f_processingJMenu)
        call this%jm_setJMenuBar_1(this%f_mainJMenuBar)
        call this%jm_pack_0()
  end subroutine

  recursive subroutine ImageToolJFrame_jm_createStripImageJMenuItemActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(ImageUnifierJPanel), pointer :: j_imageUnifierJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_imageUnifierJPanel => ImageUnifierJPanel_jnew_1(this%f_imageProcessorInput)
            call this%f_jPanel1%jm_removeAll_0()
            jdiscardBoolean = this%f_jPanel1%jm_add_1(j_imageUnifierJPanel)
            call this%f_jPanel1%jm_updateUI_0()
            call ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(j_imageUnifierJPanel)
  end subroutine

  recursive subroutine ImageToolJFrame_jm_okJButtonActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    type(JRef), allocatable :: j_imageAnalysisResultsArray(:)
    class(ImageAnalysis), pointer :: jtemp71
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Starting', this, 'okJButtonActionPerformed')
            jtemp71 => ImageAnalysis_jm_getInstance_0()
            j_imageAnalysisResultsArray = jtemp71%jm_process_2(this%f_imageProcessorInput%jm_getBufferedImageArray_0(), this%jm_getColorRangeInterface_0())
            call this%f_jPanel1%jm_removeAll_0()
            jdiscardBoolean = this%f_jPanel1%jm_add_1(ImageAnalysisResultsJPanel_jnew_1(j_imageAnalysisResultsArray))
            call this%f_jPanel1%jm_updateUI_0()
            call this%f_analysisActionJDialog%jm_setVisible_1(.false.)
            call ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(null())
  end subroutine

  recursive subroutine ImageToolJFrame_jm_processingJMenuActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine ImageToolJFrame_jm_openImageJMenuItemActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Starting', this, 'openImageJMenuItemActionPerformed')
            call this%f_fileJDialog%jm_setVisible_1(.true.)
  end subroutine

  recursive subroutine ImageToolJFrame_jm_onFiles_1(this, j_files)
    class(ImageToolJFrame), target :: this
    type(JRef) :: j_files(:)
    integer(4) :: j_fileNameIndexValue1
    integer(4) :: j_fileNameIndexValue2
    integer(4) :: j_i
    integer(4) :: j_start
    integer(4) :: j_end
    character(len=:), allocatable :: j_number
    type(JRef), allocatable :: j_bufferedImageArray(:)
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3((('Reading ' // JR_intString(size(j_files, 1))) // ' files.'), this, 'onFiles')
            call Arrays_jm_sort_2(j_files, Comparator_jnew_0())
            j_bufferedImageArray = JR_newRefArray(size(j_files, 1))
            j_index = 0
            do while ((j_index < size(j_files, 1)))
                j_bufferedImageArray((j_index) + 1)%v => ImageIO_jm_read_1(File_jcast(j_files((j_index) + 1)%v))
                if ((.not. associated(BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v)))) then
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                j_index = j_index + 1
            end do
            this%f_imageProcessorInput => ImageProcessorInput_jnew_2(j_files, j_bufferedImageArray)
            call this%f_fileJDialog%jm_setVisible_1(.false.)
            if (associated(ImageToolJFrame_jstatic_imageProcessorInputCompositeInterface())) then
                associate (jstaticref39 => ImageToolJFrame_jstatic_imageProcessorInputCompositeInterface())
                call jstaticref39%jm_setImageProcessorInput_1(this%f_imageProcessorInput)
                end associate
            end if
  end subroutine

  recursive subroutine ImageToolJFrame_jm_fileJMenuActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine ImageToolJFrame_jm_analyzeJMenuItemActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Starting', this, 'analyzeJMenuItemActionPerformed')
            call this%f_analysisActionJDialog%jm_setVisible_1(.true.)
  end subroutine

  recursive subroutine ImageToolJFrame_jm_generateRotationSpriteJMenuItemActi_99369e2b(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(RotationSpriteImageJPanel), pointer :: j_spriteImageJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Starting', this, 'generateRotationSpriteJMenuItemActionPerformed')
            j_spriteImageJPanel => RotationSpriteImageJPanel_jnew_1(this%f_imageProcessorInput)
            call this%f_jPanel1%jm_removeAll_0()
            jdiscardBoolean = this%f_jPanel1%jm_add_1(j_spriteImageJPanel)
            call this%f_jPanel1%jm_updateUI_0()
            call ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(j_spriteImageJPanel)
  end subroutine

  recursive subroutine ImageToolJFrame_jm_generateSpriteSplitterMenuItemActio_854d0356(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(SpriteSplitterImageJPanel), pointer :: j_imageJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Starting', this, 'generateRotationSpriteJMenuItemActionPerformed')
            j_imageJPanel => SpriteSplitterImageJPanel_jnew_1(this%f_imageProcessorInput)
            call this%f_jPanel1%jm_removeAll_0()
            jdiscardBoolean = this%f_jPanel1%jm_add_1(j_imageJPanel)
            call this%f_jPanel1%jm_updateUI_0()
            call ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(j_imageJPanel)
  end subroutine

  recursive subroutine ImageToolJFrame_jm_generateRotationMenuItemActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(RotationImageJPanel), pointer :: j_rotationImageJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Starting', this, 'generateRotationSpriteJMenuItemActionPerformed')
            j_rotationImageJPanel => RotationImageJPanel_jnew_1(this%f_imageProcessorInput)
            call this%f_jPanel1%jm_removeAll_0()
            jdiscardBoolean = this%f_jPanel1%jm_add_1(j_rotationImageJPanel)
            call this%f_jPanel1%jm_updateUI_0()
            call ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(j_rotationImageJPanel)
  end subroutine

  recursive subroutine ImageToolJFrame_jm_scaleImagesJMenuItemActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(ResizeImageJPanel), pointer :: j_resizeImageJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'scaleImagesJMenuItemActionPerformed')
            j_resizeImageJPanel => ResizeImageJPanel_jnew_1(this%f_imageProcessorInput)
            call this%f_jPanel1%jm_removeAll_0()
            jdiscardBoolean = this%f_jPanel1%jm_add_1(j_resizeImageJPanel)
            call this%f_jPanel1%jm_updateUI_0()
            call ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(j_resizeImageJPanel)
  end subroutine

  recursive subroutine ImageToolJFrame_jm_createIconsJMenuItemActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(CreateIconImagesJPanel), pointer :: j_createIconImagesJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'createIconsJMenuItemActionPerformed')
            j_createIconImagesJPanel => CreateIconImagesJPanel_jnew_1(this%f_imageProcessorInput)
            call this%f_jPanel1%jm_removeAll_0()
            jdiscardBoolean = this%f_jPanel1%jm_add_1(j_createIconImagesJPanel)
            call this%f_jPanel1%jm_updateUI_0()
            call ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(j_createIconImagesJPanel)
  end subroutine

  recursive subroutine ImageToolJFrame_jm_canvasImagesJMenuItemActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(CanvasImageJPanel), pointer :: j_resizeImageJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'canvasImagesJMenuItemActionPerformed')
            j_resizeImageJPanel => CanvasImageJPanel_jnew_1(this%f_imageProcessorInput)
            call this%f_jPanel1%jm_removeAll_0()
            jdiscardBoolean = this%f_jPanel1%jm_add_1(j_resizeImageJPanel)
            call this%f_jPanel1%jm_updateUI_0()
            call ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(j_resizeImageJPanel)
  end subroutine

  recursive subroutine ImageToolJFrame_jm_generateMirrorSpriteMenuItemActionP_f022c99e(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(MirrorSpriteImageJPanel), pointer :: j_spriteImageJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Starting', this, 'generateMirrorSpriteJMenuItemActionPerformed')
            j_spriteImageJPanel => MirrorSpriteImageJPanel_jnew_1(this%f_imageProcessorInput)
            call this%f_jPanel1%jm_removeAll_0()
            jdiscardBoolean = this%f_jPanel1%jm_add_1(j_spriteImageJPanel)
            call this%f_jPanel1%jm_updateUI_0()
            call ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(j_spriteImageJPanel)
  end subroutine

  recursive subroutine ImageToolJFrame_jm_mirrorJMenuItemActionPerformed_1(this, j_evt)
    class(ImageToolJFrame), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(MirrorImageJPanel), pointer :: j_mirrorImageJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Starting', this, 'generateMirrorJMenuItemActionPerformed')
            j_mirrorImageJPanel => MirrorImageJPanel_jnew_1(this%f_imageProcessorInput)
            call this%f_jPanel1%jm_removeAll_0()
            jdiscardBoolean = this%f_jPanel1%jm_add_1(j_mirrorImageJPanel)
            call this%f_jPanel1%jm_updateUI_0()
            call ImageToolJFrame_jsetstatic_imageProcessorInputComposit_76f725b5(j_mirrorImageJPanel)
  end subroutine

  recursive function ImageToolJFrame_jm_getColorRangeInterface_0(this) result(jresult)
    class(ImageToolJFrame), target :: this
    class(ColorRangeInterface), pointer :: jresult
    class(ColorRangeInterface), pointer :: j_colorRangeInterface
    integer(4) :: jtemp72
    class(JTextField), pointer :: jtemp73
    integer(4) :: jtemp74
    class(JTextField), pointer :: jtemp75
    integer(4) :: jtemp76
    class(JTextField), pointer :: jtemp77
    integer(4) :: jtemp78
    class(JTextField), pointer :: jtemp79
    integer(4) :: jtemp80
    class(JTextField), pointer :: jtemp81
    integer(4) :: jtemp82
    class(JTextField), pointer :: jtemp83
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_colorRangeInterface => ColorRangeInterface_jcast(ColorRange_jnew_0())
        jtemp73 => this%jm_getMinRedJTextField_0()
        jtemp72 = jtemp73%jm_getText_0()
        call j_colorRangeInterface%jm_setMinRed_1(jtemp72%jm_intValue_0())
        jtemp75 => this%jm_getMaxRedJTextField_0()
        jtemp74 = jtemp75%jm_getText_0()
        call j_colorRangeInterface%jm_setMaxRed_1(jtemp74%jm_intValue_0())
        jtemp77 => this%jm_getMinGreenJTextField_0()
        jtemp76 = jtemp77%jm_getText_0()
        call j_colorRangeInterface%jm_setMinGreen_1(jtemp76%jm_intValue_0())
        jtemp79 => this%jm_getMaxGreenJTextField_0()
        jtemp78 = jtemp79%jm_getText_0()
        call j_colorRangeInterface%jm_setMaxGreen_1(jtemp78%jm_intValue_0())
        jtemp81 => this%jm_getMinBlueJTextField_0()
        jtemp80 = jtemp81%jm_getText_0()
        call j_colorRangeInterface%jm_setMinBlue_1(jtemp80%jm_intValue_0())
        jtemp83 => this%jm_getMaxBlueJTextField_0()
        jtemp82 = jtemp83%jm_getText_0()
        call j_colorRangeInterface%jm_setMaxBlue_1(jtemp82%jm_intValue_0())
        jresult => j_colorRangeInterface
        return
  end function

  recursive function ImageToolJFrame_jm_getMaxBlueJTextField_0(this) result(jresult)
    class(ImageToolJFrame), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_maxBlueJTextField
        return
  end function

  recursive subroutine ImageToolJFrame_jm_setMaxBlueJTextField_1(this, j_maxBlueJTextField)
    class(ImageToolJFrame), target :: this
    class(JTextField), target, optional :: j_maxBlueJTextField
        this%f_maxBlueJTextField => this%f_maxBlueJTextField
  end subroutine

  recursive function ImageToolJFrame_jm_getMaxGreenJTextField_0(this) result(jresult)
    class(ImageToolJFrame), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_maxGreenJTextField
        return
  end function

  recursive subroutine ImageToolJFrame_jm_setMaxGreenJTextField_1(this, j_maxGreenJTextField)
    class(ImageToolJFrame), target :: this
    class(JTextField), target, optional :: j_maxGreenJTextField
        this%f_maxGreenJTextField => this%f_maxGreenJTextField
  end subroutine

  recursive function ImageToolJFrame_jm_getMaxRedJTextField_0(this) result(jresult)
    class(ImageToolJFrame), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_maxRedJTextField
        return
  end function

  recursive subroutine ImageToolJFrame_jm_setMaxRedJTextField_1(this, j_maxRedJTextField)
    class(ImageToolJFrame), target :: this
    class(JTextField), target, optional :: j_maxRedJTextField
        this%f_maxRedJTextField => this%f_maxRedJTextField
  end subroutine

  recursive function ImageToolJFrame_jm_getMinBlueJTextField_0(this) result(jresult)
    class(ImageToolJFrame), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_minBlueJTextField
        return
  end function

  recursive subroutine ImageToolJFrame_jm_setMinBlueJTextField_1(this, j_minBlueJTextField)
    class(ImageToolJFrame), target :: this
    class(JTextField), target, optional :: j_minBlueJTextField
        this%f_minBlueJTextField => this%f_minBlueJTextField
  end subroutine

  recursive function ImageToolJFrame_jm_getMinGreenJTextField_0(this) result(jresult)
    class(ImageToolJFrame), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_minGreenJTextField
        return
  end function

  recursive subroutine ImageToolJFrame_jm_setMinGreenJTextField_1(this, j_minGreenJTextField)
    class(ImageToolJFrame), target :: this
    class(JTextField), target, optional :: j_minGreenJTextField
        this%f_minGreenJTextField => this%f_minGreenJTextField
  end subroutine

  recursive function ImageToolJFrame_jm_getMinRedJTextField_0(this) result(jresult)
    class(ImageToolJFrame), target :: this
    class(JTextField), pointer :: jresult
        jresult => this%f_minRedJTextField
        return
  end function

  recursive subroutine ImageToolJFrame_jm_setMinRedJTextField_1(this, j_minRedJTextField)
    class(ImageToolJFrame), target :: this
    class(JTextField), target, optional :: j_minRedJTextField
        this%f_minRedJTextField => this%f_minRedJTextField
  end subroutine
end module ImageToolJFrame_m

function ImageToolJFrame_jnew_0_jext() result(this)
  use ImageToolJFrame_m, only: JObject, ImageToolJFrame_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ImageToolJFrame_jnew_0()
end function

