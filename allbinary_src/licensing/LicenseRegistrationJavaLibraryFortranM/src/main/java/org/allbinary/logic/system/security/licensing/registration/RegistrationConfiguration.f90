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
! package org.allbinary.logic.system.security.licensing.registration
module RegistrationConfiguration_m
  use JR_m
  use DataInputStream_m
  use InputStream_m
  use OutputStream_m
  use AbDataOutputStream_m
  use FileStreamFactory_m
  use StreamUtil_m
  use FileFactory_m
  use CommonStrings_m
  use StringMaker_m
  use StringUtil_m
  use LogUtil_m
  use PreLogUtil_m
  implicit none

  type, extends(JObject) :: RegistrationConfiguration
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_registrationCode
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_FILE
  contains
    procedure :: jm_read_0 => RegistrationConfiguration_jm_read_0
    procedure :: jm_write_0 => RegistrationConfiguration_jm_write_0
    procedure :: jm_toString_0 => RegistrationConfiguration_jm_toString_0
    procedure :: jm_setRegistrationCode_1 => RegistrationConfiguration_jm_setRegistrationCode_1
    procedure :: jm_getRegistrationCode_0 => RegistrationConfiguration_jm_getRegistrationCode_0
  end type

  class(RegistrationConfiguration), pointer, save :: RegistrationConfiguration_jcell_SINGLETON => null()
  logical, save :: RegistrationConfiguration_jset_SINGLETON = .false.

contains

  function RegistrationConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RegistrationConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RegistrationConfiguration)
      jresult => object
    end select
  end function

  function RegistrationConfiguration_jstatic_SINGLETON() result(jresult)
    class(RegistrationConfiguration), pointer :: jresult
    if (.not. RegistrationConfiguration_jset_SINGLETON) then
      RegistrationConfiguration_jset_SINGLETON = .true.
      RegistrationConfiguration_jcell_SINGLETON => RegistrationConfiguration_jnew_0()
    end if
    jresult => RegistrationConfiguration_jcell_SINGLETON
  end function

  subroutine RegistrationConfiguration_jsetstatic_SINGLETON(jvalue)
    class(RegistrationConfiguration), target, optional :: jvalue
    RegistrationConfiguration_jset_SINGLETON = .true.
    if (present(jvalue)) then
      RegistrationConfiguration_jcell_SINGLETON => jvalue
    else
      RegistrationConfiguration_jcell_SINGLETON => null()
    end if
  end subroutine

  recursive function RegistrationConfiguration_jnew_0() result(this)
    class(RegistrationConfiguration), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(FileFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RegistrationConfiguration'
    this%f_registrationCode = ''
    this%f_NAME = ''
    this%f_FILE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_registrationCode = 'No Registration Code'
    this%f_NAME = 'registrationid'
    this%f_FILE = 'Registration.dat'
        continue ! try
            jtemp1 => FileFactory_jm_getInstance_0()
            if (jtemp1%jm_isFile_1(this%f_FILE)) then
                call this%jm_read_0()
            else
                call this%jm_write_0()
            end if
  end function

  recursive function RegistrationConfiguration_jm_getInstance_0() result(jresult)
    class(RegistrationConfiguration), pointer :: jresult
        jresult => RegistrationConfiguration_jstatic_SINGLETON()
        return
  end function

  recursive subroutine RegistrationConfiguration_jm_read_0(this)
    class(RegistrationConfiguration), target :: this
    class(FileStreamFactory), pointer :: j_fileInputStreamFactory
    class(InputStream), pointer :: j_fileInputStream
    class(DataInputStream), pointer :: j_dataInputStream
    class(StringUtil), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileInputStreamFactory => FileStreamFactory_jm_getInstance_0()
        jtemp2 => StringUtil_jm_getInstance_0()
        j_fileInputStream => j_fileInputStreamFactory%jm_getFileInputStreamInstance_2(jtemp2%f_EMPTY_STRING, this%f_FILE)
        j_dataInputStream => DataInputStream_jnew_1(j_fileInputStream)
        call this%jm_setRegistrationCode_1(j_dataInputStream%jm_readUTF_0())
        jtemp5 => StringMaker_jnew_0()
        jtemp4 => jtemp5%jm_append_1('Read Configuration: ')
        jtemp3 => jtemp4%jm_append_1(this%jm_toString_0())
        call PreLogUtil_jm_put_3(jtemp3%jm_toString_0(), this, 'read')
  end subroutine

  recursive subroutine RegistrationConfiguration_jm_write_0(this)
    class(RegistrationConfiguration), target :: this
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    class(FileStreamFactory), pointer :: j_fileInputStreamFactory
    class(OutputStream), pointer :: j_fileOutputStream
    class(StreamUtil), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringUtil), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_dataOutputStream => null()
        continue ! try
            jtemp9 => StringMaker_jnew_0()
            jtemp8 => jtemp9%jm_append_1('Write Configuration: ')
            jtemp7 => jtemp8%jm_append_1(this%jm_toString_0())
            call this%f_logUtil%jm_putF_3(jtemp7%jm_toString_0(), this, 'write')
            j_fileInputStreamFactory => FileStreamFactory_jm_getInstance_0()
            jtemp10 => StringUtil_jm_getInstance_0()
            j_fileOutputStream => j_fileInputStreamFactory%jm_getFileOutputStreamInstance_2(jtemp10%f_EMPTY_STRING, this%f_FILE)
            j_dataOutputStream => AbDataOutputStream_jnew_1(j_fileOutputStream)
            call j_dataOutputStream%jm_writeUTF_1(this%jm_getRegistrationCode_0())
            call j_dataOutputStream%jm_flush_0()
            jtemp6 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp6%jm_close_1(j_dataOutputStream)
  end subroutine

  recursive function RegistrationConfiguration_jm_toString_0(this) result(jresult)
    class(RegistrationConfiguration), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
        jtemp13 => StringMaker_jnew_0()
        jtemp12 => jtemp13%jm_append_1('Registration Code: ')
        jtemp11 => jtemp12%jm_append_1(this%jm_getRegistrationCode_0())
        jresult = jtemp11%jm_toString_0()
        return
  end function

  recursive subroutine RegistrationConfiguration_jm_setRegistrationCode_1(this, j_registrationCode)
    class(RegistrationConfiguration), target :: this
    character(len=*), intent(in) :: j_registrationCode
        this%f_registrationCode = j_registrationCode
  end subroutine

  recursive function RegistrationConfiguration_jm_getRegistrationCode_0(this) result(jresult)
    class(RegistrationConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_registrationCode
        return
  end function
end module RegistrationConfiguration_m

