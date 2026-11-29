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
! package views.generic.inventory
module InventorySearchLoopInfo_m
  use JR_m
  use StringMaker_m
  implicit none

  type, extends(JObject) :: InventorySearchLoopInfo
    integer(4) :: f_lastPage = 0
    integer(4) :: f_currentPage = 0
    integer(4) :: f_numberOfResultsOnCurrentPage = 0
    integer(4) :: f_numberOfResults = 0
    character(len=:), allocatable :: f_CURRENT
    character(len=:), allocatable :: f_NUM
    character(len=:), allocatable :: f_LAST
  contains
    procedure :: jm_toString_0 => InventorySearchLoopInfo_jm_toString_0
  end type


contains

  function InventorySearchLoopInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventorySearchLoopInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventorySearchLoopInfo)
      jresult => object
    end select
  end function

  function InventorySearchLoopInfo_jnew_0() result(this)
    class(InventorySearchLoopInfo), pointer :: this
    allocate(this)
    this%jclass = 'InventorySearchLoopInfo'
    this%f_CURRENT = ''
    this%f_NUM = ''
    this%f_LAST = ''
    this%f_lastPage = (-1)
    this%f_currentPage = (-1)
    this%f_numberOfResultsOnCurrentPage = 0
    this%f_numberOfResults = 0
    this%f_CURRENT = 'current: '
    this%f_NUM = ' num: '
    this%f_LAST = ' last: '
  end function

  recursive function InventorySearchLoopInfo_jm_toString_0(this) result(jresult)
    class(InventorySearchLoopInfo), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_CURRENT)
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_currentPage)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_NUM)
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_numberOfResults)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_LAST)
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_lastPage)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module InventorySearchLoopInfo_m

