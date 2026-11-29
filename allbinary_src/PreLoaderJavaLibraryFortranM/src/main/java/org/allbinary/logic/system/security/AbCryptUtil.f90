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
! package org.allbinary.logic.system.security
module AbCryptUtil_m
  use JR_m
  use ByteArrayOutputStream_m
  use InputStream_m
  use StreamUtil_m
  use AbCrypt_m
  use KeySpecFactory_m
  implicit none

  type, extends(JObject) :: AbCryptUtil
    class(StreamUtil), pointer :: f_streamUtil => null()
  contains
    procedure :: jm_decrypt_2 => AbCryptUtil_jm_decrypt_2
  end type

  class(AbCryptUtil), pointer, save :: AbCryptUtil_jcell_instance => null()
  logical, save :: AbCryptUtil_jset_instance = .false.

contains

  function AbCryptUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbCryptUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbCryptUtil)
      jresult => object
    end select
  end function

  function AbCryptUtil_jstatic_instance() result(jresult)
    class(AbCryptUtil), pointer :: jresult
    if (.not. AbCryptUtil_jset_instance) then
      AbCryptUtil_jset_instance = .true.
      AbCryptUtil_jcell_instance => AbCryptUtil_jnew_0()
    end if
    jresult => AbCryptUtil_jcell_instance
  end function

  subroutine AbCryptUtil_jsetstatic_instance(jvalue)
    class(AbCryptUtil), target, optional :: jvalue
    AbCryptUtil_jset_instance = .true.
    if (present(jvalue)) then
      AbCryptUtil_jcell_instance => jvalue
    else
      AbCryptUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function AbCryptUtil_jnew_0() result(this)
    class(AbCryptUtil), pointer :: this
    allocate(this)
    this%jclass = 'AbCryptUtil'
    this%f_streamUtil => StreamUtil_jm_getInstance_0()
        continue
  end function

  recursive function AbCryptUtil_jm_getInstance_0() result(jresult)
    class(AbCryptUtil), pointer :: jresult
        jresult => AbCryptUtil_jstatic_instance()
        return
  end function

  recursive function AbCryptUtil_jm_decrypt_2(this, j_inputStream, j_key) result(jresult)
    class(AbCryptUtil), target :: this
    class(InputStream), target, optional :: j_inputStream
    character(len=*), intent(in) :: j_key
    integer(4), allocatable :: jresult(:)
    class(ByteArrayOutputStream), pointer :: j_outputStream
    class(AbCrypt), pointer :: j_abCrypt
    class(KeySpecFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_outputStream => null()
        continue ! try
            j_outputStream => ByteArrayOutputStream_jcast(this%f_streamUtil%jm_get_3(j_inputStream, ByteArrayOutputStream_jnew_0(), JR_newIntArray(16384)))
            jtemp1 => KeySpecFactory_jm_getInstance_0()
            j_abCrypt => AbCrypt_jnew_1(jtemp1%f_DESEDE)
            call j_abCrypt%jm_init_1(j_key)
            jresult = j_abCrypt%jm_decrypt_1(j_outputStream%jm_toByteArray_0())
            return
            jdiscardBoolean = this%f_streamUtil%jm_close_1(j_outputStream)
            jdiscardBoolean = this%f_streamUtil%jm_close_1(j_inputStream)
  end function
end module AbCryptUtil_m

