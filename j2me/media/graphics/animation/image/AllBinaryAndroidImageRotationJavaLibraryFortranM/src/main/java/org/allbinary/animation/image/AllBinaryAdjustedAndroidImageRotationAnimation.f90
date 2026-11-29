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
! package org.allbinary.animation.image
module AllBinaryAdjustedAndroidImageRotationAnimation_m
  use JR_m
  use Graphics_m
  use Image_m
  use AnimationBehavior_m
  use AngleInfo_m
  use AllBinaryFlickerAndroidImageRotationAnimation_m
  implicit none

  type, extends(AllBinaryFlickerAndroidImageRotationAnimation) :: AllBinaryAdjustedAndroidImageRotationAnimation
    integer(4) :: f_dx = 0
    integer(4) :: f_dy = 0
  contains
    procedure :: jm_init_2 => AllBinaryAdjustedAndroidImageRotationAnimation_jm_init_2
    procedure :: jm_setDx_1 => AllBinaryAdjustedAndroidImageRotationAnimation_jm_setDx_1
    procedure :: jm_getDx_0 => AllBinaryAdjustedAndroidImageRotationAnimation_jm_getDx_0
    procedure :: jm_setDy_1 => AllBinaryAdjustedAndroidImageRotationAnimation_jm_setDy_1
    procedure :: jm_getDy_0 => AllBinaryAdjustedAndroidImageRotationAnimation_jm_getDy_0
    procedure :: jm_paintXY_3 => AllBinaryAdjustedAndroidImageRotationAnimation_jm_paintXY_3
  end type


contains

  function AllBinaryAdjustedAndroidImageRotationAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryAdjustedAndroidImageRotationAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryAdjustedAndroidImageRotationAnimation)
      jresult => object
    end select
  end function

  recursive function AllBinaryAdjustedAndroidImageRotationAnimation_jnew_7(j_originalImage, j_image, j_angleInfo, j_totalAngle, j_dx, j_dy, j_animationBehavior) result(this)
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    class(AngleInfo), target, optional :: j_angleInfo
    integer(4), value :: j_totalAngle
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(AnimationBehavior), target, optional :: j_animationBehavior
    class(AllBinaryAdjustedAndroidImageRotationAnimation), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AllBinaryAdjustedAndroidImageRotationAnimation'
    
    
        continue ! super()
        call this%jm_init_2(j_dx, j_dy)
  end function

  recursive subroutine AllBinaryAdjustedAndroidImageRotationAnimation_jm_init_2(this, j_dx, j_dy)
    class(AllBinaryAdjustedAndroidImageRotationAnimation), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
        this%f_dx = j_dx
        this%f_dy = j_dy
  end subroutine

  recursive subroutine AllBinaryAdjustedAndroidImageRotationAnimation_jm_setDx_1(this, j_dx)
    class(AllBinaryAdjustedAndroidImageRotationAnimation), target :: this
    integer(4), value :: j_dx
        this%f_dx = j_dx
  end subroutine

  recursive function AllBinaryAdjustedAndroidImageRotationAnimation_jm_getDx_0(this) result(jresult)
    class(AllBinaryAdjustedAndroidImageRotationAnimation), target :: this
    integer(4) :: jresult
        jresult = this%f_dx
        return
  end function

  recursive subroutine AllBinaryAdjustedAndroidImageRotationAnimation_jm_setDy_1(this, j_dy)
    class(AllBinaryAdjustedAndroidImageRotationAnimation), target :: this
    integer(4), value :: j_dy
        this%f_dy = j_dy
  end subroutine

  recursive function AllBinaryAdjustedAndroidImageRotationAnimation_jm_getDy_0(this) result(jresult)
    class(AllBinaryAdjustedAndroidImageRotationAnimation), target :: this
    integer(4) :: jresult
        jresult = this%f_dy
        return
  end function

  recursive subroutine AllBinaryAdjustedAndroidImageRotationAnimation_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(AllBinaryAdjustedAndroidImageRotationAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AllBinaryFlickerAndroidImageRotationAnimation%jm_paintXY_3(j_graphics, (j_x + this%f_dx), (j_y + this%f_dy))
  end subroutine
end module AllBinaryAdjustedAndroidImageRotationAnimation_m

