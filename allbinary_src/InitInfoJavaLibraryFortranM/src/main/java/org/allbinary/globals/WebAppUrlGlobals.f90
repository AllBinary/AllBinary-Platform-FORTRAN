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
! package org.allbinary.globals
module WebAppUrlGlobals_m
  use JR_m
  use InitInfo_m
  use StringValidationUtil_m
  use UrlGlobalsInterface_m
  implicit none

  type, extends(UrlGlobalsInterface) :: WebAppUrlGlobals
    character(len=:), allocatable :: f_path
    logical :: f_isWebappPathSet = .false.
  contains
    procedure :: jm_isTestingMode_0 => WebAppUrlGlobals_jm_isTestingMode_0
    procedure :: jm_getWebappPath_0 => WebAppUrlGlobals_jm_getWebappPath_0
    procedure :: jm_setWebappPath_1 => WebAppUrlGlobals_jm_setWebappPath_1
    procedure :: jm_getTestHtmlPath_0 => WebAppUrlGlobals_jm_getTestHtmlPath_0
    procedure :: jm_getMainPath_0 => WebAppUrlGlobals_jm_getMainPath_0
  end type


contains

  function WebAppUrlGlobals_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WebAppUrlGlobals), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WebAppUrlGlobals)
      jresult => object
    end select
  end function

  function WebAppUrlGlobals_jnew_0() result(this)
    class(WebAppUrlGlobals), pointer :: this
    allocate(this)
    this%jclass = 'WebAppUrlGlobals'
    this%f_path = ''
    
    this%f_isWebappPathSet = .false.
  end function

  recursive function WebAppUrlGlobals_jm_isTestingMode_0(this) result(jresult)
    class(WebAppUrlGlobals), target :: this
    logical :: jresult
    class(InitInfo), pointer :: jtemp1
        jtemp1 => InitInfo_jm_getInstance_0()
        jresult = jtemp1%jm_isTesting_0()
        return
  end function

  recursive function WebAppUrlGlobals_jm_getWebappPath_0(this) result(jresult)
    class(WebAppUrlGlobals), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_path
        return
  end function

  recursive subroutine WebAppUrlGlobals_jm_setWebappPath_1(this, j_path_jin)
    class(WebAppUrlGlobals), target :: this
    character(len=*), intent(in) :: j_path_jin
    character(len=:), allocatable :: j_path
        j_path = j_path_jin
        j_path = j_path
        this%f_isWebappPathSet = .true.
  end subroutine

  recursive function WebAppUrlGlobals_jm_getTestHtmlPath_0(this) result(jresult)
    class(WebAppUrlGlobals), target :: this
    character(len=:), allocatable :: jresult
    class(InitInfo), pointer :: jtemp2
        jtemp2 => InitInfo_jm_getInstance_0()
        jresult = jtemp2%jm_getTestHtmlPath_0()
        return
  end function

  recursive function WebAppUrlGlobals_jm_getMainPath_0(this) result(jresult)
    class(WebAppUrlGlobals), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_mainPath
    class(InitInfo), pointer :: jtemp3
    class(StringValidationUtil), pointer :: jtemp4
        jtemp3 => InitInfo_jm_getInstance_0()
        j_mainPath = jtemp3%jm_getMainPath_0()
        jtemp4 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp4%jm_isEmpty_1(j_mainPath))) then
            jresult = j_mainPath
            return
        else if (this%f_isWebappPathSet) then
            jresult = this%jm_getWebappPath_0()
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function
end module WebAppUrlGlobals_m

function WebAppUrlGlobals_jnew_0_jext() result(this)
  use WebAppUrlGlobals_m, only: JObject, WebAppUrlGlobals_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WebAppUrlGlobals_jnew_0()
end function

