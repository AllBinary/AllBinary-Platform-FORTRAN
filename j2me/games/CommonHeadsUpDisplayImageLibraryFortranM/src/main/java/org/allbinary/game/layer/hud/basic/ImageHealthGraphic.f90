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
! package org.allbinary.game.layer.hud.basic
module ImageHealthGraphic_m
  use JR_m
  use Graphics_m
  use Image_m
  use AnimationInterface_m
  use HealthInterface_m
  use Anchor_m
  use ImageCacheFactory_m
  use HealthGraphic_m
  implicit none

  type, extends(HealthGraphic) :: ImageHealthGraphic
    type(JRef), allocatable :: f_image(:)
  contains
    procedure :: jm_paint_1 => ImageHealthGraphic_jm_paint_1
  end type


contains

  function ImageHealthGraphic_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageHealthGraphic), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageHealthGraphic)
      jresult => object
    end select
  end function

  recursive function ImageHealthGraphic_jnew_4(j_animationInterface, j_healthInterface, j_location, j_direction) result(this)
    class(AnimationInterface), target, optional :: j_animationInterface
    class(HealthInterface), target, optional :: j_healthInterface
    integer(4), value :: j_location
    integer(4), value :: j_direction
    class(ImageHealthGraphic), pointer :: this
    class(ImageCacheFactory), pointer :: j_imageCacheFactory
    integer(4) :: j_numOfHealth
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageHealthGraphic'
    
        continue ! super()
        this%f_image = JR_newRefArray(this%f_healthInterface%jm_getMaxHealth_0())
        j_imageCacheFactory => ImageCacheFactory_jm_getInstance_0()
        j_numOfHealth = 0
        do while ((j_numOfHealth <= this%f_max))
            this%f_image((j_numOfHealth) + 1)%v => j_imageCacheFactory%jm_get_3(this, (j_numOfHealth + (1 * 10)), 10)
            j_numOfHealth = j_numOfHealth + 1
        end do
        j_numOfHealth = 0
        do while ((j_numOfHealth <= this%f_max))
            j_index = 0
            do while ((j_index < j_numOfHealth))
                associate (jstaticref1 => Image_jcast(this%f_image((j_numOfHealth) + 1)%v))
                call this%f_animationInterface%jm_paint_3(jstaticref1%jm_getGraphics_0(), (j_numOfHealth * 10), 0)
                end associate
                j_index = j_index + 1
            end do
            j_numOfHealth = j_numOfHealth + 1
        end do
  end function

  recursive subroutine ImageHealthGraphic_jm_paint_1(this, j_graphics)
    class(ImageHealthGraphic), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_graphics%jm_drawImage_4(Image_jcast(this%f_image((this%f_max) + 1)%v), this%f_x, this%f_y, Anchor_jstatic_TOP_LEFT())
  end subroutine
end module ImageHealthGraphic_m

