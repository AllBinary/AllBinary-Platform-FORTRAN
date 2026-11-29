! Generated Code Do Not Modify
! package org.allbinary.logic.control.crypt
module SuperCrypt_m
  use JR_m
  implicit none

  type, extends(JObject) :: SuperCrypt
  contains
    procedure :: jm_encrypt_1 => SuperCrypt_jm_encrypt_1
    procedure :: jm_decrypt_1 => SuperCrypt_jm_decrypt_1
  end type

  integer(4), save :: SuperCrypt_jcell_KEYMAX
  logical, save :: SuperCrypt_jset_KEYMAX = .false.

contains

  function SuperCrypt_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SuperCrypt), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SuperCrypt)
      jresult => object
    end select
  end function

  function SuperCrypt_jstatic_KEYMAX() result(jresult)
    integer(4) :: jresult
    if (.not. SuperCrypt_jset_KEYMAX) then
      SuperCrypt_jset_KEYMAX = .true.
      SuperCrypt_jcell_KEYMAX = 0
    end if
    jresult = SuperCrypt_jcell_KEYMAX
  end function

  subroutine SuperCrypt_jsetstatic_KEYMAX(jvalue)
    integer(4), value :: jvalue
    SuperCrypt_jset_KEYMAX = .true.
    SuperCrypt_jcell_KEYMAX = jvalue
  end subroutine

  recursive function SuperCrypt_jnew_1(j_key) result(this)
    integer(4), value :: j_key
    class(SuperCrypt), pointer :: this
    allocate(this)
    this%jclass = 'SuperCrypt'
        continue
  end function

  recursive function SuperCrypt_jm_encrypt_1(this, j_value) result(jresult)
    class(SuperCrypt), target :: this
    character(len=*), intent(in) :: j_value
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function SuperCrypt_jm_decrypt_1(this, j_value) result(jresult)
    class(SuperCrypt), target :: this
    character(len=*), intent(in) :: j_value
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module SuperCrypt_m

