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
! package org.allbinary.business.entry
module EntryData_m
  use JR_m
  implicit none

  type, extends(JObject) :: EntryData
    character(len=:), allocatable :: f_ID
    character(len=:), allocatable :: f_ENCRYPTION
    character(len=:), allocatable :: f_TIMECREATED
    character(len=:), allocatable :: f_LASTMODIFIED
    character(len=:), allocatable :: f_DEFAULT
    character(len=:), allocatable :: f_SPECIAL
    character(len=:), allocatable :: f_ENABLE
    character(len=:), allocatable :: f_YES
    character(len=:), allocatable :: f_NO
  end type

  class(EntryData), pointer, save :: EntryData_jcell_instance => null()
  logical, save :: EntryData_jset_instance = .false.

contains

  function EntryData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EntryData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EntryData)
      jresult => object
    end select
  end function

  function EntryData_jstatic_instance() result(jresult)
    class(EntryData), pointer :: jresult
    if (.not. EntryData_jset_instance) then
      EntryData_jset_instance = .true.
      EntryData_jcell_instance => EntryData_jnew_0()
    end if
    jresult => EntryData_jcell_instance
  end function

  subroutine EntryData_jsetstatic_instance(jvalue)
    class(EntryData), target, optional :: jvalue
    EntryData_jset_instance = .true.
    if (present(jvalue)) then
      EntryData_jcell_instance => jvalue
    else
      EntryData_jcell_instance => null()
    end if
  end subroutine

  recursive function EntryData_jnew_0() result(this)
    class(EntryData), pointer :: this
    allocate(this)
    this%jclass = 'EntryData'
    this%f_ID = ''
    this%f_ENCRYPTION = ''
    this%f_TIMECREATED = ''
    this%f_LASTMODIFIED = ''
    this%f_DEFAULT = ''
    this%f_SPECIAL = ''
    this%f_ENABLE = ''
    this%f_YES = ''
    this%f_NO = ''
    this%f_ID = 'ENTRY_ID'
    this%f_ENCRYPTION = 'ENTRY_ENCRYPTION'
    this%f_TIMECREATED = 'ENTRY_TIMECREATED'
    this%f_LASTMODIFIED = 'ENTRY_LASTMODIFIED'
    this%f_DEFAULT = 'ENTRY_DEFAULT'
    this%f_SPECIAL = 'ENTRY_SPECIAL'
    this%f_ENABLE = 'ENTRY_ENABLE'
    this%f_YES = 'Yes'
    this%f_NO = 'No'
        continue
  end function

  recursive function EntryData_jm_getInstance_0() result(jresult)
    class(EntryData), pointer :: jresult
        jresult => EntryData_jstatic_instance()
        return
  end function
end module EntryData_m

