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
! package org.allbinary.logic.visual.transform.template.customizer.widgets.title
module TitleData_m
  use JR_m
  implicit none

  type, extends(JObject) :: TitleData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_TEXT
    character(len=:), allocatable :: f_VIEWNAMEKEY
    integer(4) :: f_MAXLEN = 0
  end type

  class(TitleData), pointer, save :: TitleData_jcell_instance => null()
  logical, save :: TitleData_jset_instance = .false.

contains

  function TitleData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TitleData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TitleData)
      jresult => object
    end select
  end function

  function TitleData_jstatic_instance() result(jresult)
    class(TitleData), pointer :: jresult
    if (.not. TitleData_jset_instance) then
      TitleData_jset_instance = .true.
      TitleData_jcell_instance => TitleData_jnew_0()
    end if
    jresult => TitleData_jcell_instance
  end function

  subroutine TitleData_jsetstatic_instance(jvalue)
    class(TitleData), target, optional :: jvalue
    TitleData_jset_instance = .true.
    if (present(jvalue)) then
      TitleData_jcell_instance => jvalue
    else
      TitleData_jcell_instance => null()
    end if
  end subroutine

  recursive function TitleData_jnew_0() result(this)
    class(TitleData), pointer :: this
    allocate(this)
    this%jclass = 'TitleData'
    this%f_NAME = ''
    this%f_TEXT = ''
    this%f_VIEWNAMEKEY = ''
    this%f_NAME = 'TITLE_NAME'
    this%f_TEXT = 'TITLE_TEXT'
    this%f_VIEWNAMEKEY = 'Title'
    this%f_MAXLEN = 255
        continue
  end function

  recursive function TitleData_jm_getInstance_0() result(jresult)
    class(TitleData), pointer :: jresult
        jresult => TitleData_jstatic_instance()
        return
  end function
end module TitleData_m

