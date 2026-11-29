! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.osgi.framework
module NullServiceReferenceFactory_m
  use JR_m
  use NullServiceReference_m
  implicit none

  type, extends(JObject) :: NullServiceReferenceFactory
    class(NullServiceReference), pointer :: f_NULL_SERVICE_REFERENCE => null()
  end type

  class(NullServiceReferenceFactory), pointer, save :: NullServiceReferenceFactory_jcell_instance => null()
  logical, save :: NullServiceReferenceFactory_jset_instance = .false.

contains

  function NullServiceReferenceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullServiceReferenceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullServiceReferenceFactory)
      jresult => object
    end select
  end function

  function NullServiceReferenceFactory_jstatic_instance() result(jresult)
    class(NullServiceReferenceFactory), pointer :: jresult
    if (.not. NullServiceReferenceFactory_jset_instance) then
      NullServiceReferenceFactory_jset_instance = .true.
      NullServiceReferenceFactory_jcell_instance => NullServiceReferenceFactory_jnew_0()
    end if
    jresult => NullServiceReferenceFactory_jcell_instance
  end function

  subroutine NullServiceReferenceFactory_jsetstatic_instance(jvalue)
    class(NullServiceReferenceFactory), target, optional :: jvalue
    NullServiceReferenceFactory_jset_instance = .true.
    if (present(jvalue)) then
      NullServiceReferenceFactory_jcell_instance => jvalue
    else
      NullServiceReferenceFactory_jcell_instance => null()
    end if
  end subroutine

  function NullServiceReferenceFactory_jnew_0() result(this)
    class(NullServiceReferenceFactory), pointer :: this
    allocate(this)
    this%jclass = 'NullServiceReferenceFactory'
    this%f_NULL_SERVICE_REFERENCE => NullServiceReference_jnew_0()
  end function

  recursive function NullServiceReferenceFactory_jm_getInstance_0() result(jresult)
    class(NullServiceReferenceFactory), pointer :: jresult
        jresult => NullServiceReferenceFactory_jstatic_instance()
        return
  end function
end module NullServiceReferenceFactory_m

