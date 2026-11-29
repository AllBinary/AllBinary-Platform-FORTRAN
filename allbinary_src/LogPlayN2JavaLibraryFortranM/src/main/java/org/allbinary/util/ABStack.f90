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
module ABStack_m
  use JR_m
  use Stack_m
  implicit none

  type, extends(Stack) :: ABStack
  contains
    procedure :: jm_push_1 => ABStack_jm_push_1
    procedure :: jm_pop_0 => ABStack_jm_pop_0
    procedure :: jm_peek_0 => ABStack_jm_peek_0
    procedure :: jm_empty_0 => ABStack_jm_empty_0
    procedure :: jm_search_1 => ABStack_jm_search_1
    procedure :: jm_removeElement_1 => ABStack_jm_removeElement_1
  end type


contains

  function ABStack_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ABStack), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ABStack)
      jresult => object
    end select
  end function

  function ABStack_jnew_0() result(this)
    class(ABStack), pointer :: this
    allocate(this)
    this%jclass = 'ABStack'
  end function

  recursive function ABStack_jm_push_1(this, j_item) result(jresult)
    class(ABStack), target :: this
    class(JObject), target, optional :: j_item
    class(JObject), pointer :: jresult
        jresult => this%Stack%jm_push_1(j_item)
        return
  end function

  recursive function ABStack_jm_pop_0(this) result(jresult)
    class(ABStack), target :: this
    class(JObject), pointer :: jresult
        jresult => this%Stack%jm_pop_0()
        return
  end function

  recursive function ABStack_jm_peek_0(this) result(jresult)
    class(ABStack), target :: this
    class(JObject), pointer :: jresult
        jresult => this%Stack%jm_peek_0()
        return
  end function

  recursive function ABStack_jm_empty_0(this) result(jresult)
    class(ABStack), target :: this
    logical :: jresult
        jresult = this%Stack%jm_empty_0()
        return
  end function

  recursive function ABStack_jm_search_1(this, j_o) result(jresult)
    class(ABStack), target :: this
    class(JObject), target, optional :: j_o
    integer(4) :: jresult
        jresult = this%Stack%jm_search_1(j_o)
        return
  end function

  recursive function ABStack_jm_removeElement_1(this, j_obj) result(jresult)
    class(ABStack), target :: this
    class(JObject), target, optional :: j_obj
    logical :: jresult
        jresult = this%Stack%jm_removeElement_1(j_obj)
        return
  end function
end module ABStack_m

function ABStack_jnew_0_jext() result(this)
  use ABStack_m, only: JObject, ABStack_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ABStack_jnew_0()
end function

