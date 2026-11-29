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
module NullServiceReference_m
  use JR_m
  use NullUtil_m
  use StringUtil_m
  implicit none

  type, extends(JObject) :: NullServiceReference
  contains
    procedure :: jm_getProperty_1 => NullServiceReference_jm_getProperty_1
    procedure :: jm_getPropertyKeys_0 => NullServiceReference_jm_getPropertyKeys_0
    procedure :: jm_compareTo_1 => NullServiceReference_jm_compareTo_1
  end type


contains

  function NullServiceReference_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullServiceReference), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullServiceReference)
      jresult => object
    end select
  end function

  function NullServiceReference_jnew_0() result(this)
    class(NullServiceReference), pointer :: this
    allocate(this)
    this%jclass = 'NullServiceReference'
  end function

  recursive function NullServiceReference_jm_getProperty_1(this, j_key) result(jresult)
    class(NullServiceReference), target :: this
    character(len=*), intent(in) :: j_key
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
        jtemp1 => NullUtil_jm_getInstance_0()
        jresult => jtemp1%f_NULL_OBJECT
        return
  end function

  recursive function NullServiceReference_jm_getPropertyKeys_0(this) result(jresult)
    class(NullServiceReference), target :: this
    type(JString), allocatable :: jresult(:)
    class(StringUtil), pointer :: jtemp2
        jtemp2 => StringUtil_jm_getInstance_0()
        jresult = jtemp2%jm_getArrayInstance_0()
        return
  end function

  recursive function NullServiceReference_jm_compareTo_1(this, j_o) result(jresult)
    class(NullServiceReference), target :: this
    class(JObject), target, optional :: j_o
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module NullServiceReference_m

