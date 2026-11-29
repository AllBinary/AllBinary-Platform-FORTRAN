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
module AbFileInputStream_m
  use JR_m
  use FileInputStream_m
  use FileNotFoundException_m
  use IOException_m
  use InputStream_m
  use FileChannel_m
  implicit none

  type, extends(InputStream) :: AbFileInputStream
    class(FileInputStream), pointer :: f_fileInputStream => null()
  contains
    procedure :: jm_mark_1 => AbFileInputStream_jm_mark_1
    procedure :: jm_markSupported_0 => AbFileInputStream_jm_markSupported_0
    procedure :: jm_reset_0 => AbFileInputStream_jm_reset_0
    procedure :: jm_available_0 => AbFileInputStream_jm_available_0
    procedure :: jm_close_0 => AbFileInputStream_jm_close_0
    procedure :: jm_getChannel_0 => AbFileInputStream_jm_getChannel_0
    procedure :: jm_read_0 => AbFileInputStream_jm_read_0
    procedure :: jm_read_1 => AbFileInputStream_jm_read_1
    procedure :: jm_read_3 => AbFileInputStream_jm_read_3
    procedure :: jm_skip_1 => AbFileInputStream_jm_skip_1
  end type


contains

  function AbFileInputStream_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbFileInputStream), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbFileInputStream)
      jresult => object
    end select
  end function

  recursive function AbFileInputStream_jnew_1(j_fileInputStream) result(this)
    class(FileInputStream), target, optional :: j_fileInputStream
    class(AbFileInputStream), pointer :: this
    allocate(this)
    this%jclass = 'AbFileInputStream'
    
        this%f_fileInputStream => j_fileInputStream
  end function

  recursive subroutine AbFileInputStream_jm_mark_1(this, j_readlimit)
    class(AbFileInputStream), target :: this
    integer(4), value :: j_readlimit
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_fileInputStream%jm_mark_1(j_readlimit)
  end subroutine

  recursive function AbFileInputStream_jm_markSupported_0(this) result(jresult)
    class(AbFileInputStream), target :: this
    logical :: jresult
        jresult = this%f_fileInputStream%jm_markSupported_0()
        return
  end function

  recursive subroutine AbFileInputStream_jm_reset_0(this)
    class(AbFileInputStream), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_fileInputStream%jm_reset_0()
  end subroutine

  recursive function AbFileInputStream_jm_available_0(this) result(jresult)
    class(AbFileInputStream), target :: this
    integer(4) :: jresult
        jresult = this%f_fileInputStream%jm_available_0()
        return
  end function

  recursive subroutine AbFileInputStream_jm_close_0(this)
    class(AbFileInputStream), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_fileInputStream%jm_close_0()
  end subroutine

  recursive function AbFileInputStream_jm_getChannel_0(this) result(jresult)
    class(AbFileInputStream), target :: this
    class(FileChannel), pointer :: jresult
        jresult => this%f_fileInputStream%jm_getChannel_0()
        return
  end function

  recursive function AbFileInputStream_jm_read_0(this) result(jresult)
    class(AbFileInputStream), target :: this
    integer(4) :: jresult
        jresult = this%f_fileInputStream%jm_read_0()
        return
  end function

  recursive function AbFileInputStream_jm_read_1(this, j_b) result(jresult)
    class(AbFileInputStream), target :: this
    integer(4) :: j_b(:)
    integer(4) :: jresult
        jresult = this%f_fileInputStream%jm_read_1(j_b)
        return
  end function

  recursive function AbFileInputStream_jm_read_3(this, j_b, j_off, j_len) result(jresult)
    class(AbFileInputStream), target :: this
    integer(4) :: j_b(:)
    integer(4), value :: j_off
    integer(4), value :: j_len
    integer(4) :: jresult
        jresult = this%f_fileInputStream%jm_read_3(j_b, j_off, j_len)
        return
  end function

  recursive function AbFileInputStream_jm_skip_1(this, j_n) result(jresult)
    class(AbFileInputStream), target :: this
    integer(8), value :: j_n
    integer(8) :: jresult
        jresult = this%f_fileInputStream%jm_skip_1(j_n)
        return
  end function
end module AbFileInputStream_m

