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
module FileUploadData_m
  use JR_m
  implicit none

  type, extends(JObject) :: FileUploadData
    character(len=:), allocatable :: f_FILE
    character(len=:), allocatable :: f_UPLOAD_TO_FILE_PATH
    character(len=:), allocatable :: f_FILE_DATA
  end type

  class(FileUploadData), pointer, save :: FileUploadData_jcell_instance => null()
  logical, save :: FileUploadData_jset_instance = .false.

contains

  function FileUploadData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileUploadData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileUploadData)
      jresult => object
    end select
  end function

  function FileUploadData_jstatic_instance() result(jresult)
    class(FileUploadData), pointer :: jresult
    if (.not. FileUploadData_jset_instance) then
      FileUploadData_jset_instance = .true.
      FileUploadData_jcell_instance => FileUploadData_jnew_0()
    end if
    jresult => FileUploadData_jcell_instance
  end function

  subroutine FileUploadData_jsetstatic_instance(jvalue)
    class(FileUploadData), target, optional :: jvalue
    FileUploadData_jset_instance = .true.
    if (present(jvalue)) then
      FileUploadData_jcell_instance => jvalue
    else
      FileUploadData_jcell_instance => null()
    end if
  end subroutine

  function FileUploadData_jnew_0() result(this)
    class(FileUploadData), pointer :: this
    allocate(this)
    this%jclass = 'FileUploadData'
    this%f_FILE = ''
    this%f_UPLOAD_TO_FILE_PATH = ''
    this%f_FILE_DATA = ''
    this%f_FILE = 'download_file_permissions.xml'
    this%f_UPLOAD_TO_FILE_PATH = 'FILE_UPLOAD_UPLOAD_TO_FILE_PATH'
    this%f_FILE_DATA = 'FILE_UPLOAD_FILE_DATA'
  end function

  recursive function FileUploadData_jm_getInstance_0() result(jresult)
    class(FileUploadData), pointer :: jresult
        jresult => FileUploadData_jstatic_instance()
        return
  end function
end module FileUploadData_m

