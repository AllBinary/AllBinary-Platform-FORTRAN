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
! package org.allbinary.business.init
module InitInfo2_m
  use JR_m
  use Directory_m
  use AbPath_m
  implicit none

  type, extends(JObject) :: InitInfo2
    class(Directory), pointer :: f_directory => null()
  contains
    procedure :: jm_isTestHtmlPathValid_1 => InitInfo2_jm_isTestHtmlPathValid_1
    procedure :: jm_isMainPathValid_1 => InitInfo2_jm_isMainPathValid_1
  end type

  class(InitInfo2), pointer, save :: InitInfo2_jcell_instance => null()
  logical, save :: InitInfo2_jset_instance = .false.

contains

  function InitInfo2_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitInfo2), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitInfo2)
      jresult => object
    end select
  end function

  function InitInfo2_jstatic_instance() result(jresult)
    class(InitInfo2), pointer :: jresult
    if (.not. InitInfo2_jset_instance) then
      InitInfo2_jset_instance = .true.
      InitInfo2_jcell_instance => InitInfo2_jnew_0()
    end if
    jresult => InitInfo2_jcell_instance
  end function

  subroutine InitInfo2_jsetstatic_instance(jvalue)
    class(InitInfo2), target, optional :: jvalue
    InitInfo2_jset_instance = .true.
    if (present(jvalue)) then
      InitInfo2_jcell_instance => jvalue
    else
      InitInfo2_jcell_instance => null()
    end if
  end subroutine

  function InitInfo2_jnew_0() result(this)
    class(InitInfo2), pointer :: this
    allocate(this)
    this%jclass = 'InitInfo2'
    this%f_directory => Directory_jm_getInstance_0()
  end function

  recursive function InitInfo2_jm_getInstance_0() result(jresult)
    class(InitInfo2), pointer :: jresult
        jresult => InitInfo2_jstatic_instance()
        return
  end function

  recursive function InitInfo2_jm_isTestHtmlPathValid_1(this, j_value) result(jresult)
    class(InitInfo2), target :: this
    class(AbPath), target, optional :: j_value
    logical :: jresult
        jresult = this%f_directory%jm_create_1(j_value)
        return
  end function

  recursive function InitInfo2_jm_isMainPathValid_1(this, j_value) result(jresult)
    class(InitInfo2), target :: this
    class(AbPath), target, optional :: j_value
    logical :: jresult
        jresult = this%f_directory%jm_create_1(j_value)
        return
  end function
end module InitInfo2_m

