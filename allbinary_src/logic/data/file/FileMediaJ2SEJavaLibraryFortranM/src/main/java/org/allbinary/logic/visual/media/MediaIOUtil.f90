! Generated Code Do Not Modify
! package org.allbinary.logic.visual.media
module MediaIOUtil_m
  use JR_m
  implicit none

  type, extends(JObject) :: MediaIOUtil
  contains
    procedure :: jm_getReaderFormatNames_0 => MediaIOUtil_jm_getReaderFormatNames_0
    procedure :: jm_getWriterFormatNames_0 => MediaIOUtil_jm_getWriterFormatNames_0
  end type

  class(MediaIOUtil), pointer, save :: MediaIOUtil_jcell_instance => null()
  logical, save :: MediaIOUtil_jset_instance = .false.

contains

  function MediaIOUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MediaIOUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MediaIOUtil)
      jresult => object
    end select
  end function

  function MediaIOUtil_jstatic_instance() result(jresult)
    class(MediaIOUtil), pointer :: jresult
    if (.not. MediaIOUtil_jset_instance) then
      MediaIOUtil_jset_instance = .true.
      MediaIOUtil_jcell_instance => MediaIOUtil_jnew_0()
    end if
    jresult => MediaIOUtil_jcell_instance
  end function

  subroutine MediaIOUtil_jsetstatic_instance(jvalue)
    class(MediaIOUtil), target, optional :: jvalue
    MediaIOUtil_jset_instance = .true.
    if (present(jvalue)) then
      MediaIOUtil_jcell_instance => jvalue
    else
      MediaIOUtil_jcell_instance => null()
    end if
  end subroutine

  function MediaIOUtil_jnew_0() result(this)
    class(MediaIOUtil), pointer :: this
    allocate(this)
    this%jclass = 'MediaIOUtil'
  end function

  recursive function MediaIOUtil_jm_getInstance_0() result(jresult)
    class(MediaIOUtil), pointer :: jresult
        jresult => MediaIOUtil_jstatic_instance()
        return
  end function

  recursive function MediaIOUtil_jm_getReaderFormatNames_0(this) result(jresult)
    class(MediaIOUtil), target :: this
    type(JString), allocatable :: jresult(:)
        jresult = ImageIO_jm_getReaderFormatNames_0()
        return
  end function

  recursive function MediaIOUtil_jm_getWriterFormatNames_0(this) result(jresult)
    class(MediaIOUtil), target :: this
    type(JString), allocatable :: jresult(:)
        jresult = ImageIO_jm_getWriterFormatNames_0()
        return
  end function
end module MediaIOUtil_m

