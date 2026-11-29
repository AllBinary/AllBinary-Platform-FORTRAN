! 
! AllBinary Open License Version 1 
! Copyright (c) 2026 AllBinary 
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
! package org.allbinary.util
module ABHashtable_m
  use JR_m
  use Enumeration_m
  use Hashtable_m
  implicit none

  type, extends(Hashtable) :: ABHashtable
  contains
    procedure :: jm_size_0 => ABHashtable_jm_size_0
    procedure :: jm_isEmpty_0 => ABHashtable_jm_isEmpty_0
    procedure :: jm_elements_0 => ABHashtable_jm_elements_0
    procedure :: jm_contains_1 => ABHashtable_jm_contains_1
    procedure :: jm_containsValue_1 => ABHashtable_jm_containsValue_1
    procedure :: jm_containsKey_1 => ABHashtable_jm_containsKey_1
    procedure :: jm_get_1 => ABHashtable_jm_get_1
    procedure :: jm_clear_0 => ABHashtable_jm_clear_0
    procedure :: jm_clone_0 => ABHashtable_jm_clone_0
    procedure :: jm_toString_0 => ABHashtable_jm_toString_0
    procedure :: jm_equals_1 => ABHashtable_jm_equals_1
    procedure :: jm_hashCode_0 => ABHashtable_jm_hashCode_0
  end type


contains

  function ABHashtable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ABHashtable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ABHashtable)
      jresult => object
    end select
  end function

  recursive function ABHashtable_jnew_0() result(this)
    class(ABHashtable), pointer :: this
    allocate(this)
    this%jclass = 'ABHashtable'
        continue ! super()
  end function

  recursive function ABHashtable_jm_size_0(this) result(jresult)
    class(ABHashtable), target :: this
    integer(4) :: jresult
        jresult = this%Hashtable%jm_size_0()
        return
  end function

  recursive function ABHashtable_jm_isEmpty_0(this) result(jresult)
    class(ABHashtable), target :: this
    logical :: jresult
        jresult = this%Hashtable%jm_isEmpty_0()
        return
  end function

  recursive function ABHashtable_jm_elements_0(this) result(jresult)
    class(ABHashtable), target :: this
    class(Enumeration), pointer :: jresult
        jresult => this%Hashtable%jm_elements_0()
        return
  end function

  recursive function ABHashtable_jm_contains_1(this, j_value) result(jresult)
    class(ABHashtable), target :: this
    class(JObject), target, optional :: j_value
    logical :: jresult
        jresult = this%Hashtable%jm_contains_1(j_value)
        return
  end function

  recursive function ABHashtable_jm_containsValue_1(this, j_value) result(jresult)
    class(ABHashtable), target :: this
    class(JObject), target, optional :: j_value
    logical :: jresult
        jresult = this%Hashtable%jm_containsValue_1(j_value)
        return
  end function

  recursive function ABHashtable_jm_containsKey_1(this, j_key) result(jresult)
    class(ABHashtable), target :: this
    class(JObject), target, optional :: j_key
    logical :: jresult
        jresult = this%Hashtable%jm_containsKey_1(j_key)
        return
  end function

  recursive function ABHashtable_jm_get_1(this, j_key) result(jresult)
    class(ABHashtable), target :: this
    class(JObject), target, optional :: j_key
    class(JObject), pointer :: jresult
        jresult => this%Hashtable%jm_get_1(j_key)
        return
  end function

  recursive subroutine ABHashtable_jm_clear_0(this)
    class(ABHashtable), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Hashtable%jm_clear_0()
  end subroutine

  recursive function ABHashtable_jm_clone_0(this) result(jresult)
    class(ABHashtable), target :: this
    class(JObject), pointer :: jresult
        jresult => this%Hashtable%jm_clone_0()
        return
  end function

  recursive function ABHashtable_jm_toString_0(this) result(jresult)
    class(ABHashtable), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%Hashtable%jm_toString_0()
        return
  end function

  recursive function ABHashtable_jm_equals_1(this, j_obj) result(jresult)
    class(ABHashtable), target :: this
    class(JObject), target, optional :: j_obj
    logical :: jresult
        jresult = this%Hashtable%jm_equals_1(j_obj)
        return
  end function

  recursive function ABHashtable_jm_hashCode_0(this) result(jresult)
    class(ABHashtable), target :: this
    integer(4) :: jresult
        jresult = this%Hashtable%jm_hashCode_0()
        return
  end function
end module ABHashtable_m

function ABHashtable_jnew_0_jext() result(this)
  use ABHashtable_m, only: JObject, ABHashtable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ABHashtable_jnew_0()
end function

