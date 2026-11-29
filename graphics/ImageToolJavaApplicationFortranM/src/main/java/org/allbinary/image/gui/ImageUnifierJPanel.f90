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
module ImageUnifierJPanel_m
  use JR_m
  use BufferedImage_m
  use File_m
  use LogUtil_m
  use FileWrapperUtil_m
  use StringMaker_m
  use StringUtil_m
  use ImagePersistanceUtil_m
  use ImageProcessorInput_m
  use ImageProcessorInputCompositeInterface_m
  use ImageStrings_m
  use ImageUnifierCell_m
  use ImageUnifierProperties_m
  use ImageUnifierUtil_m
  use ImageUtil_m
  use ImagesRatioUtil_m
  use CommonPhoneStrings_m
  use CommonSeps_m
  use CommonStrings_m
  use Dimension_m
  use ActionEvent_m
  use ActionListener_m
  use KeyAdapter_m
  use KeyEvent_m
  use PropertyChangeEvent_m
  use PropertyChangeListener_m
  use Integer_m
  use Short_m
  use Double_m
  use ImageIconUnique_m
  use DefaultListModel_m
  use ImageIcon_m
  use Icon_m
  use Double_m
  implicit none

  type, extends(JPanel) :: ImageUnifierJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageStrings), pointer :: f_imageStrings => null()
    class(ImagesRatioUtil), pointer :: f_imagesRatioUtil => null()
    class(ImageProcessorInput), pointer :: f_imageProcessorInput => null()
    type(JRef), allocatable :: f_icon(:)
    class(ImageUnifierProperties), pointer :: f_imageUnifierProperties => null()
    class(BufferedImage), pointer :: f_result => null()
    logical :: f_isImageFillIn = .false.
    class(JTextField), pointer :: f_avgRatioJTextField => null()
    class(JTextField), pointer :: f_cellHeightJTextField => null()
    class(JTextField), pointer :: f_cellRatioJTextField => null()
    class(JTextField), pointer :: f_cellWidthJTextField => null()
    class(JTextField), pointer :: f_columnsJTextField => null()
    class(JButton), pointer :: f_downJButton => null()
    class(JButton), pointer :: f_fudgeItJButton => null()
    class(JList), pointer :: f_imageJList => null()
    class(JButton), pointer :: f_jButton1 => null()
    class(JButton), pointer :: f_jButton2 => null()
    class(JButton), pointer :: f_jButtonOrder => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JLabel), pointer :: f_jLabel3 => null()
    class(JLabel), pointer :: f_jLabel4 => null()
    class(JLabel), pointer :: f_jLabel5 => null()
    class(JLabel), pointer :: f_jLabel6 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JScrollPane), pointer :: f_jScrollPane1 => null()
    class(JScrollPane), pointer :: f_jScrollPane2 => null()
    class(JTextField), pointer :: f_rowsJTextField => null()
    class(JButton), pointer :: f_upJButton => null()
  contains
    procedure :: jm_init_0 => ImageUnifierJPanel_jm_init_0
    procedure :: jm_updateImage_0 => ImageUnifierJPanel_jm_updateImage_0
    procedure :: jm_updateImageWithFudgedImages_0 => ImageUnifierJPanel_jm_updateImageWithFudgedImages_0
    procedure :: jm_updateImage_1 => ImageUnifierJPanel_jm_updateImage_1
    procedure :: jm_updateOnPropertiesChange_0 => ImageUnifierJPanel_jm_updateOnPropertiesChange_0
    procedure :: jm_initComponents_0 => ImageUnifierJPanel_jm_initComponents_0
    procedure :: jm_jButton2ActionPerformed_1 => ImageUnifierJPanel_jm_jButton2ActionPerformed_1
    procedure :: jm_columnsJTextFieldKeyPressed_1 => ImageUnifierJPanel_jm_columnsJTextFieldKeyPressed_1
    procedure :: jm_columnsJTextFieldKeyTyped_1 => ImageUnifierJPanel_jm_columnsJTextFieldKeyTyped_1
    procedure :: jm_columnsJTextFieldPropertyChange_1 => ImageUnifierJPanel_jm_columnsJTextFieldPropertyChange_1
    procedure :: jm_fudgeItJButtonActionPerformed_1 => ImageUnifierJPanel_jm_fudgeItJButtonActionPerformed_1
    procedure :: jm_cellHeightJTextFieldActionPerformed_1 => ImageUnifierJPanel_jm_cellHeightJTextFieldActionPerformed_1
    procedure :: jm_cellWidthJTextFieldActionPerformed_1 => ImageUnifierJPanel_jm_cellWidthJTextFieldActionPerformed_1
    procedure :: jm_columnsJTextFieldActionPerformed_1 => ImageUnifierJPanel_jm_columnsJTextFieldActionPerformed_1
    procedure :: jm_rowsJTextFieldActionPerformed_1 => ImageUnifierJPanel_jm_rowsJTextFieldActionPerformed_1
    procedure :: jm_jButton1ActionPerformed_1 => ImageUnifierJPanel_jm_jButton1ActionPerformed_1
    procedure :: jm_downJButtonActionPerformed_1 => ImageUnifierJPanel_jm_downJButtonActionPerformed_1
    procedure :: jm_upJButtonActionPerformed_1 => ImageUnifierJPanel_jm_upJButtonActionPerformed_1
    procedure :: jm_jButtonOrderActionPerformed_1 => ImageUnifierJPanel_jm_jButtonOrderActionPerformed_1
    procedure :: jm_getImageProcessorInput_0 => ImageUnifierJPanel_jm_getImageProcessorInput_0
    procedure :: jm_setImageProcessorInput_1 => ImageUnifierJPanel_jm_setImageProcessorInput_1
  end type

  ! ImageUnifierJPanel used as a ImageProcessorInputCompositeInterface
  type, extends(ImageProcessorInputCompositeInterface) :: ImageUnifierJPanel_jas_ImageProcessorInputCompositeInterface
    class(ImageUnifierJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_getImageProcessorInput_0 => ImageUnifierJPanel_jas_ImageProcessorInputCompositeInt_f71f8ead
    procedure :: jm_setImageProcessorInput_1 => ImageUnifierJPanel_jas_ImageProcessorInputCompositeInt_c7324122
  end type


contains

  function ImageUnifierJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageUnifierJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageUnifierJPanel)
      jresult => object
    class is (ImageUnifierJPanel_jas_ImageProcessorInputCompositeInterface)
      jresult => object%jtarget
    end select
  end function

  function ImageUnifierJPanel_jas_ImageProcessorInputCompositeInt_72d5eaf3(object) result(jresult)
    class(ImageUnifierJPanel), target :: object
    class(ImageUnifierJPanel_jas_ImageProcessorInputCompositeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ImageUnifierJPanel'
    jresult%jtarget => object
  end function

  recursive function ImageUnifierJPanel_jas_ImageProcessorInputCompositeInt_f71f8ead(this) result(jresult)
    class(ImageUnifierJPanel_jas_ImageProcessorInputCompositeInterface), target :: this
    class(ImageProcessorInput), pointer :: jresult
    jresult => this%jtarget%jm_getImageProcessorInput_0()
  end function

  recursive subroutine ImageUnifierJPanel_jas_ImageProcessorInputCompositeInt_c7324122(this, j_imageProcessorInput)
    class(ImageUnifierJPanel_jas_ImageProcessorInputCompositeInterface), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    call this%jtarget%jm_setImageProcessorInput_1(j_imageProcessorInput)
  end subroutine

  recursive function ImageUnifierJPanel_jnew_1(j_imageProcessorInput) result(this)
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    class(ImageUnifierJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageUnifierJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_imageStrings => ImageStrings_jm_getInstance_0()
    this%f_imagesRatioUtil => ImagesRatioUtil_jm_getInstance_0()
    
    
    
    
    this%f_isImageFillIn = .true.
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
        call this%jm_setImageProcessorInput_1(j_imageProcessorInput)
  end function

  recursive subroutine ImageUnifierJPanel_jm_init_0(this)
    class(ImageUnifierJPanel), target :: this
    class(ImageProcessorInput), pointer :: j_imageProcessorInput
    type(JRef), allocatable :: j_bufferedImageArray(:)
    class(DefaultListModel), pointer :: j_defaultListModel
    real(8) :: j_width
    real(8) :: j_height
    integer(4) :: j_newWidth
    real(8) :: j_oldRatio
    integer(4) :: j_newHeight
    class(BufferedImage), pointer :: j_iconBufferedImage
    integer(4) :: j_index
    class(ImageUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_imageProcessorInput => this%jm_getImageProcessorInput_0()
            j_bufferedImageArray = j_imageProcessorInput%jm_getBufferedImageArray_0()
            this%f_icon = JR_newRefArray(size(j_bufferedImageArray, 1))
            j_defaultListModel => DefaultListModel_jnew_0()
            j_index = 0
            do while ((j_index < size(j_bufferedImageArray, 1)))
                associate (jstaticref1 => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v))
                j_width = jstaticref1%jm_getWidth_0()
                end associate
                associate (jstaticref2 => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v))
                j_height = jstaticref2%jm_getHeight_0()
                end associate
                j_newWidth = 52
                j_oldRatio = (j_width / j_height)
                j_newHeight = JR_d2i(real(((real(j_newWidth, 8) / j_oldRatio)), 8))
                jtemp1 => ImageUtil_jm_getInstance_0()
                j_iconBufferedImage => jtemp1%jm_createBufferedImage_4(BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v), j_newWidth, j_newHeight, .true.)
                this%f_icon((j_index) + 1)%v => ImageIconUnique_jnew_2(j_iconBufferedImage, j_index)
                call j_defaultListModel%jm_addElement_1(ImageIconUnique_jcast(this%f_icon((j_index) + 1)%v))
                j_index = j_index + 1
            end do
            call this%f_imageJList%jm_setModel_1(j_defaultListModel)
            call this%jm_updateOnPropertiesChange_0()
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_updateImage_0(this)
    class(ImageUnifierJPanel), target :: this
    type(JRef), allocatable :: j_bufferedImageArray(:)
    type(JRef), allocatable :: j_tempBufferedImageArray(:)
    class(ImageIconUnique), pointer :: j_indexedImageIcon
    class(BufferedImage), pointer :: j_bufferedImage
    integer(4) :: j_index
    integer(4) :: j_totalImages
    real(8) :: j_averageRatio
    character(len=:), allocatable :: j_averageRatioString
    class(ImageProcessorInput), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(ImageUtil), pointer :: jtemp4
    class(ImageUnifierCell), pointer :: jtemp5
    class(ImageUnifierCell), pointer :: jtemp6
    real(8) :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp2 => this%jm_getImageProcessorInput_0()
            j_bufferedImageArray = jtemp2%jm_getBufferedImageArray_0()
            j_tempBufferedImageArray = JR_newRefArray(size(j_bufferedImageArray, 1))
            j_index = 0
            do while ((j_index < size(j_bufferedImageArray, 1)))
                jtemp3 => this%f_imageJList%jm_getModel_0()
                j_indexedImageIcon => ImageIconUnique_jcast(jtemp3%jm_getElementAt_1(j_index))
                jtemp5 => this%f_imageUnifierProperties%jm_getImageUnifierCell_0()
                jtemp6 => this%f_imageUnifierProperties%jm_getImageUnifierCell_0()
                jtemp4 => ImageUtil_jm_getInstance_0()
                j_bufferedImage => jtemp4%jm_createBufferedImage_4(BufferedImage_jcast(j_bufferedImageArray((j_indexedImageIcon%jm_getId_0()) + 1)%v), jtemp5%jm_getWidth_0(), jtemp6%jm_getHeight_0(), .false.)
                j_tempBufferedImageArray((j_index) + 1)%v => j_bufferedImage
                j_index = j_index + 1
            end do
            j_totalImages = (this%f_imageUnifierProperties%jm_getRows_0() * this%f_imageUnifierProperties%jm_getColumns_0())
            j_averageRatio = this%f_imagesRatioUtil%jm_getAverage_2(j_tempBufferedImageArray, j_totalImages)
            jtemp7 = j_averageRatio
            j_averageRatioString = jtemp7%jm_toString_0()
            if ((len(j_averageRatioString) > 4)) then
                j_averageRatioString = JR_substring(j_averageRatioString, 0, 4)
            end if
            call this%f_avgRatioJTextField%jm_setText_1(j_averageRatioString)
            call this%f_fudgeItJButton%jm_setEnabled_1(.false.)
            if ((.not. this%f_imagesRatioUtil%jm_isEqual_2(j_tempBufferedImageArray, j_totalImages))) then
                if (this%f_isImageFillIn) then
                    call this%f_fudgeItJButton%jm_setEnabled_1(.true.)
                end if
            end if
            call this%jm_updateImage_1(j_tempBufferedImageArray)
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_updateImageWithFudgedImages_0(this)
    class(ImageUnifierJPanel), target :: this
    type(JRef), allocatable :: j_bufferedImageArray(:)
    type(JRef), allocatable :: j_tempBufferedImageArray(:)
    class(ImageIconUnique), pointer :: j_indexedImageIcon
    class(BufferedImage), pointer :: j_bufferedImage
    integer(4) :: j_index
    integer(4) :: j_totalImages
    real(8) :: j_averageRatio
    type(JRef), allocatable :: j_fudgedBufferedImageArray(:)
    class(ImageProcessorInput), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(ImageUtil), pointer :: jtemp10
    class(ImageUnifierCell), pointer :: jtemp11
    class(ImageUnifierCell), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp8 => this%jm_getImageProcessorInput_0()
            j_bufferedImageArray = jtemp8%jm_getBufferedImageArray_0()
            j_tempBufferedImageArray = JR_newRefArray(size(j_bufferedImageArray, 1))
            j_index = 0
            do while ((j_index < size(j_bufferedImageArray, 1)))
                jtemp9 => this%f_imageJList%jm_getModel_0()
                j_indexedImageIcon => ImageIconUnique_jcast(jtemp9%jm_getElementAt_1(j_index))
                jtemp11 => this%f_imageUnifierProperties%jm_getImageUnifierCell_0()
                jtemp12 => this%f_imageUnifierProperties%jm_getImageUnifierCell_0()
                jtemp10 => ImageUtil_jm_getInstance_0()
                j_bufferedImage => jtemp10%jm_createBufferedImage_4(BufferedImage_jcast(j_bufferedImageArray((j_indexedImageIcon%jm_getId_0()) + 1)%v), jtemp11%jm_getWidth_0(), jtemp12%jm_getHeight_0(), .false.)
                j_tempBufferedImageArray((j_index) + 1)%v => j_bufferedImage
                j_index = j_index + 1
            end do
            j_totalImages = (this%f_imageUnifierProperties%jm_getRows_0() * this%f_imageUnifierProperties%jm_getColumns_0())
            j_averageRatio = this%f_imagesRatioUtil%jm_getAverage_2(j_tempBufferedImageArray, j_totalImages)
            j_fudgedBufferedImageArray = this%f_imagesRatioUtil%jm_fudge_3(j_tempBufferedImageArray, j_totalImages, j_averageRatio)
            call this%jm_updateImage_1(j_fudgedBufferedImageArray)
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_updateImage_1(this, j_tempBufferedImageArray)
    class(ImageUnifierJPanel), target :: this
    type(JRef) :: j_tempBufferedImageArray(:)
    class(Icon), pointer :: j_image
    class(JLabel), pointer :: j_label
    class(ImageUnifierUtil), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp13 => ImageUnifierUtil_jm_getInstance_0()
        this%f_result => jtemp13%jm_getImage_2(j_tempBufferedImageArray, this%f_imageUnifierProperties)
        j_image => ImageIcon_jnew_1(this%f_result)
        j_label => JLabel_jnew_1(j_image)
        jtemp14 => this%f_jScrollPane2%jm_getViewport_0()
        jdiscardBoolean = jtemp14%jm_add_1(j_label)
        call this%jm_updateUI_0()
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_updateOnPropertiesChange_0(this)
    class(ImageUnifierJPanel), target :: this
    class(ImageUnifierCell), pointer :: j_imageUnifierCell
    real(8) :: j_cellRatio
    character(len=:), allocatable :: j_cellRatioString
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    real(8) :: jtemp19
    logical :: jsc_N79474
    logical :: jsc_N79478
    logical :: jsc_N79482
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp15 => this%f_rowsJTextField%jm_getText_0()
        jsc_N79482 = (jtemp15%jm_length_0() > 0)
        if (jsc_N79482) then
            jtemp16 => this%f_columnsJTextField%jm_getText_0()
            jsc_N79482 = (jtemp16%jm_length_0() > 0)
        end if
        jsc_N79478 = jsc_N79482
        if (jsc_N79478) then
            jtemp17 => this%f_cellWidthJTextField%jm_getText_0()
            jsc_N79478 = (jtemp17%jm_length_0() > 0)
        end if
        jsc_N79474 = jsc_N79478
        if (jsc_N79474) then
            jtemp18 => this%f_cellHeightJTextField%jm_getText_0()
            jsc_N79474 = (jtemp18%jm_length_0() > 0)
        end if
        if (jsc_N79474) then
            this%f_imageUnifierProperties => ImageUnifierProperties_jnew_0()
            call this%f_imageUnifierProperties%jm_setRows_1(this%f_rowsJTextField%jm_getText_0())
            call this%f_imageUnifierProperties%jm_setColumns_1(this%f_columnsJTextField%jm_getText_0())
            j_imageUnifierCell => ImageUnifierCell_jnew_2(this%f_cellWidthJTextField%jm_getText_0(), this%f_cellHeightJTextField%jm_getText_0())
            call this%f_imageUnifierProperties%jm_setImageUnifierCell_1(j_imageUnifierCell)
            j_cellRatio = ((real(j_imageUnifierCell%jm_getWidth_0(), 8) / j_imageUnifierCell%jm_getHeight_0()))
            jtemp19 = j_cellRatio
            j_cellRatioString = jtemp19%jm_toString_0()
            if ((len(j_cellRatioString) > 4)) then
                j_cellRatioString = JR_substring(j_cellRatioString, 0, 4)
            end if
            call this%f_cellRatioJTextField%jm_setText_1(j_cellRatioString)
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_initComponents_0(this)
    class(ImageUnifierJPanel), target :: this
    class(CommonPhoneStrings), pointer :: j_commonPhoneStrings
    class(GroupLayout), pointer :: j_jPanel1Layout
    class(GroupLayout), pointer :: j_layout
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
    class(JObject), pointer :: jtemp71
    class(JObject), pointer :: jtemp72
    class(JObject), pointer :: jtemp73
    class(JObject), pointer :: jtemp74
    class(JObject), pointer :: jtemp75
    class(JObject), pointer :: jtemp76
    class(JObject), pointer :: jtemp77
    class(JObject), pointer :: jtemp78
    class(JObject), pointer :: jtemp79
    class(JObject), pointer :: jtemp80
    class(JObject), pointer :: jtemp81
    class(JObject), pointer :: jtemp82
    class(JObject), pointer :: jtemp83
    class(JObject), pointer :: jtemp84
    class(JObject), pointer :: jtemp85
    class(JObject), pointer :: jtemp86
    class(JObject), pointer :: jtemp87
    class(JObject), pointer :: jtemp88
    class(JObject), pointer :: jtemp89
    class(JObject), pointer :: jtemp90
    class(JObject), pointer :: jtemp91
    class(JObject), pointer :: jtemp92
    class(JObject), pointer :: jtemp93
    class(JObject), pointer :: jtemp94
    class(JObject), pointer :: jtemp95
    class(JObject), pointer :: jtemp96
    class(JObject), pointer :: jtemp97
    class(JObject), pointer :: jtemp98
    class(JObject), pointer :: jtemp99
    class(JObject), pointer :: jtemp100
    class(JObject), pointer :: jtemp101
    class(JObject), pointer :: jtemp102
    class(JObject), pointer :: jtemp103
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonPhoneStrings => CommonPhoneStrings_jm_getInstance_0()
        this%f_jScrollPane1 => JScrollPane_jnew_0()
        this%f_imageJList => JList_jnew_0()
        this%f_jScrollPane2 => JScrollPane_jnew_0()
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_jButton1 => JButton_jnew_0()
        this%f_upJButton => JButton_jnew_0()
        this%f_downJButton => JButton_jnew_0()
        this%f_fudgeItJButton => JButton_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        this%f_columnsJTextField => JTextField_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        this%f_rowsJTextField => JTextField_jnew_0()
        this%f_jLabel3 => JLabel_jnew_0()
        this%f_cellWidthJTextField => JTextField_jnew_0()
        this%f_jLabel4 => JLabel_jnew_0()
        this%f_cellHeightJTextField => JTextField_jnew_0()
        this%f_jLabel5 => JLabel_jnew_0()
        this%f_cellRatioJTextField => JTextField_jnew_0()
        this%f_jLabel6 => JLabel_jnew_0()
        this%f_avgRatioJTextField => JTextField_jnew_0()
        this%f_jButton2 => JButton_jnew_0()
        this%f_jButtonOrder => JButton_jnew_0()
        call this%jm_setMinimumSize_1(Dimension_jnew_2(500, 375))
        call this%jm_setPreferredSize_1(Dimension_jnew_2(0, 0))
        call this%f_imageJList%jm_setMinimumSize_1(Dimension_jnew_2(50, 0))
        call this%f_jScrollPane1%jm_setViewportView_1(this%f_imageJList)
        call this%f_jButton1%jm_setText_1('Save')
        call this%f_jButton1%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_upJButton%jm_setText_1('Up')
        call this%f_upJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_downJButton%jm_setText_1('Down')
        call this%f_downJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_fudgeItJButton%jm_setText_1('Fudge It!')
        call this%f_fudgeItJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel2%jm_setText_1('Columns:')
        call this%f_columnsJTextField%jm_setText_1(j_commonPhoneStrings%f_TWO)
        call this%f_columnsJTextField%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_columnsJTextField%jm_addPropertyChangeListener_1(PropertyChangeListener_jnew_0())
        call this%f_columnsJTextField%jm_addKeyListener_1(KeyAdapter_jnew_0())
        call this%f_jLabel1%jm_setText_1('Rows:')
        call this%f_rowsJTextField%jm_setText_1(j_commonPhoneStrings%f_TWO)
        call this%f_rowsJTextField%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel3%jm_setText_1('Cell Width:')
        call this%f_cellWidthJTextField%jm_setText_1('200')
        call this%f_cellWidthJTextField%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel4%jm_setText_1('Cell Height:')
        call this%f_cellHeightJTextField%jm_setText_1('150')
        call this%f_cellHeightJTextField%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel5%jm_setText_1('Cell Ratio:')
        call this%f_cellRatioJTextField%jm_setEditable_1(.false.)
        call this%f_jLabel6%jm_setText_1('Avg Image Ratio:')
        call this%f_avgRatioJTextField%jm_setEditable_1(.false.)
        call this%f_jButton2%jm_setText_1(this%f_commonStrings%f_UPDATE)
        call this%f_jButton2%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jButtonOrder%jm_setText_1('Order')
        call this%f_jButtonOrder%jm_addActionListener_1(ActionListener_jnew_0())
        j_jPanel1Layout => GroupLayout_jnew_1(this%f_jPanel1)
        call this%f_jPanel1%jm_setLayout_1(j_jPanel1Layout)
        associate (jstatic_N83244 => GroupLayout_jstatic_Alignment(), jstatic_N83272 => GroupLayout_jstatic_Alignment(), jstatic_N83451 => GroupLayout_jstatic_Alignment(), jstatic_N83614 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N83720 => GroupLayout_jstatic_Alignment(), jstatic_N83784 => GroupLayout_jstatic_Alignment(), jstatic_N83852 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N83902 => GroupLayout_jstatic_Alignment(), jstatic_N83970 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N84028 => GroupLayout_jstatic_Alignment(), jstatic_N84100 => GroupLayout_jstatic_Alignment(), jstatic_N84172 => GroupLayout_jstatic_Alignment(), jstatic_N84244 => GroupLayout_jstatic_Alignment(), jstatic_N84316 => GroupLayout_jstatic_Alignment(), jstatic_N84388 => GroupLayout_jstatic_Alignment(), jstatic_N84460 => GroupLayout_jstatic_Alignment(), jstatic_N84524 => GroupLayout_jstatic_Alignment(), jstatic_N84618 => GroupLayout_jstatic_Alignment(), jstatic_N84672 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N84731 => GroupLayout_jstatic_Alignment())
        jtemp40 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp39 => jtemp40%jm_addComponent_4(this%f_upJButton, GroupLayout_jstatic_PREFERRED_SIZE(), 71, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp38 => jtemp39%jm_addPreferredGap_3(jstatic_N83614%f_RELATED, 10, Short_jstatic_MAX_VALUE())
        jtemp37 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N83451%f_TRAILING)
        jtemp42 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp36 => jtemp37%jm_addComponent_4(this%f_jButton1, GroupLayout_jstatic_DEFAULT_SIZE(), 151, Short_jstatic_MAX_VALUE())
        jtemp41 => jtemp42%jm_addComponent_1(this%f_jLabel3)
        jtemp44 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp35 => jtemp36%jm_addGroup_1(jtemp38%jm_addComponent_4(this%f_downJButton, GroupLayout_jstatic_PREFERRED_SIZE(), 70, GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp43 => jtemp44%jm_addComponent_1(this%f_jLabel4)
        jtemp34 => jtemp35%jm_addComponent_5(this%f_fudgeItJButton, jstatic_N83720%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 151, Short_jstatic_MAX_VALUE())
        jtemp33 => jtemp34%jm_addGroup_2(jstatic_N83784%f_LEADING, jtemp41%jm_addPreferredGap_3(jstatic_N83852%f_RELATED, 99, GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp32 => jtemp33%jm_addGroup_2(jstatic_N83902%f_LEADING, jtemp43%jm_addPreferredGap_3(jstatic_N83970%f_RELATED, 96, GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp49 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N84618%f_LEADING)
        jtemp53 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp31 => jtemp32%jm_addComponent_5(this%f_avgRatioJTextField, jstatic_N84028%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 151, Short_jstatic_MAX_VALUE())
        jtemp48 => jtemp49%jm_addComponent_1(this%f_jLabel2)
        jtemp52 => jtemp53%jm_addComponent_4(this%f_columnsJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 102, Short_jstatic_MAX_VALUE())
        jtemp30 => jtemp31%jm_addComponent_5(this%f_jLabel6, jstatic_N84100%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 151, Short_jstatic_MAX_VALUE())
        jtemp51 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N84731%f_LEADING)
        jtemp29 => jtemp30%jm_addComponent_5(this%f_cellRatioJTextField, jstatic_N84172%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 151, Short_jstatic_MAX_VALUE())
        jtemp47 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp50 => jtemp51%jm_addComponent_4(this%f_rowsJTextField, GroupLayout_jstatic_DEFAULT_SIZE(), 103, Short_jstatic_MAX_VALUE())
        jtemp28 => jtemp29%jm_addComponent_5(this%f_jLabel5, jstatic_N84244%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 151, Short_jstatic_MAX_VALUE())
        jtemp46 => jtemp47%jm_addGroup_1(jtemp48%jm_addComponent_1(this%f_jLabel1))
        jtemp27 => jtemp28%jm_addComponent_5(this%f_cellHeightJTextField, jstatic_N84316%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 151, Short_jstatic_MAX_VALUE())
        jtemp45 => jtemp46%jm_addPreferredGap_1(jstatic_N84672%f_RELATED)
        jtemp26 => jtemp27%jm_addComponent_5(this%f_cellWidthJTextField, jstatic_N84388%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 151, Short_jstatic_MAX_VALUE())
        jtemp25 => jtemp26%jm_addComponent_5(this%f_jButton2, jstatic_N84460%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 151, Short_jstatic_MAX_VALUE())
        jtemp24 => jtemp25%jm_addGroup_2(jstatic_N84524%f_LEADING, jtemp45%jm_addGroup_1(jtemp50%jm_addGroup_1(jtemp52%jm_addGap_3(1, 1, 1))))
        jtemp23 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp22 => jtemp23%jm_addContainerGap_0()
        jtemp21 => jtemp22%jm_addGroup_1(jtemp24%jm_addComponent_4(this%f_jButtonOrder, GroupLayout_jstatic_DEFAULT_SIZE(), 151, Short_jstatic_MAX_VALUE()))
        jtemp20 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N83244%f_LEADING)
        call j_jPanel1Layout%jm_setHorizontalGroup_1(jtemp20%jm_addGroup_2(jstatic_N83272%f_TRAILING, jtemp21%jm_addContainerGap_0()))
        end associate
        associate (jstatic_N85007 => GroupLayout_jstatic_Alignment(), jstatic_N85283 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N85342 => GroupLayout_jstatic_Alignment(), jstatic_N85396 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N85436 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N85476 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N85535 => GroupLayout_jstatic_Alignment(), jstatic_N85637 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N85696 => GroupLayout_jstatic_Alignment(), jstatic_N85798 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N85838 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N85926 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N85966 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N86054 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N86094 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N86134 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N86282 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp85 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp87 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N85342%f_BASELINE)
        jtemp84 => jtemp85%jm_addContainerGap_0()
        jtemp86 => jtemp87%jm_addComponent_1(this%f_upJButton)
        jtemp83 => jtemp84%jm_addComponent_1(this%f_jButton1)
        jtemp82 => jtemp83%jm_addPreferredGap_1(jstatic_N85283%f_RELATED)
        jtemp81 => jtemp82%jm_addGroup_1(jtemp86%jm_addComponent_1(this%f_downJButton))
        jtemp80 => jtemp81%jm_addPreferredGap_1(jstatic_N85396%f_RELATED)
        jtemp79 => jtemp80%jm_addComponent_1(this%f_jButtonOrder)
        jtemp89 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N85535%f_BASELINE)
        jtemp78 => jtemp79%jm_addPreferredGap_1(jstatic_N85436%f_RELATED)
        jtemp88 => jtemp89%jm_addComponent_1(this%f_jLabel2)
        jtemp77 => jtemp78%jm_addComponent_1(this%f_fudgeItJButton)
        jtemp91 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N85696%f_BASELINE)
        jtemp76 => jtemp77%jm_addPreferredGap_1(jstatic_N85476%f_RELATED)
        jtemp90 => jtemp91%jm_addComponent_1(this%f_jLabel1)
        jtemp75 => jtemp76%jm_addGroup_1(jtemp88%jm_addComponent_4(this%f_columnsJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp74 => jtemp75%jm_addPreferredGap_1(jstatic_N85637%f_RELATED)
        jtemp73 => jtemp74%jm_addGroup_1(jtemp90%jm_addComponent_4(this%f_rowsJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp72 => jtemp73%jm_addPreferredGap_1(jstatic_N85798%f_RELATED)
        jtemp71 => jtemp72%jm_addComponent_1(this%f_jLabel3)
        jtemp70 => jtemp71%jm_addPreferredGap_1(jstatic_N85838%f_RELATED)
        jtemp69 => jtemp70%jm_addComponent_4(this%f_cellWidthJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp68 => jtemp69%jm_addPreferredGap_1(jstatic_N85926%f_RELATED)
        jtemp67 => jtemp68%jm_addComponent_1(this%f_jLabel4)
        jtemp66 => jtemp67%jm_addPreferredGap_1(jstatic_N85966%f_RELATED)
        jtemp65 => jtemp66%jm_addComponent_4(this%f_cellHeightJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp64 => jtemp65%jm_addPreferredGap_1(jstatic_N86054%f_RELATED)
        jtemp63 => jtemp64%jm_addComponent_1(this%f_jButton2)
        jtemp62 => jtemp63%jm_addPreferredGap_1(jstatic_N86094%f_RELATED)
        jtemp61 => jtemp62%jm_addComponent_1(this%f_jLabel5)
        jtemp60 => jtemp61%jm_addPreferredGap_3(jstatic_N86134%f_RELATED, GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp59 => jtemp60%jm_addComponent_4(this%f_cellRatioJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp58 => jtemp59%jm_addGap_3(7, 7, 7)
        jtemp57 => jtemp58%jm_addComponent_1(this%f_jLabel6)
        jtemp56 => jtemp57%jm_addPreferredGap_1(jstatic_N86282%f_RELATED)
        jtemp55 => jtemp56%jm_addComponent_4(this%f_avgRatioJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp54 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N85007%f_LEADING)
        call j_jPanel1Layout%jm_setVerticalGroup_1(jtemp54%jm_addGroup_1(jtemp55%jm_addGap_3(66, 66, 66)))
        end associate
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N86504 => GroupLayout_jstatic_Alignment(), jstatic_N86633 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N86721 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp97 => j_layout%jm_createSequentialGroup_0()
        jtemp96 => jtemp97%jm_addComponent_4(this%f_jScrollPane1, GroupLayout_jstatic_PREFERRED_SIZE(), 84, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp95 => jtemp96%jm_addPreferredGap_1(jstatic_N86633%f_RELATED)
        jtemp94 => jtemp95%jm_addComponent_4(this%f_jPanel1, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp93 => jtemp94%jm_addPreferredGap_1(jstatic_N86721%f_RELATED)
        jtemp92 => j_layout%jm_createParallelGroup_1(jstatic_N86504%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp92%jm_addGroup_1(jtemp93%jm_addComponent_4(this%f_jScrollPane2, GroupLayout_jstatic_DEFAULT_SIZE(), 527, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N86844 => GroupLayout_jstatic_Alignment(), jstatic_N86872 => GroupLayout_jstatic_Alignment(), jstatic_N86966 => GroupLayout_jstatic_Alignment(), jstatic_N87002 => GroupLayout_jstatic_Alignment(), jstatic_N87062 => GroupLayout_jstatic_Alignment(), jstatic_N87134 => GroupLayout_jstatic_Alignment())
        jtemp103 => j_layout%jm_createParallelGroup_1(jstatic_N86966%f_TRAILING)
        jtemp102 => jtemp103%jm_addComponent_5(this%f_jPanel1, jstatic_N87002%f_LEADING, 0, 445, Short_jstatic_MAX_VALUE())
        jtemp101 => jtemp102%jm_addComponent_5(this%f_jScrollPane2, jstatic_N87062%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 445, Short_jstatic_MAX_VALUE())
        jtemp100 => j_layout%jm_createSequentialGroup_0()
        jtemp99 => jtemp100%jm_addGroup_1(jtemp101%jm_addComponent_5(this%f_jScrollPane1, jstatic_N87134%f_LEADING, GroupLayout_jstatic_DEFAULT_SIZE(), 445, Short_jstatic_MAX_VALUE()))
        jtemp98 => j_layout%jm_createParallelGroup_1(jstatic_N86844%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp98%jm_addGroup_2(jstatic_N86872%f_TRAILING, jtemp99%jm_addContainerGap_0()))
        end associate
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_jButton2ActionPerformed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateOnPropertiesChange_0()
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_columnsJTextFieldKeyPressed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(KeyEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_columnsJTextFieldKeyTyped_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(KeyEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_columnsJTextFieldPropertyChange_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(PropertyChangeEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_fudgeItJButtonActionPerformed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateImageWithFudgedImages_0()
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_cellHeightJTextFieldActionPerformed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateOnPropertiesChange_0()
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_cellWidthJTextFieldActionPerformed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateOnPropertiesChange_0()
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_columnsJTextFieldActionPerformed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateOnPropertiesChange_0()
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_rowsJTextFieldActionPerformed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateOnPropertiesChange_0()
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_jButton1ActionPerformed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    type(JRef), allocatable :: j_fileArray(:)
    class(File), pointer :: j_file
    character(len=:), allocatable :: j_filePath
    integer(4) :: j_extensionIndex
    class(File), pointer :: j_outputFile
    class(StringMaker), pointer :: jtemp104
    class(StringMaker), pointer :: jtemp105
    class(StringMaker), pointer :: jtemp106
    class(StringMaker), pointer :: jtemp107
    class(StringMaker), pointer :: jtemp108
    class(StringMaker), pointer :: jtemp109
    class(StringMaker), pointer :: jtemp110
    class(StringMaker), pointer :: jtemp111
    class(CommonSeps), pointer :: jtemp112
    class(StringUtil), pointer :: jtemp113
    class(ImagePersistanceUtil), pointer :: jtemp114
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_fileArray = this%f_imageProcessorInput%jm_getFiles_0()
            j_file => File_jcast(j_fileArray((0) + 1)%v)
            j_filePath = j_file%jm_getAbsolutePath_0()
            j_extensionIndex = JR_indexOf(j_filePath, this%f_imageStrings%f_PNG_EXTENSION)
            jtemp112 => CommonSeps_jm_getInstance_0()
            jtemp111 => StringMaker_jnew_0()
            jtemp110 => jtemp111%jm_append_1(JR_substring(j_filePath, 0, j_extensionIndex))
            jtemp109 => jtemp110%jm_append_1(jtemp112%f_UNDERSCORE)
            jtemp108 => jtemp109%jm_appendint_1(this%f_imageUnifierProperties%jm_getColumns_0())
            jtemp107 => jtemp108%jm_append_1('_By_')
            jtemp106 => jtemp107%jm_appendint_1(this%f_imageUnifierProperties%jm_getRows_0())
            jtemp105 => jtemp106%jm_append_1('_Unified')
            jtemp104 => jtemp105%jm_append_1(this%f_imageStrings%f_PNG_EXTENSION)
            j_filePath = jtemp104%jm_toString_0()
            jtemp113 => StringUtil_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(('New File Path: ' // j_filePath), this, jtemp113%f_EMPTY_STRING)
            j_outputFile => File_jnew_1(j_filePath)
            jtemp114 => ImagePersistanceUtil_jm_getInstance_0()
            call jtemp114%jm_saveWithBatik_2(FileWrapperUtil_jm_wrapFile_1(j_outputFile), this%f_result)
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_downJButtonActionPerformed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    integer(4) :: j_index
    class(DefaultListModel), pointer :: j_defaultListModel
    class(ImageIconUnique), pointer :: j_indexedImageIcon
    logical :: jsc_N88820
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = this%f_imageJList%jm_getSelectedIndex_0()
        j_defaultListModel => DefaultListModel_jcast(this%f_imageJList%jm_getModel_0())
        jsc_N88820 = (j_index >= 0)
        if (jsc_N88820) then
            jsc_N88820 = ((j_index + 1) < j_defaultListModel%jm_size_0())
        end if
        if (jsc_N88820) then
            j_indexedImageIcon => ImageIconUnique_jcast(j_defaultListModel%jm_remove_1(j_index))
            call j_defaultListModel%jm_insertElementAt_2(j_indexedImageIcon, (j_index + 1))
            call this%f_imageJList%jm_setSelectedIndex_1((j_index + 1))
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_upJButtonActionPerformed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    integer(4) :: j_index
    class(DefaultListModel), pointer :: j_defaultListModel
    class(ImageIconUnique), pointer :: j_indexedImageIcon
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = this%f_imageJList%jm_getSelectedIndex_0()
        if ((j_index > 0)) then
            j_defaultListModel => DefaultListModel_jcast(this%f_imageJList%jm_getModel_0())
            j_indexedImageIcon => ImageIconUnique_jcast(j_defaultListModel%jm_remove_1(j_index))
            call j_defaultListModel%jm_insertElementAt_2(j_indexedImageIcon, (j_index - 1))
            call this%f_imageJList%jm_setSelectedIndex_1((j_index - 1))
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine ImageUnifierJPanel_jm_jButtonOrderActionPerformed_1(this, j_evt)
    class(ImageUnifierJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(DefaultListModel), pointer :: j_defaultListModel
    integer(4) :: j_size
    integer(4) :: j_last
    class(ImageIconUnique), pointer :: j_indexedImageIcon
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_defaultListModel => DefaultListModel_jcast(this%f_imageJList%jm_getModel_0())
        j_size = j_defaultListModel%jm_size_0()
        j_last = (j_size - 1)
        j_index = j_last
        do while ((j_index >= 0))
            j_indexedImageIcon => ImageIconUnique_jcast(j_defaultListModel%jm_remove_1(j_last))
            call j_defaultListModel%jm_insertElementAt_2(j_indexedImageIcon, (j_last - j_index))
            j_index = j_index - 1
        end do
        if ((j_size > 0)) then
            call this%f_imageJList%jm_setSelectedIndex_1(0)
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive function ImageUnifierJPanel_jm_getImageProcessorInput_0(this) result(jresult)
    class(ImageUnifierJPanel), target :: this
    class(ImageProcessorInput), pointer :: jresult
        jresult => this%f_imageProcessorInput
        return
  end function

  recursive subroutine ImageUnifierJPanel_jm_setImageProcessorInput_1(this, j_imageProcessorInput)
    class(ImageUnifierJPanel), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_imageProcessorInput => j_imageProcessorInput
        call this%jm_init_0()
  end subroutine
end module ImageUnifierJPanel_m

