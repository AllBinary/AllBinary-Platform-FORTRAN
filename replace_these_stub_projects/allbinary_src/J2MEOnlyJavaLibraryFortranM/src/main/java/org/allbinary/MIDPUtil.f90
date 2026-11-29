!
! AllBinary Open License Version 1
! Copyright (c) 2026 AllBinary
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
! package org.allbinary
module MIDPUtil_m
  use JR_m
  use IOException_m
  use InputStream_m
  use Form_m
  use Image_m
  use Item_m
  use Manager_m
  use MediaException_m
  use Player_m
  implicit none

  type, extends(JObject) :: MIDPUtil
  contains
    procedure :: jm_createImageWH_2 => MIDPUtil_jm_createImageWH_2
    procedure :: jm_createImageFromByteArray_3 => MIDPUtil_jm_createImageFromByteArray_3
    procedure :: jm_createImageFromInputStream_1 => MIDPUtil_jm_createImageFromInputStream_1
    procedure :: jm_createPlayerFromInputStream_2 => MIDPUtil_jm_createPlayerFromInputStream_2
    procedure :: jm_appendItem_2 => MIDPUtil_jm_appendItem_2
  end type

  class(MIDPUtil), pointer, save :: MIDPUtil_jcell_instance => null()
  logical, save :: MIDPUtil_jset_instance = .false.

contains

  function MIDPUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MIDPUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MIDPUtil)
      jresult => object
    end select
  end function

  function MIDPUtil_jstatic_instance() result(jresult)
    class(MIDPUtil), pointer :: jresult
    if (.not. MIDPUtil_jset_instance) then
      MIDPUtil_jset_instance = .true.
      MIDPUtil_jcell_instance => MIDPUtil_jnew_0()
    end if
    jresult => MIDPUtil_jcell_instance
  end function

  subroutine MIDPUtil_jsetstatic_instance(jvalue)
    class(MIDPUtil), target, optional :: jvalue
    MIDPUtil_jset_instance = .true.
    if (present(jvalue)) then
      MIDPUtil_jcell_instance => jvalue
    else
      MIDPUtil_jcell_instance => null()
    end if
  end subroutine

  function MIDPUtil_jnew_0() result(this)
    class(MIDPUtil), pointer :: this
    allocate(this)
    this%jclass = 'MIDPUtil'
  end function

  recursive function MIDPUtil_jm_getInstance_0() result(jresult)
    class(MIDPUtil), pointer :: jresult
        jresult => MIDPUtil_jstatic_instance()
        return
  end function

  recursive function MIDPUtil_jm_createImageWH_2(this, j_width, j_height) result(jresult)
    class(MIDPUtil), target :: this
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(Image), pointer :: jresult
        jresult => Image_jm_createImageWH_2(j_width, j_height)
        return
  end function

  recursive function MIDPUtil_jm_createImageFromByteArray_3(this, j_imageData, j_imageOffset, j_imageLength) result(jresult)
    class(MIDPUtil), target :: this
    integer(4) :: j_imageData(:)
    integer(4), value :: j_imageOffset
    integer(4), value :: j_imageLength
    class(Image), pointer :: jresult
        jresult => Image_jm_createImageFromByteArray_3(j_imageData, j_imageOffset, j_imageLength)
        return
  end function

  recursive function MIDPUtil_jm_createImageFromInputStream_1(this, j_inputStream) result(jresult)
    class(MIDPUtil), target :: this
    class(InputStream), target, optional :: j_inputStream
    class(Image), pointer :: jresult
        jresult => Image_jm_createImageFromInputStream_1(j_inputStream)
        return
  end function

  recursive function MIDPUtil_jm_createPlayerFromInputStream_2(this, j_inputStream, j_type) result(jresult)
    class(MIDPUtil), target :: this
    class(InputStream), target, optional :: j_inputStream
    character(len=*), intent(in) :: j_type
    class(Player), pointer :: jresult
        jresult => Manager_jm_createPlayerFromInputStream_2(j_inputStream, j_type)
        return
  end function

  recursive function MIDPUtil_jm_appendItem_2(this, j_form, j_item) result(jresult)
    class(MIDPUtil), target :: this
    class(Form), target, optional :: j_form
    class(Item), target, optional :: j_item
    integer(4) :: jresult
        jresult = j_form%jm_appendItem_1(j_item)
        return
  end function
end module MIDPUtil_m

