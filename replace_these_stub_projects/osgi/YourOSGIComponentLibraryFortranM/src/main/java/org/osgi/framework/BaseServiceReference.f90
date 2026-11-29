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
module BaseServiceReference_m
  use JR_m
  use ServiceReference_m
  implicit none

  type, extends(ServiceReference) :: BaseServiceReference
  contains
    procedure :: jm_getProperty_1 => BaseServiceReference_jm_getProperty_1
    procedure :: jm_getPropertyKeys_0 => BaseServiceReference_jm_getPropertyKeys_0
    procedure :: jm_compareTo_1 => BaseServiceReference_jm_compareTo_1
  end type


contains

  function BaseServiceReference_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BaseServiceReference), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BaseServiceReference)
      jresult => object
    end select
  end function

  function BaseServiceReference_jnew_0() result(this)
    class(BaseServiceReference), pointer :: this
    allocate(this)
    this%jclass = 'BaseServiceReference'
  end function

  recursive function BaseServiceReference_jm_getProperty_1(this, j_key) result(jresult)
    class(BaseServiceReference), target :: this
    character(len=*), intent(in) :: j_key
    class(JObject), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function BaseServiceReference_jm_getPropertyKeys_0(this) result(jresult)
    class(BaseServiceReference), target :: this
    type(JString), allocatable :: jresult(:)
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function BaseServiceReference_jm_compareTo_1(this, j_o) result(jresult)
    class(BaseServiceReference), target :: this
    class(JObject), target, optional :: j_o
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module BaseServiceReference_m

