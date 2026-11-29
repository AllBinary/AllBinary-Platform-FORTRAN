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
! package org.allbinary.logic.communication.http
module AcceptableResponseUtil_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use TsUtil_m
  use AcceptableResponseFactory_m
  implicit none

  type, extends(JObject) :: AcceptableResponseUtil
    class(BasicArrayList), pointer :: f_candidateVector => null()
    class(BasicArrayList), pointer :: f_tagNameVector => null()
  contains
    procedure :: jm_get_1 => AcceptableResponseUtil_jm_get_1
    procedure :: jm_getTagName_1 => AcceptableResponseUtil_jm_getTagName_1
    procedure :: jm_size_0 => AcceptableResponseUtil_jm_size_0
  end type

  class(AcceptableResponseUtil), pointer, save :: AcceptableResponseUtil_jcell_instance => null()
  logical, save :: AcceptableResponseUtil_jset_instance = .false.

contains

  function AcceptableResponseUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AcceptableResponseUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AcceptableResponseUtil)
      jresult => object
    end select
  end function

  function AcceptableResponseUtil_jstatic_instance() result(jresult)
    class(AcceptableResponseUtil), pointer :: jresult
    if (.not. AcceptableResponseUtil_jset_instance) then
      AcceptableResponseUtil_jset_instance = .true.
      AcceptableResponseUtil_jcell_instance => AcceptableResponseUtil_jnew_0()
    end if
    jresult => AcceptableResponseUtil_jcell_instance
  end function

  subroutine AcceptableResponseUtil_jsetstatic_instance(jvalue)
    class(AcceptableResponseUtil), target, optional :: jvalue
    AcceptableResponseUtil_jset_instance = .true.
    if (present(jvalue)) then
      AcceptableResponseUtil_jcell_instance => jvalue
    else
      AcceptableResponseUtil_jcell_instance => null()
    end if
  end subroutine

  function AcceptableResponseUtil_jnew_0() result(this)
    class(AcceptableResponseUtil), pointer :: this
    allocate(this)
    this%jclass = 'AcceptableResponseUtil'
    this%f_candidateVector => BasicArrayListD_jnew_0()
    this%f_tagNameVector => BasicArrayListD_jnew_0()
  end function

  recursive function AcceptableResponseUtil_jm_getInstance_0() result(jresult)
    class(AcceptableResponseUtil), pointer :: jresult
        jresult => AcceptableResponseUtil_jstatic_instance()
        return
  end function

  recursive function AcceptableResponseUtil_jm_get_1(this, j_index) result(jresult)
    class(AcceptableResponseUtil), target :: this
    integer(4), value :: j_index
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_candidateVector%jm_get_1(j_index))
        return
  end function

  recursive function AcceptableResponseUtil_jm_getTagName_1(this, j_index) result(jresult)
    class(AcceptableResponseUtil), target :: this
    integer(4), value :: j_index
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_tagNameVector%jm_get_1(j_index))
        return
  end function

  recursive function AcceptableResponseUtil_jm_size_0(this) result(jresult)
    class(AcceptableResponseUtil), target :: this
    integer(4) :: jresult
        jresult = this%f_candidateVector%jm_size_0()
        return
  end function
end module AcceptableResponseUtil_m

