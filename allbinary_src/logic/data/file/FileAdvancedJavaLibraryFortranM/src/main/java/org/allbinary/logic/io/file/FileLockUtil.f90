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
module FileLockUtil_m
  use JR_m
  use FileChannel_m
  use FileLock_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogUtil_m
  use AbFileOutputStream_m
  use StreamUtil_m
  use AbFile_m
  implicit none

  type, extends(JObject) :: FileLockUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getAll_2 => FileLockUtil_jm_getAll_2
    procedure :: jm_getAllPossible_1 => FileLockUtil_jm_getAllPossible_1
    procedure :: jm_getAllOrNone_1 => FileLockUtil_jm_getAllOrNone_1
    procedure :: jm_getLock_1 => FileLockUtil_jm_getLock_1
    procedure :: jm_getLock_1b => FileLockUtil_jm_getLock_1b
    procedure :: jm_getLock_1c => FileLockUtil_jm_getLock_1c
  end type

  class(FileLockUtil), pointer, save :: FileLockUtil_jcell_instance => null()
  logical, save :: FileLockUtil_jset_instance = .false.

contains

  function FileLockUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileLockUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileLockUtil)
      jresult => object
    end select
  end function

  function FileLockUtil_jstatic_instance() result(jresult)
    class(FileLockUtil), pointer :: jresult
    if (.not. FileLockUtil_jset_instance) then
      FileLockUtil_jset_instance = .true.
      FileLockUtil_jcell_instance => FileLockUtil_jnew_0()
    end if
    jresult => FileLockUtil_jcell_instance
  end function

  subroutine FileLockUtil_jsetstatic_instance(jvalue)
    class(FileLockUtil), target, optional :: jvalue
    FileLockUtil_jset_instance = .true.
    if (present(jvalue)) then
      FileLockUtil_jcell_instance => jvalue
    else
      FileLockUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function FileLockUtil_jnew_0() result(this)
    class(FileLockUtil), pointer :: this
    allocate(this)
    this%jclass = 'FileLockUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function FileLockUtil_jm_getInstance_0() result(jresult)
    class(FileLockUtil), pointer :: jresult
        jresult => FileLockUtil_jstatic_instance()
        return
  end function

  recursive function FileLockUtil_jm_getAll_2(this, j_vector, j_isReturnOnFailure) result(jresult)
    class(FileLockUtil), target :: this
    class(BasicArrayList), target, optional :: j_vector
    logical, value :: j_isReturnOnFailure
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_fileLockVector
    integer(4) :: j_size
    class(AbFile), pointer :: j_file
    class(FileLock), pointer :: j_fileLock
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileLockVector => BasicArrayListD_jnew_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_file => AbFile_jcast(j_vector%jm_get_1(j_index))
            j_fileLock => this%jm_getLock_1(j_file)
            if (associated(j_fileLock)) then
                call this%f_logUtil%jm_putF_3(('File Lock Obtained: ' // j_file%jm_getAbsolutePath_0()), this, 'getAll')
                jdiscardBoolean = j_fileLockVector%jm_add_1(j_fileLock)
            else if (j_isReturnOnFailure) then
                call this%f_logUtil%jm_putF_3(('Total Locks Obtained: ' // JR_intString(j_fileLockVector%jm_size_0())), this, 'getAll')
                jresult => j_fileLockVector
                return
            end if
            j_index = j_index + 1
        end do
        call this%f_logUtil%jm_putF_3(('Total Locks Obtained: ' // JR_intString(j_fileLockVector%jm_size_0())), this, 'getAll')
        jresult => j_fileLockVector
        return
  end function

  recursive function FileLockUtil_jm_getAllPossible_1(this, j_vector) result(jresult)
    class(FileLockUtil), target :: this
    class(BasicArrayList), target, optional :: j_vector
    class(BasicArrayList), pointer :: jresult
        jresult => this%jm_getAll_2(j_vector, .false.)
        return
  end function

  recursive function FileLockUtil_jm_getAllOrNone_1(this, j_vector) result(jresult)
    class(FileLockUtil), target :: this
    class(BasicArrayList), target, optional :: j_vector
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_fileLockVector
        j_fileLockVector => this%jm_getAll_2(j_vector, .true.)
        if ((j_vector%jm_size_0() /= j_fileLockVector%jm_size_0())) then
            jresult => BasicArrayListD_jnew_0()
            return
        else
            jresult => j_fileLockVector
            return
        end if
  end function

  recursive function FileLockUtil_jm_getLock_1(this, j_file) result(jresult)
    class(FileLockUtil), target :: this
    class(AbFile), target, optional :: j_file
    class(FileLock), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => this%jm_getLock_1(AbFileOutputStream_jm_createFromAbFileAppend_2(j_file, .true.))
            return
            continue
  end function

  recursive function FileLockUtil_jm_getLock_1b(this, j_fileOutputStream) result(jresult)
    class(FileLockUtil), target :: this
    class(AbFileOutputStream), target, optional :: j_fileOutputStream
    class(FileLock), pointer :: jresult
    class(FileLock), pointer :: j_fileLock
    class(StreamUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_fileLock => this%jm_getLock_1(j_fileOutputStream%jm_getChannel_0())
            jresult => j_fileLock
            return
            call this%f_logUtil%jm_putF_3('Finally - Closing FileOutputStream', this, 'getLock')
            jtemp1 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp1%jm_close_1(j_fileOutputStream)
  end function

  recursive function FileLockUtil_jm_getLock_1c(this, j_fileChannel) result(jresult)
    class(FileLockUtil), target :: this
    class(FileChannel), target, optional :: j_fileChannel
    class(FileLock), pointer :: jresult
    class(FileLock), pointer :: j_fileLock
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_fileLock => j_fileChannel%jm_tryLock_0()
            jresult => j_fileLock
            return
            call this%f_logUtil%jm_putF_3('Finally - Closing FileChannel', this, 'getLock')
            call j_fileChannel%jm_close_0()
  end function
end module FileLockUtil_m

