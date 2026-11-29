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
! package org.allbinary.game.ai
module ArtificialIntelligenceInterfaceFactoryInterfaceFactory_m
  use JR_m
  use ABHashtable_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicArrayListUtil_m
  use Integer_m
  use BasicAI_m
  use ArtificialIntelligenceInterfaceFactoryInterface_m
  implicit none

  type, extends(JObject) :: ArtificialIntelligenceInterfaceFactoryInterfaceFactory
    class(BasicArrayList), pointer :: f_list => null()
  contains
    procedure :: jm_clear_0 => ArtificialIntelligenceInterfaceFactoryInterfaceFactory_2b91b4e6
    procedure :: jm_getInstanceFromCollection_1 => ArtificialIntelligenceInterfaceFactoryInterfaceFactory_d53f15ed
    procedure :: jm_add_1 => ArtificialIntelligenceInterfaceFactoryInterfaceFactory_jm_add_1
  end type

  class(ArtificialIntelligenceInterfaceFactoryInterfaceFactory), pointer, save :: ArtificialIntelligenceInterfaceFactoryInterfaceFactory_513ebd94 => null()
  logical, save :: ArtificialIntelligenceInterfaceFactoryInterfaceFactory_6f5c8748 = .false.

contains

  function ArtificialIntelligenceInterfaceFactoryInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ArtificialIntelligenceInterfaceFactoryInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ArtificialIntelligenceInterfaceFactoryInterfaceFactory)
      jresult => object
    end select
  end function

  function ArtificialIntelligenceInterfaceFactoryInterfaceFactory_d4742a20() result(jresult)
    class(ArtificialIntelligenceInterfaceFactoryInterfaceFactory), pointer :: jresult
    if (.not. ArtificialIntelligenceInterfaceFactoryInterfaceFactory_6f5c8748) then
      ArtificialIntelligenceInterfaceFactoryInterfaceFactory_6f5c8748 = .true.
      ArtificialIntelligenceInterfaceFactoryInterfaceFactory_513ebd94 => ArtificialIntelligenceInterfaceFactoryInterfaceFactory_jnew_0()
    end if
    jresult => ArtificialIntelligenceInterfaceFactoryInterfaceFactory_513ebd94
  end function

  subroutine ArtificialIntelligenceInterfaceFactoryInterfaceFactory_3ccd8f36(jvalue)
    class(ArtificialIntelligenceInterfaceFactoryInterfaceFactory), target, optional :: jvalue
    ArtificialIntelligenceInterfaceFactoryInterfaceFactory_6f5c8748 = .true.
    if (present(jvalue)) then
      ArtificialIntelligenceInterfaceFactoryInterfaceFactory_513ebd94 => jvalue
    else
      ArtificialIntelligenceInterfaceFactoryInterfaceFactory_513ebd94 => null()
    end if
  end subroutine

  function ArtificialIntelligenceInterfaceFactoryInterfaceFactory_jnew_0() result(this)
    class(ArtificialIntelligenceInterfaceFactoryInterfaceFactory), pointer :: this
    class(BasicArrayListUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'ArtificialIntelligenceInterfaceFactoryInterfaceFactory'
    jtemp1 => BasicArrayListUtil_jm_getInstance_0()
    this%f_list => jtemp1%jm_getImmutableInstance_0()
  end function

  recursive subroutine ArtificialIntelligenceInterfaceFactoryInterfaceFactory_2b91b4e6(this)
    class(ArtificialIntelligenceInterfaceFactoryInterfaceFactory), target :: this
        this%f_list => BasicArrayListD_jnew_0()
  end subroutine

  recursive function ArtificialIntelligenceInterfaceFactoryInterfaceFactory_bf789b24() result(jresult)
    class(ArtificialIntelligenceInterfaceFactoryInterfaceFactory), pointer :: jresult
        jresult => ArtificialIntelligenceInterfaceFactoryInterfaceFactory_d4742a20()
        return
  end function

  recursive function ArtificialIntelligenceInterfaceFactoryInterfaceFactory_d53f15ed(this, j_hashtable) result(jresult)
    class(ArtificialIntelligenceInterfaceFactoryInterfaceFactory), target :: this
    class(ABHashtable), target, optional :: j_hashtable
    class(ArtificialIntelligenceInterfaceFactoryInterface), pointer :: jresult
    integer(4) :: j_typeInteger
    integer(4) :: j_type
    class(ArtificialIntelligenceInterfaceFactoryInterface), pointer :: j_artificialIntelligenceInterfaceFactoryInterface
        j_typeInteger = JR_unboxInt(j_hashtable%jm_get_1(BasicAI_jstatic_ID()))
        j_type = int(j_typeInteger, 4)
        j_artificialIntelligenceInterfaceFactoryInterface => ArtificialIntelligenceInterfaceFactoryInterface_jcast(this%f_list%f_objectArray(((j_type - 1)) + 1)%v)
        jresult => j_artificialIntelligenceInterfaceFactoryInterface
        return
  end function

  recursive subroutine ArtificialIntelligenceInterfaceFactoryInterfaceFactory_jm_add_1(this, j_artificialIntelligenceInterfaceFactoryInterface)
    class(ArtificialIntelligenceInterfaceFactoryInterfaceFactory), target :: this
    class(ArtificialIntelligenceInterfaceFactoryInterface), target, optional :: j_artificialIntelligenceInterfaceFactoryInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_list%jm_add_1(j_artificialIntelligenceInterfaceFactoryInterface)
  end subroutine
end module ArtificialIntelligenceInterfaceFactoryInterfaceFactory_m

