! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module CanvasImageJPanel_m
  use JR_m
  use BufferedImage_m
  use RenderedImage_m
  use File_m
  use IOException_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use CanvasExpandUtil_m
  use CanvasTrimUtil_m
  use ImageProcessedVisitor_m
  use ImageProcessorInput_m
  use ImageStrings_m
  use CommonPhoneStrings_m
  use CommonSeps_m
  use CommonStrings_m
  use ActionEvent_m
  use ActionListener_m
  use Integer_m
  use Short_m
  use Thread_m
  use Graphics_m
  use Thread_m
  implicit none

  type, extends(JPanel) :: CanvasImageJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(ImageStrings), pointer :: f_imageStrings => null()
    class(ImageProcessorInput), pointer :: f_imageProcessorInput => null()
    class(BufferedImage), pointer :: f_result => null()
    class(JButton), pointer :: f_generateJButton => null()
    class(JTextField), pointer :: f_heightReductionTextField => null()
    class(JTextField), pointer :: f_heightReductionTextField1 => null()
    class(JLabel), pointer :: f_jLabel4 => null()
    class(JLabel), pointer :: f_jLabel5 => null()
    class(JLabel), pointer :: f_jLabel6 => null()
    class(JLabel), pointer :: f_jLabel7 => null()
    class(JLabel), pointer :: f_jLabel8 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JPanel), pointer :: f_jPanel2 => null()
    class(JTextField), pointer :: f_widthReductionTextField => null()
    class(JTextField), pointer :: f_widthReductionTextField1 => null()
    class(JCheckBox), pointer :: f_writeOverOriginalJCheckBox => null()
  contains
    procedure :: jm_process_0 => CanvasImageJPanel_jm_process_0
    procedure :: jm_initComponents_0 => CanvasImageJPanel_jm_initComponents_0
    procedure :: jm_writeOverOriginalJCheckBoxActionPerformed_1 => CanvasImageJPanel_jm_writeOverOriginalJCheckBoxActionP_59d4f739
    procedure :: jm_generateJButtonActionPerformed_1 => CanvasImageJPanel_jm_generateJButtonActionPerformed_1
    procedure :: jm_widthReductionTextFieldActionPerformed_1 => CanvasImageJPanel_jm_widthReductionTextFieldActionPerformed_1
    procedure :: jm_widthReductionTextField1ActionPerformed_1 => CanvasImageJPanel_jm_widthReductionTextField1ActionPerformed_1
    procedure :: jm_getImageProcessorInput_0 => CanvasImageJPanel_jm_getImageProcessorInput_0
    procedure :: jm_setImageProcessorInput_1 => CanvasImageJPanel_jm_setImageProcessorInput_1
    procedure :: jm_visit_3 => CanvasImageJPanel_jm_visit_3
  end type

  ! CanvasImageJPanel used as a ImageProcessedVisitor
  type, extends(ImageProcessedVisitor) :: CanvasImageJPanel_jas_ImageProcessedVisitor
    class(CanvasImageJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_visit_3 => CanvasImageJPanel_jas_ImageProcessedVisitor_jm_visit_3
  end type


contains

  function CanvasImageJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CanvasImageJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CanvasImageJPanel)
      jresult => object
    class is (CanvasImageJPanel_jas_ImageProcessedVisitor)
      jresult => object%jtarget
    end select
  end function

  function CanvasImageJPanel_jas_ImageProcessedVisitor_jnew(object) result(jresult)
    class(CanvasImageJPanel), target :: object
    class(CanvasImageJPanel_jas_ImageProcessedVisitor), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CanvasImageJPanel'
    jresult%jtarget => object
  end function

  recursive subroutine CanvasImageJPanel_jas_ImageProcessedVisitor_jm_visit_3(this, j_generatedBufferedImage, j_nameEnding, j_index)
    class(CanvasImageJPanel_jas_ImageProcessedVisitor), target :: this
    class(BufferedImage), target, optional :: j_generatedBufferedImage
    character(len=*), intent(in) :: j_nameEnding
    integer(4), value :: j_index
    call this%jtarget%jm_visit_3(j_generatedBufferedImage, j_nameEnding, j_index)
  end subroutine

  recursive function CanvasImageJPanel_jnew_1(j_imageProcessorInput) result(this)
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    class(CanvasImageJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CanvasImageJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_imageStrings => ImageStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
        call this%jm_initComponents_0()
        this%f_imageProcessorInput => j_imageProcessorInput
  end function

  recursive subroutine CanvasImageJPanel_jm_process_0(this)
    class(CanvasImageJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    class(CanvasTrimUtil), pointer :: j_canvasTrimUtil
    class(CanvasExpandUtil), pointer :: j_canvasExpandUtil
    integer(4) :: j_leftReduction
    integer(4) :: j_topReduction
    integer(4) :: j_widthReduction
    integer(4) :: j_heightReduction
    class(Thread), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => Thread_jnew_0()
        call jtemp1%jm_start_0()
  end subroutine

  recursive subroutine CanvasImageJPanel_jm_initComponents_0(this)
    class(CanvasImageJPanel), target :: this
    class(GroupLayout), pointer :: j_jPanel1Layout
    class(GroupLayout), pointer :: j_jPanel2Layout
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(CommonPhoneStrings), pointer :: jtemp4
    class(CommonPhoneStrings), pointer :: jtemp5
    class(CommonPhoneStrings), pointer :: jtemp6
    class(CommonPhoneStrings), pointer :: jtemp7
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_writeOverOriginalJCheckBox => JCheckBox_jnew_0()
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_generateJButton => JButton_jnew_0()
        this%f_jLabel4 => JLabel_jnew_0()
        this%f_jPanel2 => JPanel_jnew_0()
        this%f_jLabel5 => JLabel_jnew_0()
        this%f_widthReductionTextField => JTextField_jnew_0()
        this%f_jLabel6 => JLabel_jnew_0()
        this%f_heightReductionTextField => JTextField_jnew_0()
        this%f_widthReductionTextField1 => JTextField_jnew_0()
        this%f_jLabel7 => JLabel_jnew_0()
        this%f_jLabel8 => JLabel_jnew_0()
        this%f_heightReductionTextField1 => JTextField_jnew_0()
        call this%f_writeOverOriginalJCheckBox%jm_setSelected_1(.true.)
        call this%f_writeOverOriginalJCheckBox%jm_setText_1('Write Over Original')
        call this%f_writeOverOriginalJCheckBox%jm_addActionListener_1(ActionListener_jnew_0())
        j_jPanel1Layout => GroupLayout_jnew_1(this%f_jPanel1)
        call this%f_jPanel1%jm_setLayout_1(j_jPanel1Layout)
        associate (jstatic_N73480 => GroupLayout_jstatic_Alignment())
        jtemp2 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N73480%f_LEADING)
        call j_jPanel1Layout%jm_setHorizontalGroup_1(jtemp2%jm_addGap_3(0, 0, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N73581 => GroupLayout_jstatic_Alignment())
        jtemp3 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N73581%f_LEADING)
        call j_jPanel1Layout%jm_setVerticalGroup_1(jtemp3%jm_addGap_3(0, 196, Short_jstatic_MAX_VALUE()))
        end associate
        call this%f_generateJButton%jm_setText_1('Generate')
        call this%f_generateJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel4%jm_setText_1('Results:')
        call this%f_jLabel5%jm_setText_1('Right:')
        jtemp4 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_widthReductionTextField%jm_setText_1(jtemp4%f_ZERO)
        call this%f_widthReductionTextField%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel6%jm_setText_1('Bottom')
        jtemp5 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_heightReductionTextField%jm_setText_1(jtemp5%f_ZERO)
        jtemp6 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_widthReductionTextField1%jm_setText_1(jtemp6%f_ZERO)
        call this%f_widthReductionTextField1%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel7%jm_setText_1('Top')
        call this%f_jLabel8%jm_setText_1('Left:')
        jtemp7 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_heightReductionTextField1%jm_setText_1(jtemp7%f_ZERO)
        j_jPanel2Layout => GroupLayout_jnew_1(this%f_jPanel2)
        call this%f_jPanel2%jm_setLayout_1(j_jPanel2Layout)
        associate (jstatic_N74476 => GroupLayout_jstatic_Alignment(), jstatic_N74654 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N74730 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N74770 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N74846 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N74886 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N74962 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75002 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp25 => j_jPanel2Layout%jm_createSequentialGroup_0()
        jtemp24 => jtemp25%jm_addContainerGap_0()
        jtemp23 => jtemp24%jm_addComponent_1(this%f_jLabel8)
        jtemp22 => jtemp23%jm_addPreferredGap_1(jstatic_N74654%f_RELATED)
        jtemp21 => jtemp22%jm_addComponent_4(this%f_widthReductionTextField1, GroupLayout_jstatic_PREFERRED_SIZE(), 41, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp20 => jtemp21%jm_addPreferredGap_1(jstatic_N74730%f_RELATED)
        jtemp19 => jtemp20%jm_addComponent_1(this%f_jLabel5)
        jtemp18 => jtemp19%jm_addPreferredGap_1(jstatic_N74770%f_RELATED)
        jtemp17 => jtemp18%jm_addComponent_4(this%f_widthReductionTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 41, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp16 => jtemp17%jm_addPreferredGap_1(jstatic_N74846%f_RELATED)
        jtemp15 => jtemp16%jm_addComponent_1(this%f_jLabel7)
        jtemp14 => jtemp15%jm_addPreferredGap_1(jstatic_N74886%f_RELATED)
        jtemp13 => jtemp14%jm_addComponent_4(this%f_heightReductionTextField1, GroupLayout_jstatic_PREFERRED_SIZE(), 46, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp12 => jtemp13%jm_addPreferredGap_1(jstatic_N74962%f_RELATED)
        jtemp11 => jtemp12%jm_addComponent_1(this%f_jLabel6)
        jtemp10 => jtemp11%jm_addPreferredGap_1(jstatic_N75002%f_RELATED)
        jtemp9 => jtemp10%jm_addComponent_4(this%f_heightReductionTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 46, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp8 => j_jPanel2Layout%jm_createParallelGroup_1(jstatic_N74476%f_LEADING)
        call j_jPanel2Layout%jm_setHorizontalGroup_1(jtemp8%jm_addGroup_1(jtemp9%jm_addContainerGap_2(140, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N75149 => GroupLayout_jstatic_Alignment(), jstatic_N75177 => GroupLayout_jstatic_Alignment(), jstatic_N75299 => GroupLayout_jstatic_Alignment(), jstatic_N75358 => GroupLayout_jstatic_Alignment(), jstatic_N75505 => GroupLayout_jstatic_Alignment(), jstatic_N75698 => GroupLayout_jstatic_Alignment())
        jtemp37 => j_jPanel2Layout%jm_createParallelGroup_1(jstatic_N75505%f_BASELINE)
        jtemp33 => j_jPanel2Layout%jm_createParallelGroup_1(jstatic_N75358%f_BASELINE)
        jtemp36 => jtemp37%jm_addComponent_1(this%f_jLabel8)
        jtemp32 => jtemp33%jm_addComponent_1(this%f_jLabel6)
        jtemp35 => jtemp36%jm_addComponent_4(this%f_widthReductionTextField1, GroupLayout_jstatic_PREFERRED_SIZE(), 22, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp34 => jtemp35%jm_addComponent_1(this%f_jLabel7)
        jtemp39 => j_jPanel2Layout%jm_createParallelGroup_1(jstatic_N75698%f_BASELINE)
        jtemp31 => j_jPanel2Layout%jm_createParallelGroup_1(jstatic_N75299%f_LEADING)
        jtemp38 => jtemp39%jm_addComponent_1(this%f_jLabel5)
        jtemp30 => jtemp31%jm_addGroup_1(jtemp32%jm_addComponent_4(this%f_heightReductionTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp29 => jtemp30%jm_addGroup_1(jtemp34%jm_addComponent_4(this%f_heightReductionTextField1, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp28 => j_jPanel2Layout%jm_createSequentialGroup_0()
        jtemp27 => jtemp28%jm_addGap_3(0, 16, Short_jstatic_MAX_VALUE())
        jtemp26 => j_jPanel2Layout%jm_createParallelGroup_1(jstatic_N75149%f_LEADING)
        call j_jPanel2Layout%jm_setVerticalGroup_1(jtemp26%jm_addGroup_2(jstatic_N75177%f_TRAILING, jtemp27%jm_addGroup_1(jtemp29%jm_addGroup_1(jtemp38%jm_addComponent_4(this%f_widthReductionTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 22, GroupLayout_jstatic_PREFERRED_SIZE())))))
        end associate
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N75915 => GroupLayout_jstatic_Alignment(), jstatic_N76116 => GroupLayout_jstatic_Alignment(), jstatic_N76302 => GroupLayout_jstatic_Alignment(), jstatic_N76393 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp56 => j_layout%jm_createSequentialGroup_0()
        jtemp55 => jtemp56%jm_addComponent_1(this%f_writeOverOriginalJCheckBox)
        jtemp54 => jtemp55%jm_addPreferredGap_1(jstatic_N76393%f_RELATED)
        jtemp53 => j_layout%jm_createParallelGroup_1(jstatic_N76302%f_LEADING)
        jtemp52 => jtemp53%jm_addComponent_1(this%f_jLabel4)
        jtemp49 => j_layout%jm_createSequentialGroup_0()
        jtemp48 => jtemp49%jm_addContainerGap_0()
        jtemp51 => j_layout%jm_createSequentialGroup_0()
        jtemp50 => jtemp51%jm_addGroup_1(jtemp52%jm_addGroup_1(jtemp54%jm_addComponent_1(this%f_generateJButton)))
        jtemp47 => j_layout%jm_createParallelGroup_1(jstatic_N76116%f_LEADING)
        jtemp46 => jtemp47%jm_addGroup_1(jtemp48%jm_addComponent_4(this%f_jPanel1, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE()))
        jtemp43 => j_layout%jm_createSequentialGroup_0()
        jtemp42 => jtemp43%jm_addComponent_4(this%f_jPanel2, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp45 => j_layout%jm_createSequentialGroup_0()
        jtemp44 => jtemp45%jm_addGroup_1(jtemp46%jm_addGroup_1(jtemp50%jm_addGap_3(0, 0, Short_jstatic_MAX_VALUE())))
        jtemp41 => j_layout%jm_createParallelGroup_1(jstatic_N75915%f_LEADING)
        jtemp40 => jtemp41%jm_addGroup_1(jtemp42%jm_addGap_3(78, 78, 78))
        call j_layout%jm_setHorizontalGroup_1(jtemp40%jm_addGroup_1(jtemp44%jm_addContainerGap_0()))
        end associate
        associate (jstatic_N76517 => GroupLayout_jstatic_Alignment(), jstatic_N76672 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76731 => GroupLayout_jstatic_Alignment(), jstatic_N76785 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76825 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp66 => j_layout%jm_createParallelGroup_1(jstatic_N76731%f_LEADING)
        jtemp64 => j_layout%jm_createSequentialGroup_0()
        jtemp65 => jtemp66%jm_addComponent_1(this%f_generateJButton)
        jtemp63 => jtemp64%jm_addComponent_4(this%f_jPanel2, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp62 => jtemp63%jm_addPreferredGap_1(jstatic_N76672%f_RELATED)
        jtemp61 => jtemp62%jm_addGroup_1(jtemp65%jm_addComponent_1(this%f_writeOverOriginalJCheckBox))
        jtemp60 => jtemp61%jm_addPreferredGap_1(jstatic_N76785%f_RELATED)
        jtemp59 => jtemp60%jm_addComponent_1(this%f_jLabel4)
        jtemp58 => jtemp59%jm_addPreferredGap_1(jstatic_N76825%f_RELATED)
        jtemp57 => j_layout%jm_createParallelGroup_1(jstatic_N76517%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp57%jm_addGroup_1(jtemp58%jm_addComponent_4(this%f_jPanel1, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())))
        end associate
  end subroutine

  recursive subroutine CanvasImageJPanel_jm_writeOverOriginalJCheckBoxActionP_59d4f739(this, j_evt)
    class(CanvasImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine CanvasImageJPanel_jm_generateJButtonActionPerformed_1(this, j_evt)
    class(CanvasImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_process_0()
  end subroutine

  recursive subroutine CanvasImageJPanel_jm_widthReductionTextFieldActionPerformed_1(this, j_evt)
    class(CanvasImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine CanvasImageJPanel_jm_widthReductionTextField1ActionPerformed_1(this, j_evt)
    class(CanvasImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive function CanvasImageJPanel_jm_getImageProcessorInput_0(this) result(jresult)
    class(CanvasImageJPanel), target :: this
    class(ImageProcessorInput), pointer :: jresult
        jresult => this%f_imageProcessorInput
        return
  end function

  recursive subroutine CanvasImageJPanel_jm_setImageProcessorInput_1(this, j_imageProcessorInput)
    class(CanvasImageJPanel), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
        this%f_imageProcessorInput => j_imageProcessorInput
  end subroutine

  recursive subroutine CanvasImageJPanel_jm_visit_3(this, j_generatedBufferedImage, j_name, j_index)
    class(CanvasImageJPanel), target :: this
    class(BufferedImage), target, optional :: j_generatedBufferedImage
    character(len=*), intent(in) :: j_name
    integer(4), value :: j_index
    class(File), pointer :: j_file
    character(len=:), allocatable :: j_filePath
    integer(4) :: j_extensionIndex
    logical :: j_isWritten
    class(JObject), pointer :: jtemp67
    class(StringMaker), pointer :: jtemp68
    class(StringMaker), pointer :: jtemp69
    class(StringMaker), pointer :: jtemp70
    class(StringMaker), pointer :: jtemp71
    class(StringMaker), pointer :: jtemp72
    class(StringMaker), pointer :: jtemp73
    class(StringMaker), pointer :: jtemp74
    class(StringMaker), pointer :: jtemp75
    class(StringMaker), pointer :: jtemp76
    class(StringMaker), pointer :: jtemp77
    class(StringUtil), pointer :: jtemp78
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_VISIT, this, this%f_commonStrings%f_VISIT)
        this%f_result => j_generatedBufferedImage
        jtemp67 => this%jm_getParent_0()
        call jtemp67%jm_repaint_0()
        associate (jstaticref1 => this%f_imageProcessorInput%jm_getFiles_0())
        j_file => jstaticref1((j_index) + 1)
        end associate
        if ((.not. this%f_writeOverOriginalJCheckBox%jm_isSelected_0())) then
            j_filePath = j_file%jm_getAbsolutePath_0()
            j_extensionIndex = JR_indexOf(j_filePath, this%f_imageStrings%f_PNG_EXTENSION)
            jtemp72 => StringMaker_jnew_0()
            jtemp71 => jtemp72%jm_append_1(JR_substring(j_filePath, 0, j_extensionIndex))
            jtemp70 => jtemp71%jm_append_1(this%f_commonSeps%f_UNDERSCORE)
            jtemp69 => jtemp70%jm_append_1(j_name)
            jtemp68 => jtemp69%jm_append_1(this%f_imageStrings%f_PNG_EXTENSION)
            j_filePath = jtemp68%jm_toString_0()
            j_file => File_jnew_1(j_filePath)
        end if
        j_isWritten = ImageIO_jm_write_3(RenderedImage_jcast(this%f_result), this%f_imageStrings%f_PNG, j_file)
        jtemp78 => StringUtil_jm_getInstance_0()
        jtemp77 => StringMaker_jnew_0()
        jtemp76 => jtemp77%jm_append_1('File: ')
        jtemp75 => jtemp76%jm_append_1(jtemp78%jm_toString_1(j_file))
        jtemp74 => jtemp75%jm_append_1(' Wrote: ')
        jtemp73 => jtemp74%jm_appendboolean_1(j_isWritten)
        call this%f_logUtil%jm_putF_3(jtemp73%jm_toString_0(), this, this%f_commonStrings%f_RUN)
  end subroutine
end module CanvasImageJPanel_m

