! Generated Code Do Not Modify
! package org.allbinary.game.input
module AndroidGameKey_m
  use JR_m
  use StringUtil_m
  use Input_m
  use InputFactory_m
  implicit none

  type, extends(Input) :: AndroidGameKey
  contains
    procedure :: jm_toString_0 => AndroidGameKey_jm_toString_0
  end type


contains

  function AndroidGameKey_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidGameKey), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidGameKey)
      jresult => object
    end select
  end function

  recursive function AndroidGameKey_jnew_2(j_keyCode, j_name) result(this)
    integer(4), value :: j_keyCode
    character(len=*), intent(in) :: j_name
    class(AndroidGameKey), pointer :: this
    class(InputFactory), pointer :: j_inputFactory
    allocate(this)
    this%jclass = 'AndroidGameKey'
        continue ! super()
        j_inputFactory => InputFactory_jm_getInstance_0()
        j_inputFactory%f_inputIntegerArray((this%jm_getId_0()) + 1)%v => this
  end function

  recursive function AndroidGameKey_jm_toString_0(this) result(jresult)
    class(AndroidGameKey), target :: this
    character(len=:), allocatable :: jresult
        jresult = ('AndroidGameKey: ' // this%Input%jm_toString_0())
        return
  end function

  recursive function AndroidGameKey_jm_getString_1(j_keyCode) result(jresult)
    integer(4), value :: j_keyCode
    character(len=:), allocatable :: jresult
    class(Input), pointer :: j_input
    class(InputFactory), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
        jtemp1 => InputFactory_jm_getInstance_0()
        j_input => jtemp1%jm_getInstanceById_1(j_keyCode)
        if (associated(j_input)) then
            jresult = j_input%jm_getName_0()
            return
        else
            jtemp2 => StringUtil_jm_getInstance_0()
            jresult = jtemp2%f_EMPTY_STRING
            return
        end if
  end function
end module AndroidGameKey_m

function AndroidGameKey_jnew_2_jext(p1, p2) result(this)
  use AndroidGameKey_m, only: JObject, AndroidGameKey_jnew_2
  implicit none
      integer(4), value :: p1
      character(len=*), intent(in) :: p2
  class(JObject), pointer :: this
  this => AndroidGameKey_jnew_2(p1, p2)
end function

