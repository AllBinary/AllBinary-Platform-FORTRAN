! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.layer.item
module RTSLayerTextAnimation_m
  use JR_m
  use Font_m
  use Graphics_m
  use Image_m
  use Animation_m
  use MyFontProcessor_m
  use UpdateMyFontInterface_m
  use UpdateMyFontProcessor_m
  implicit none

  type, extends(Animation) :: RTSLayerTextAnimation
    class(Image), pointer :: f_image => null()
    character(len=:), allocatable :: f_text
    class(MyFontProcessor), pointer :: f_myFontProcessor => null()
    integer(4) :: f_fontHeight = 0
  contains
    procedure :: jm_updateMeasurement_1 => RTSLayerTextAnimation_jm_updateMeasurement_1
    procedure :: jm_paintXY_3 => RTSLayerTextAnimation_jm_paintXY_3
  end type

  ! RTSLayerTextAnimation used as a UpdateMyFontInterface
  type, extends(UpdateMyFontInterface) :: RTSLayerTextAnimation_jas_UpdateMyFontInterface
    class(RTSLayerTextAnimation), pointer :: jtarget => null()
  contains
    procedure :: jm_updateMeasurement_1 => RTSLayerTextAnimation_jas_UpdateMyFontInterface_jm_upd_f05a56be
  end type


contains

  function RTSLayerTextAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerTextAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerTextAnimation)
      jresult => object
    class is (RTSLayerTextAnimation_jas_UpdateMyFontInterface)
      jresult => object%jtarget
    end select
  end function

  function RTSLayerTextAnimation_jas_UpdateMyFontInterface_jnew(object) result(jresult)
    class(RTSLayerTextAnimation), target :: object
    class(RTSLayerTextAnimation_jas_UpdateMyFontInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RTSLayerTextAnimation'
    jresult%jtarget => object
  end function

  recursive subroutine RTSLayerTextAnimation_jas_UpdateMyFontInterface_jm_upd_f05a56be(this, j_graphics)
    class(RTSLayerTextAnimation_jas_UpdateMyFontInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_updateMeasurement_1(j_graphics)
  end subroutine

  recursive function RTSLayerTextAnimation_jnew_2(j_text, j_image) result(this)
    character(len=*), intent(in) :: j_text
    class(Image), target, optional :: j_image
    class(RTSLayerTextAnimation), pointer :: this
    allocate(this)
    this%jclass = 'RTSLayerTextAnimation'
    this%f_text = ''
    
    
    this%f_myFontProcessor => UpdateMyFontProcessor_jnew_1(RTSLayerTextAnimation_jas_UpdateMyFontInterface_jnew(this))
    this%f_fontHeight = 0
        this%f_text = j_text
        this%f_image => j_image
  end function

  recursive subroutine RTSLayerTextAnimation_jm_updateMeasurement_1(this, j_graphics)
    class(RTSLayerTextAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
        j_font => j_graphics%jm_getFont_0()
        this%f_fontHeight = j_font%jm_getHeight_0()
        this%f_myFontProcessor => MyFontProcessor_jm_getInstance_0()
  end subroutine

  recursive subroutine RTSLayerTextAnimation_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(RTSLayerTextAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4) :: j_adjustedCostY
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_myFontProcessor%jm_process_1(j_graphics)
        call this%Animation%jm_paintXY_3(j_graphics, j_x, j_y)
        j_adjustedCostY = (this%f_image%jm_getHeight_0() - this%f_fontHeight)
        call j_graphics%jm_drawString_4(this%f_text, j_x, (j_y + j_adjustedCostY), 0)
  end subroutine
end module RTSLayerTextAnimation_m

