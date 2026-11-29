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
module MeteredGameObjectInterface_m
  use JR_m
  use Double_m
  implicit none

  type, extends(JObject) :: MeteredGameObjectInterface
  contains
    procedure :: jm_getRatios_0 => MeteredGameObjectInterface_jm_getRatios_0
    procedure :: jm_isGood_0 => MeteredGameObjectInterface_jm_isGood_0
    procedure :: jm_isDropping_0 => MeteredGameObjectInterface_jm_isDropping_0
  end type


contains

  function MeteredGameObjectInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MeteredGameObjectInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MeteredGameObjectInterface)
      jresult => object
    end select
  end function

  function MeteredGameObjectInterface_jnew_0() result(this)
    class(MeteredGameObjectInterface), pointer :: this
    allocate(this)
    this%jclass = 'MeteredGameObjectInterface'
  end function

  recursive function MeteredGameObjectInterface_jm_getRatios_0(this) result(jresult)
    class(MeteredGameObjectInterface), target :: this
    real(8), allocatable :: jresult(:)
    error stop 'AbstractMethodError: MeteredGameObjectInterface.getRatios'
  end function

  recursive function MeteredGameObjectInterface_jm_isGood_0(this) result(jresult)
    class(MeteredGameObjectInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: MeteredGameObjectInterface.isGood'
  end function

  recursive function MeteredGameObjectInterface_jm_isDropping_0(this) result(jresult)
    class(MeteredGameObjectInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: MeteredGameObjectInterface.isDropping'
  end function
end module MeteredGameObjectInterface_m

