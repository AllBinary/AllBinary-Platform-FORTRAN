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
! package org.allbinary.input.automation.module.game
module HitPointGameObjectInterface_m
  use JR_m
  use MeteredGameObjectInterface_m
  implicit none

  type, extends(MeteredGameObjectInterface) :: HitPointGameObjectInterface
  contains
    procedure :: jm_isMoreThan_1 => HitPointGameObjectInterface_jm_isMoreThan_1
    procedure :: jm_isCloseDeath_0 => HitPointGameObjectInterface_jm_isCloseDeath_0
    procedure :: jm_isDamaged_0 => HitPointGameObjectInterface_jm_isDamaged_0
  end type


contains

  function HitPointGameObjectInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HitPointGameObjectInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HitPointGameObjectInterface)
      jresult => object
    end select
  end function

  function HitPointGameObjectInterface_jnew_0() result(this)
    class(HitPointGameObjectInterface), pointer :: this
    allocate(this)
    this%jclass = 'HitPointGameObjectInterface'
  end function

  recursive function HitPointGameObjectInterface_jm_isMoreThan_1(this, j_aFloat) result(jresult)
    class(HitPointGameObjectInterface), target :: this
    real(4), value :: j_aFloat
    logical :: jresult
    error stop 'AbstractMethodError: HitPointGameObjectInterface.isMoreThan'
  end function

  recursive function HitPointGameObjectInterface_jm_isCloseDeath_0(this) result(jresult)
    class(HitPointGameObjectInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: HitPointGameObjectInterface.isCloseDeath'
  end function

  recursive function HitPointGameObjectInterface_jm_isDamaged_0(this) result(jresult)
    class(HitPointGameObjectInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: HitPointGameObjectInterface.isDamaged'
  end function
end module HitPointGameObjectInterface_m

