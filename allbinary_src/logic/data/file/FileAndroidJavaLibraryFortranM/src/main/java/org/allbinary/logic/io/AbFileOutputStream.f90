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
module AbFileOutputStream_m
  use JR_m
  use FileNotFoundException_m
  use FileOutputStream_m
  use IOException_m
  use OutputStream_m
  use FileChannel_m
  use AbFile_m
  use AbFileNativeUtil_m
  implicit none

  type, extends(OutputStream) :: AbFileOutputStream
    class(FileOutputStream), pointer :: f_fileOutputStream => null()
  contains
    procedure :: jm_close_0 => AbFileOutputStream_jm_close_0
    procedure :: jm_getChannel_0 => AbFileOutputStream_jm_getChannel_0
    procedure :: jm_write_1 => AbFileOutputStream_jm_write_1
    procedure :: jm_write_3 => AbFileOutputStream_jm_write_3
    procedure :: jm_write_1b => AbFileOutputStream_jm_write_1b
  end type


contains

  function AbFileOutputStream_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbFileOutputStream), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbFileOutputStream)
      jresult => object
    end select
  end function

  recursive function AbFileOutputStream_jnew_1(j_fileOutputStream) result(this)
    class(FileOutputStream), target, optional :: j_fileOutputStream
    class(AbFileOutputStream), pointer :: this
    allocate(this)
    this%jclass = 'AbFileOutputStream'
    
        this%f_fileOutputStream => j_fileOutputStream
  end function

  recursive function AbFileOutputStream_jm_createFromAbFile_1(j_file) result(jresult)
    class(AbFile), target, optional :: j_file
    class(AbFileOutputStream), pointer :: jresult
        jresult => AbFileOutputStream_jnew_1(FileOutputStream_jnew_1(AbFileNativeUtil_jm_get_1(j_file)))
        return
  end function

  recursive function AbFileOutputStream_jm_createFromAbFileAppend_2(j_file, j_append) result(jresult)
    class(AbFile), target, optional :: j_file
    logical, value :: j_append
    class(AbFileOutputStream), pointer :: jresult
        jresult => AbFileOutputStream_jnew_1(FileOutputStream_jnew_1(j_file%jm_getPath_0()))
        return
  end function

  recursive function AbFileOutputStream_jm_createFromFilePath_1(j_name) result(jresult)
    character(len=*), intent(in) :: j_name
    class(AbFileOutputStream), pointer :: jresult
        jresult => AbFileOutputStream_jnew_1(FileOutputStream_jnew_1(j_name))
        return
  end function

  recursive function AbFileOutputStream_jm_createFromFilePathAppend_2(j_name, j_append) result(jresult)
    character(len=*), intent(in) :: j_name
    logical, value :: j_append
    class(AbFileOutputStream), pointer :: jresult
        jresult => AbFileOutputStream_jnew_1(FileOutputStream_jnew_1(j_name))
        return
  end function

  recursive subroutine AbFileOutputStream_jm_close_0(this)
    class(AbFileOutputStream), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_fileOutputStream%jm_close_0()
  end subroutine

  recursive function AbFileOutputStream_jm_getChannel_0(this) result(jresult)
    class(AbFileOutputStream), target :: this
    class(FileChannel), pointer :: jresult
        jresult => this%f_fileOutputStream%jm_getChannel_0()
        return
  end function

  recursive subroutine AbFileOutputStream_jm_write_1(this, j_theByte)
    class(AbFileOutputStream), target :: this
    integer(4) :: j_theByte(:)
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_fileOutputStream%jm_write_1b(j_theByte)
  end subroutine

  recursive subroutine AbFileOutputStream_jm_write_3(this, j_theBytes, j_off, j_len)
    class(AbFileOutputStream), target :: this
    integer(4) :: j_theBytes(:)
    integer(4), value :: j_off
    integer(4), value :: j_len
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_fileOutputStream%jm_write_3(j_theBytes, j_off, j_len)
  end subroutine

  recursive subroutine AbFileOutputStream_jm_write_1b(this, j_theByte)
    class(AbFileOutputStream), target :: this
    integer(4), value :: j_theByte
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_fileOutputStream%jm_write_1b(j_theByte)
  end subroutine
end module AbFileOutputStream_m

