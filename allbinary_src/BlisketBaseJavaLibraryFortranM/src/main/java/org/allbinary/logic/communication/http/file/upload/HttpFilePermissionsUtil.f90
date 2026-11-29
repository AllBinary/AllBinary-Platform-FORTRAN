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
! package org.allbinary.logic.communication.http.file.upload
module HttpFilePermissionsUtil_m
  use JR_m
  use AbFile_m
  use AbPath_m
  implicit none

  type, extends(JObject) :: HttpFilePermissionsUtil
  contains
    procedure :: jm_create_1 => HttpFilePermissionsUtil_jm_create_1
  end type

  class(HttpFilePermissionsUtil), pointer, save :: HttpFilePermissionsUtil_jcell_instance => null()
  logical, save :: HttpFilePermissionsUtil_jset_instance = .false.

contains

  function HttpFilePermissionsUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HttpFilePermissionsUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HttpFilePermissionsUtil)
      jresult => object
    end select
  end function

  function HttpFilePermissionsUtil_jstatic_instance() result(jresult)
    class(HttpFilePermissionsUtil), pointer :: jresult
    if (.not. HttpFilePermissionsUtil_jset_instance) then
      HttpFilePermissionsUtil_jset_instance = .true.
      HttpFilePermissionsUtil_jcell_instance => HttpFilePermissionsUtil_jnew_0()
    end if
    jresult => HttpFilePermissionsUtil_jcell_instance
  end function

  subroutine HttpFilePermissionsUtil_jsetstatic_instance(jvalue)
    class(HttpFilePermissionsUtil), target, optional :: jvalue
    HttpFilePermissionsUtil_jset_instance = .true.
    if (present(jvalue)) then
      HttpFilePermissionsUtil_jcell_instance => jvalue
    else
      HttpFilePermissionsUtil_jcell_instance => null()
    end if
  end subroutine

  function HttpFilePermissionsUtil_jnew_0() result(this)
    class(HttpFilePermissionsUtil), pointer :: this
    allocate(this)
    this%jclass = 'HttpFilePermissionsUtil'
  end function

  recursive function HttpFilePermissionsUtil_jm_getInstance_0() result(jresult)
    class(HttpFilePermissionsUtil), pointer :: jresult
        jresult => HttpFilePermissionsUtil_jstatic_instance()
        return
  end function

  recursive subroutine HttpFilePermissionsUtil_jm_create_1(this, j_path)
    class(HttpFilePermissionsUtil), target :: this
    class(AbPath), target, optional :: j_path
    class(AbFile), pointer :: j_file
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_file => AbFile_jm_createAbFileFromAbPath_1(j_path)
        if ((.not. j_file%jm_isFile_0())) then
            jdiscardBoolean = j_file%jm_createNewFile_0()
        end if
  end subroutine
end module HttpFilePermissionsUtil_m

