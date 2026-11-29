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
module RestGameObjectInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: RestGameObjectInterface
  contains
    procedure :: jm_isRestNeeded_0 => RestGameObjectInterface_jm_isRestNeeded_0
    procedure :: jm_isAGoodTimeToRest_0 => RestGameObjectInterface_jm_isAGoodTimeToRest_0
  end type


contains

  function RestGameObjectInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RestGameObjectInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RestGameObjectInterface)
      jresult => object
    end select
  end function

  function RestGameObjectInterface_jnew_0() result(this)
    class(RestGameObjectInterface), pointer :: this
    allocate(this)
    this%jclass = 'RestGameObjectInterface'
  end function

  recursive function RestGameObjectInterface_jm_isRestNeeded_0(this) result(jresult)
    class(RestGameObjectInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: RestGameObjectInterface.isRestNeeded'
  end function

  recursive function RestGameObjectInterface_jm_isAGoodTimeToRest_0(this) result(jresult)
    class(RestGameObjectInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: RestGameObjectInterface.isAGoodTimeToRest'
  end function
end module RestGameObjectInterface_m

