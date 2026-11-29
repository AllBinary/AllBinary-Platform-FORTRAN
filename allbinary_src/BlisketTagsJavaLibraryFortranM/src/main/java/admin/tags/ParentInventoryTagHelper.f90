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
! package admin.tags
module ParentInventoryTagHelper_m
  use JR_m
  use StringMaker_m
  use HelperTag_m
  implicit none

  type, extends(JObject) :: ParentInventoryTagHelper
  contains
    procedure :: jm_isValid_2 => ParentInventoryTagHelper_jm_isValid_2
  end type

  class(ParentInventoryTagHelper), pointer, save :: ParentInventoryTagHelper_jcell_instance => null()
  logical, save :: ParentInventoryTagHelper_jset_instance = .false.

contains

  function ParentInventoryTagHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ParentInventoryTagHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ParentInventoryTagHelper)
      jresult => object
    end select
  end function

  function ParentInventoryTagHelper_jstatic_instance() result(jresult)
    class(ParentInventoryTagHelper), pointer :: jresult
    if (.not. ParentInventoryTagHelper_jset_instance) then
      ParentInventoryTagHelper_jset_instance = .true.
      ParentInventoryTagHelper_jcell_instance => ParentInventoryTagHelper_jnew_0()
    end if
    jresult => ParentInventoryTagHelper_jcell_instance
  end function

  subroutine ParentInventoryTagHelper_jsetstatic_instance(jvalue)
    class(ParentInventoryTagHelper), target, optional :: jvalue
    ParentInventoryTagHelper_jset_instance = .true.
    if (present(jvalue)) then
      ParentInventoryTagHelper_jcell_instance => jvalue
    else
      ParentInventoryTagHelper_jcell_instance => null()
    end if
  end subroutine

  function ParentInventoryTagHelper_jnew_0() result(this)
    class(ParentInventoryTagHelper), pointer :: this
    allocate(this)
    this%jclass = 'ParentInventoryTagHelper'
  end function

  recursive function ParentInventoryTagHelper_jm_getInstance_0() result(jresult)
    class(ParentInventoryTagHelper), pointer :: jresult
        jresult => ParentInventoryTagHelper_jstatic_instance()
        return
  end function

  recursive subroutine ParentInventoryTagHelper_jm_isValid_2(this, j_tagClass, j_parentTag)
    class(ParentInventoryTagHelper), target :: this
    class(JObject), target, optional :: j_tagClass
    class(Tag), target, optional :: j_parentTag
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. present(j_parentTag))) then
            error stop JR_toString(JR_newJObject('Exception'))
        else if ((.not. ((JR_className(j_parentTag) == 'HelperTag')))) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Must have at least a ')
            jdiscardRef => j_stringBuffer%jm_append_1('tags.HelperTag')
            jdiscardRef => j_stringBuffer%jm_append_1(' as parent')
            jdiscardRef => j_stringBuffer%jm_append_1('and not: ')
            jtemp1 = JR_className(j_parentTag)
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp1)
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end subroutine
end module ParentInventoryTagHelper_m

