! Generated Code Do Not Modify
! package org.allbinary.android
module ToastUtil_m
  use JR_m
  use Context_m
  use View_m
  use Toast_m
  use LogUtil_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: ToastUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_makeToast_4 => ToastUtil_jm_makeToast_4
  end type

  class(ToastUtil), pointer, save :: ToastUtil_jcell_instance => null()
  logical, save :: ToastUtil_jset_instance = .false.

contains

  function ToastUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ToastUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ToastUtil)
      jresult => object
    end select
  end function

  function ToastUtil_jstatic_instance() result(jresult)
    class(ToastUtil), pointer :: jresult
    if (.not. ToastUtil_jset_instance) then
      ToastUtil_jset_instance = .true.
      ToastUtil_jcell_instance => ToastUtil_jnew_0()
    end if
    jresult => ToastUtil_jcell_instance
  end function

  subroutine ToastUtil_jsetstatic_instance(jvalue)
    class(ToastUtil), target, optional :: jvalue
    ToastUtil_jset_instance = .true.
    if (present(jvalue)) then
      ToastUtil_jcell_instance => jvalue
    else
      ToastUtil_jcell_instance => null()
    end if
  end subroutine

  function ToastUtil_jnew_0() result(this)
    class(ToastUtil), pointer :: this
    allocate(this)
    this%jclass = 'ToastUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive function ToastUtil_jm_getInstance_0() result(jresult)
    class(ToastUtil), pointer :: jresult
        jresult => ToastUtil_jstatic_instance()
        return
  end function

  recursive subroutine ToastUtil_jm_makeToast_4(this, j_view, j_context, j_message, j_time)
    class(ToastUtil), target :: this
    class(View), target, optional :: j_view
    class(Context), target, optional :: j_context
    character(len=*), intent(in) :: j_message
    integer(4), value :: j_time
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_view%jm_post_1(MakeToast_jnew_3(j_context, j_message, j_time))
  end subroutine
end module ToastUtil_m

