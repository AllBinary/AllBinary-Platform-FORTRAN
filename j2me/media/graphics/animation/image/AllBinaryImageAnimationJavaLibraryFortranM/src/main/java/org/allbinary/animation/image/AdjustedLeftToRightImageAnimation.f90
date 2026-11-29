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
module AdjustedLeftToRightImageAnimation_m
  use JR_m
  use Graphics_m
  use Image_m
  use AnimationBehavior_m
  use LeftToRightImageAnimation_m
  implicit none

  type, extends(LeftToRightImageAnimation) :: AdjustedLeftToRightImageAnimation
    integer(4) :: f_dx = 0
    integer(4) :: f_dy = 0
  contains
    procedure :: jm_init_2 => AdjustedLeftToRightImageAnimation_jm_init_2
    procedure :: jm_paintXY_3 => AdjustedLeftToRightImageAnimation_jm_paintXY_3
  end type


contains

  function AdjustedLeftToRightImageAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdjustedLeftToRightImageAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdjustedLeftToRightImageAnimation)
      jresult => object
    end select
  end function

  recursive function AdjustedLeftToRightImageAnimation_jnew_5(j_image, j_sequenceArray, j_dx, j_dy, j_animationBehavior) result(this)
    class(Image), target, optional :: j_image
    integer(4) :: j_sequenceArray(:)
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(AnimationBehavior), target, optional :: j_animationBehavior
    class(AdjustedLeftToRightImageAnimation), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdjustedLeftToRightImageAnimation'
    
    
        continue ! super()
        call this%jm_init_2(j_dx, j_dy)
  end function

  recursive subroutine AdjustedLeftToRightImageAnimation_jm_init_2(this, j_dx, j_dy)
    class(AdjustedLeftToRightImageAnimation), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
        this%f_dx = j_dx
        this%f_dy = j_dy
  end subroutine

  recursive subroutine AdjustedLeftToRightImageAnimation_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(AdjustedLeftToRightImageAnimation), target :: this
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
        call this%LeftToRightImageAnimation%jm_paintXY_3(j_graphics, (j_x + this%f_dx), (j_y + this%f_dy))
  end subroutine
end module AdjustedLeftToRightImageAnimation_m

