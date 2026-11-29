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
module ImageJPanel_m
  use JR_m
  use BufferedImage_m
  use CanvasStrings_m
  use LogUtil_m
  use CommonStrings_m
  use Short_m
  use Graphics_m
  implicit none

  type, extends(JPanel) :: ImageJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CanvasStrings), pointer :: f_canvasStrings => null()
    logical :: f_isDrawn = .false.
    class(BufferedImage), pointer :: f_bufferedImage => null()
  contains
    procedure :: jm_paint_1 => ImageJPanel_jm_paint_1
    procedure :: jm_initComponents_0 => ImageJPanel_jm_initComponents_0
  end type


contains

  function ImageJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageJPanel)
      jresult => object
    end select
  end function

  recursive function ImageJPanel_jnew_1(j_bufferedImage) result(this)
    class(BufferedImage), target, optional :: j_bufferedImage
    class(ImageJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_canvasStrings => CanvasStrings_jm_getInstance_0()
    this%f_isDrawn = .false.
    
        call this%jm_initComponents_0()
        this%f_bufferedImage => j_bufferedImage
        call this%jm_setSize_2(this%f_bufferedImage%jm_getWidth_1(null()), this%f_bufferedImage%jm_getHeight_1(null()))
  end function

  recursive subroutine ImageJPanel_jm_paint_1(this, j_graphics)
    class(ImageJPanel), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_isDrawn)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_canvasStrings%f_PAINT)
            call j_graphics%jm_drawImage_6(this%f_bufferedImage, 0, 0, this%f_bufferedImage%jm_getWidth_1(null()), this%f_bufferedImage%jm_getHeight_1(null()), null())
            this%f_isDrawn = .true.
        end if
  end subroutine

  recursive subroutine ImageJPanel_jm_initComponents_0(this)
    class(ImageJPanel), target :: this
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N69142 => GroupLayout_jstatic_Alignment())
        jtemp1 => j_layout%jm_createParallelGroup_1(jstatic_N69142%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp1%jm_addGap_3(0, 400, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N69243 => GroupLayout_jstatic_Alignment())
        jtemp2 => j_layout%jm_createParallelGroup_1(jstatic_N69243%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp2%jm_addGap_3(0, 300, Short_jstatic_MAX_VALUE()))
        end associate
  end subroutine
end module ImageJPanel_m

