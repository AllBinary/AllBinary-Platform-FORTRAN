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
! package org.allbinary.business.user.commerce.money.payment.types
module AuthorizationTypeFactory_m
  use JR_m
  use AuthorizationType_m
  implicit none

  type, extends(JObject) :: AuthorizationTypeFactory
    class(AuthorizationType), pointer :: f_NONE => null()
    class(AuthorizationType), pointer :: f_VOICE => null()
    class(AuthorizationType), pointer :: f_RETINAL => null()
    class(AuthorizationType), pointer :: f_IMAGE => null()
    class(AuthorizationType), pointer :: f_DNA => null()
    class(AuthorizationType), pointer :: f_PRINT => null()
    class(AuthorizationType), pointer :: f_CHIP => null()
  end type

  class(AuthorizationTypeFactory), pointer, save :: AuthorizationTypeFactory_jcell_instance => null()
  logical, save :: AuthorizationTypeFactory_jset_instance = .false.

contains

  function AuthorizationTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AuthorizationTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AuthorizationTypeFactory)
      jresult => object
    end select
  end function

  function AuthorizationTypeFactory_jstatic_instance() result(jresult)
    class(AuthorizationTypeFactory), pointer :: jresult
    if (.not. AuthorizationTypeFactory_jset_instance) then
      AuthorizationTypeFactory_jset_instance = .true.
      AuthorizationTypeFactory_jcell_instance => AuthorizationTypeFactory_jnew_0()
    end if
    jresult => AuthorizationTypeFactory_jcell_instance
  end function

  subroutine AuthorizationTypeFactory_jsetstatic_instance(jvalue)
    class(AuthorizationTypeFactory), target, optional :: jvalue
    AuthorizationTypeFactory_jset_instance = .true.
    if (present(jvalue)) then
      AuthorizationTypeFactory_jcell_instance => jvalue
    else
      AuthorizationTypeFactory_jcell_instance => null()
    end if
  end subroutine

  function AuthorizationTypeFactory_jnew_0() result(this)
    class(AuthorizationTypeFactory), pointer :: this
    allocate(this)
    this%jclass = 'AuthorizationTypeFactory'
    this%f_NONE => AuthorizationType_jnew_1('None')
    this%f_VOICE => AuthorizationType_jnew_1('Voice')
    this%f_RETINAL => AuthorizationType_jnew_1('Retinal')
    this%f_IMAGE => AuthorizationType_jnew_1('Image')
    this%f_DNA => AuthorizationType_jnew_1('DNA')
    this%f_PRINT => AuthorizationType_jnew_1('Print')
    this%f_CHIP => AuthorizationType_jnew_1('Chip')
  end function

  recursive function AuthorizationTypeFactory_jm_getInstance_0() result(jresult)
    class(AuthorizationTypeFactory), pointer :: jresult
        jresult => AuthorizationTypeFactory_jstatic_instance()
        return
  end function
end module AuthorizationTypeFactory_m

