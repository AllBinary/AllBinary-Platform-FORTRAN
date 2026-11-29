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
! package org.allbinary.logic.io
module FileStreamFactory_m
  use JR_m
  use Context_m
  use ResourceUtil_m
  use NullUtil_m
  use AbFileInputStream_m
  use AbFileOutputStream_m
  implicit none

  type, extends(JObject) :: FileStreamFactory
    class(JObject), pointer :: f_context => null()
  contains
    procedure :: jm_getFileInputStreamInstance_2 => FileStreamFactory_jm_getFileInputStreamInstance_2
    procedure :: jm_getFileOutputStreamInstance_2 => FileStreamFactory_jm_getFileOutputStreamInstance_2
    procedure :: jm_delete_2 => FileStreamFactory_jm_delete_2
    procedure :: jm_getContext_0 => FileStreamFactory_jm_getContext_0
  end type

  class(JObject), pointer, save :: FileStreamFactory_jcell_SINGLETON => null()
  logical, save :: FileStreamFactory_jset_SINGLETON = .false.

contains

  function FileStreamFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileStreamFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileStreamFactory)
      jresult => object
    end select
  end function

  function FileStreamFactory_jstatic_SINGLETON() result(jresult)
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
    if (.not. FileStreamFactory_jset_SINGLETON) then
      FileStreamFactory_jset_SINGLETON = .true.
      jtemp1 => NullUtil_jm_getInstance_0()
    FileStreamFactory_jcell_SINGLETON => jtemp1%f_NULL_OBJECT
    end if
    jresult => FileStreamFactory_jcell_SINGLETON
  end function

  subroutine FileStreamFactory_jsetstatic_SINGLETON(jvalue)
    class(JObject), target, optional :: jvalue
    FileStreamFactory_jset_SINGLETON = .true.
    if (present(jvalue)) then
      FileStreamFactory_jcell_SINGLETON => jvalue
    else
      FileStreamFactory_jcell_SINGLETON => null()
    end if
  end subroutine

  recursive function FileStreamFactory_jnew_1(j_context) result(this)
    class(Context), target, optional :: j_context
    class(FileStreamFactory), pointer :: this
    allocate(this)
    this%jclass = 'FileStreamFactory'
    
        this%f_context => j_context
  end function

  recursive function FileStreamFactory_jm_getInstance_0() result(jresult)
    class(FileStreamFactory), pointer :: jresult
    class(NullUtil), pointer :: jtemp2
    class(ResourceUtil), pointer :: jtemp3
        jtemp2 => NullUtil_jm_getInstance_0()
        if (JR_same(FileStreamFactory_jstatic_SINGLETON(), jtemp2%f_NULL_OBJECT)) then
            jtemp3 => ResourceUtil_jm_getInstance_0()
            call FileStreamFactory_jsetstatic_SINGLETON(FileStreamFactory_jnew_1(jtemp3%jm_getContext_0()))
        end if
        jresult => FileStreamFactory_jcast(FileStreamFactory_jstatic_SINGLETON())
        return
  end function

  recursive function FileStreamFactory_jm_getFileInputStreamInstance_2(this, j_path, j_fileName) result(jresult)
    class(FileStreamFactory), target :: this
    character(len=*), intent(in) :: j_path
    character(len=*), intent(in) :: j_fileName
    class(AbFileInputStream), pointer :: jresult
    class(Context), pointer :: jtemp4
        jtemp4 => this%jm_getContext_0()
        jresult => AbFileInputStream_jnew_1(jtemp4%jm_openFileInput_1(j_fileName))
        return
  end function

  recursive function FileStreamFactory_jm_getFileOutputStreamInstance_2(this, j_path, j_fileName) result(jresult)
    class(FileStreamFactory), target :: this
    character(len=*), intent(in) :: j_path
    character(len=*), intent(in) :: j_fileName
    class(AbFileOutputStream), pointer :: jresult
    class(Context), pointer :: j_context
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_context => this%jm_getContext_0()
        call j_context%jm_deleteFile_1(j_fileName)
        jresult => AbFileOutputStream_jnew_1(j_context%jm_openFileOutput_2(j_fileName, 0))
        return
  end function

  recursive subroutine FileStreamFactory_jm_delete_2(this, j_path, j_fileName)
    class(FileStreamFactory), target :: this
    character(len=*), intent(in) :: j_path
    character(len=*), intent(in) :: j_fileName
    class(Context), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => this%jm_getContext_0()
        call jtemp5%jm_deleteFile_1(j_fileName)
  end subroutine

  recursive function FileStreamFactory_jm_getContext_0(this) result(jresult)
    class(FileStreamFactory), target :: this
    class(Context), pointer :: jresult
        jresult => Context_jcast(this%f_context)
        return
  end function
end module FileStreamFactory_m

