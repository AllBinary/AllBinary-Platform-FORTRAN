! Generated Code Do Not Modify
! package org.allbinary.logic.control.crypt
module Encoder_m
  use JR_m
  implicit none

  type, extends(JObject) :: Encoder
  end type


contains

  function Encoder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Encoder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Encoder)
      jresult => object
    end select
  end function

  recursive function Encoder_jnew_0() result(this)
    class(Encoder), pointer :: this
    allocate(this)
    this%jclass = 'Encoder'
        continue
  end function

  recursive function Encoder_jm_encode_1(j_value) result(jresult)
    integer(4) :: j_value(:)
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function Encoder_jm_decode_1(j_value) result(jresult)
    character(len=*), intent(in) :: j_value
    integer(4), allocatable :: jresult(:)
        jresult = null()
        return
  end function
end module Encoder_m

