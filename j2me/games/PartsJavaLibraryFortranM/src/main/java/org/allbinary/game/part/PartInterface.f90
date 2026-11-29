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
! package org.allbinary.game.part
module PartInterface_m
  use JR_m
  use AnimationInterfaceCompositeInterface_m
  use PaintableInterface_m
  use Animation_m
  implicit none

  type, extends(PaintableInterface) :: PartInterface
  contains
    procedure :: jm_getAnimationInterface_0 => PartInterface_jm_getAnimationInterface_0
  end type

  ! PartInterface used as a AnimationInterfaceCompositeInterface
  type, extends(AnimationInterfaceCompositeInterface) :: PartInterface_jas_AnimationInterfaceCompositeInterface
    class(PartInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_getAnimationInterface_0 => PartInterface_jas_AnimationInterfaceCompositeInterface_4afdac3c
  end type


contains

  function PartInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PartInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PartInterface)
      jresult => object
    class is (PartInterface_jas_AnimationInterfaceCompositeInterface)
      jresult => object%jtarget
    end select
  end function

  function PartInterface_jas_AnimationInterfaceCompositeInterface_jnew(object) result(jresult)
    class(PartInterface), target :: object
    class(PartInterface_jas_AnimationInterfaceCompositeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'PartInterface'
    jresult%jtarget => object
  end function

  recursive function PartInterface_jas_AnimationInterfaceCompositeInterface_4afdac3c(this) result(jresult)
    class(PartInterface_jas_AnimationInterfaceCompositeInterface), target :: this
    class(Animation), pointer :: jresult
    jresult => this%jtarget%jm_getAnimationInterface_0()
  end function

  function PartInterface_jnew_0() result(this)
    class(PartInterface), pointer :: this
    allocate(this)
    this%jclass = 'PartInterface'
  end function

  recursive function PartInterface_jm_getAnimationInterface_0(this) result(jresult)
    class(PartInterface), target :: this
    class(Animation), pointer :: jresult
    error stop 'AbstractMethodError: PartInterface.getAnimationInterface'
  end function
end module PartInterface_m

