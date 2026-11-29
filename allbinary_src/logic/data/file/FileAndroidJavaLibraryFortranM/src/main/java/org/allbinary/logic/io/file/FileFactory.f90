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
! package org.allbinary.logic.io.file
module FileFactory_m
  use JR_m
  use FileNotFoundException_m
  use Context_m
  use ResourceUtil_m
  use AbFile_m
  implicit none

  type, extends(JObject) :: FileFactory
    class(Context), pointer :: f_context => null()
  contains
    procedure :: jm_isFile_1 => FileFactory_jm_isFile_1
    procedure :: jm_getContext_0 => FileFactory_jm_getContext_0
    procedure :: jm_getFile_1 => FileFactory_jm_getFile_1
    procedure :: jm_getInstance_2 => FileFactory_jm_getInstance_2
  end type

  class(FileFactory), pointer, save :: FileFactory_jcell_SINGLETON => null()
  logical, save :: FileFactory_jset_SINGLETON = .false.

contains

  function FileFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileFactory)
      jresult => object
    end select
  end function

  function FileFactory_jstatic_SINGLETON() result(jresult)
    class(FileFactory), pointer :: jresult
    class(ResourceUtil), pointer :: jtemp1
    if (.not. FileFactory_jset_SINGLETON) then
      FileFactory_jset_SINGLETON = .true.
      jtemp1 => ResourceUtil_jm_getInstance_0()
    FileFactory_jcell_SINGLETON => FileFactory_jnew_1(jtemp1%jm_getContext_0())
    end if
    jresult => FileFactory_jcell_SINGLETON
  end function

  subroutine FileFactory_jsetstatic_SINGLETON(jvalue)
    class(FileFactory), target, optional :: jvalue
    FileFactory_jset_SINGLETON = .true.
    if (present(jvalue)) then
      FileFactory_jcell_SINGLETON => jvalue
    else
      FileFactory_jcell_SINGLETON => null()
    end if
  end subroutine

  recursive function FileFactory_jnew_1(j_context) result(this)
    class(Context), target, optional :: j_context
    class(FileFactory), pointer :: this
    allocate(this)
    this%jclass = 'FileFactory'
    
        this%f_context => j_context
  end function

  recursive function FileFactory_jm_getInstance_0() result(jresult)
    class(FileFactory), pointer :: jresult
        jresult => FileFactory_jstatic_SINGLETON()
        return
  end function

  recursive function FileFactory_jm_isFile_1(this, j_path) result(jresult)
    class(FileFactory), target :: this
    character(len=*), intent(in) :: j_path
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_context%jm_openFileInput_1(j_path)
            jresult = .true.
            return
  end function

  recursive function FileFactory_jm_getContext_0(this) result(jresult)
    class(FileFactory), target :: this
    class(Context), pointer :: jresult
        jresult => this%f_context
        return
  end function

  recursive function FileFactory_jm_getFile_1(this, j_filePath) result(jresult)
    class(FileFactory), target :: this
    character(len=*), intent(in) :: j_filePath
    class(AbFile), pointer :: jresult
        jresult => AbFile_jm_createAbFileFromRawPath_1(j_filePath)
        return
  end function

  recursive function FileFactory_jm_getInstance_2(this, j_file, j_childFilePath) result(jresult)
    class(FileFactory), target :: this
    class(AbFile), target, optional :: j_file
    character(len=*), intent(in) :: j_childFilePath
    class(AbFile), pointer :: jresult
        jresult => AbFile_jm_createAbFileWithChild_2(j_file, j_childFilePath)
        return
  end function
end module FileFactory_m

