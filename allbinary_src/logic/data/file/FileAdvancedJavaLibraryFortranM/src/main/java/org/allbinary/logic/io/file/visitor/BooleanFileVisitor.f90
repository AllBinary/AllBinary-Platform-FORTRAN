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
! package org.allbinary.logic.io.file.visitor
module BooleanFileVisitor_m
  use JR_m
  use PreLogUtil_m
  use AbFile_m
  use VisitorInterface_m
  use CommonStrings_m
  use BasicArrayList_m
  use Boolean_m
  use Any_m
  implicit none

  type, extends(VisitorInterface) :: BooleanFileVisitor
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(BasicArrayList), pointer :: f_filterStringBasicArrayList => null()
  contains
    procedure :: jm_visit_1 => BooleanFileVisitor_jm_visit_1
    procedure :: jm_visit_1b => BooleanFileVisitor_jm_visit_1b
    procedure :: jm_getFilterStringBasicArrayList_0 => BooleanFileVisitor_jm_getFilterStringBasicArrayList_0
    procedure :: jm_setFilterStringBasicArrayList_1 => BooleanFileVisitor_jm_setFilterStringBasicArrayList_1
    procedure :: jm_visit_2 => BooleanFileVisitor_jm_visit_2
  end type


contains

  function BooleanFileVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BooleanFileVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BooleanFileVisitor)
      jresult => object
    end select
  end function

  recursive function BooleanFileVisitor_jnew_1(j_filterStringBasicArrayList) result(this)
    class(BasicArrayList), target, optional :: j_filterStringBasicArrayList
    class(BooleanFileVisitor), pointer :: this
    class(BasicArrayList), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BooleanFileVisitor'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        call this%jm_setFilterStringBasicArrayList_1(j_filterStringBasicArrayList)
        jtemp1 => this%jm_getFilterStringBasicArrayList_0()
        call PreLogUtil_jm_put_3(('Filter BasicArrayList: ' // jtemp1%jm_toString_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
  end function

  recursive function BooleanFileVisitor_jm_visit_1(this, j_anyType) result(jresult)
    class(BooleanFileVisitor), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jresult
        jresult => this%jm_visit_1b(AbFile_jcast(j_anyType))
        return
  end function

  recursive function BooleanFileVisitor_jm_visit_1b(this, j_anyType) result(jresult)
    class(BooleanFileVisitor), target :: this
    class(AbFile), target, optional :: j_anyType
    logical :: jresult
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_size
    character(len=:), allocatable :: j_nextFileFilterString
    integer(4) :: j_index
    class(JObject), pointer :: jtemp2
        j_list => this%jm_getFilterStringBasicArrayList_0()
        j_size = j_list%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_nextFileFilterString = JR_toString(j_list%jm_get_1(j_index))
            jtemp2 => this%jm_visit_2(j_anyType, j_nextFileFilterString)
            if (jtemp2) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function

  recursive function BooleanFileVisitor_jm_getFilterStringBasicArrayList_0(this) result(jresult)
    class(BooleanFileVisitor), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_filterStringBasicArrayList
        return
  end function

  recursive subroutine BooleanFileVisitor_jm_setFilterStringBasicArrayList_1(this, j_filterStringBasicArrayList)
    class(BooleanFileVisitor), target :: this
    class(BasicArrayList), target, optional :: j_filterStringBasicArrayList
        this%f_filterStringBasicArrayList => j_filterStringBasicArrayList
  end subroutine

  recursive function BooleanFileVisitor_jm_visit_2(this, j_file, j_fileNameString) result(jresult)
    class(BooleanFileVisitor), target :: this
    class(AbFile), target, optional :: j_file
    character(len=*), intent(in) :: j_fileNameString
    logical :: jresult
        jresult = .false.
        return
  end function
end module BooleanFileVisitor_m

