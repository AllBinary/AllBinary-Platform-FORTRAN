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
! package org.allbinary.data.tree.category
module CategoryModifierTree_m
  use JR_m
  use CategoryFactoryInterface_m
  use CategoryInterface_m
  use LogUtil_m
  use Directory_m
  use AbPath_m
  use StringUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CategoryPrivateTree_m
  use CategoryModifierTreeInterface_m
  use Boolean_m
  implicit none

  type, extends(CategoryPrivateTree) :: CategoryModifierTree
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(Directory), pointer :: f_directory => null()
  contains
    procedure :: jm_insert_2 => CategoryModifierTree_jm_insert_2
    procedure :: jm_delete_2 => CategoryModifierTree_jm_delete_2
  end type

  ! CategoryModifierTree used as a CategoryModifierTreeInterface
  type, extends(CategoryModifierTreeInterface) :: CategoryModifierTree_jas_CategoryModifierTreeInterface
    class(CategoryModifierTree), pointer :: jtarget => null()
  contains
    procedure :: jm_insert_2 => CategoryModifierTree_jas_CategoryModifierTreeInterface_06f9f5c0
    procedure :: jm_delete_2 => CategoryModifierTree_jas_CategoryModifierTreeInterface_178ac432
  end type


contains

  function CategoryModifierTree_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryModifierTree), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryModifierTree)
      jresult => object
    class is (CategoryModifierTree_jas_CategoryModifierTreeInterface)
      jresult => object%jtarget
    end select
  end function

  function CategoryModifierTree_jas_CategoryModifierTreeInterface_jnew(object) result(jresult)
    class(CategoryModifierTree), target :: object
    class(CategoryModifierTree_jas_CategoryModifierTreeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CategoryModifierTree'
    jresult%jtarget => object
  end function

  recursive subroutine CategoryModifierTree_jas_CategoryModifierTreeInterface_06f9f5c0(this, j_parentCategoryInterface, j_newChildCategoryInterface)
    class(CategoryModifierTree_jas_CategoryModifierTreeInterface), target :: this
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(CategoryInterface), target, optional :: j_newChildCategoryInterface
    call this%jtarget%jm_insert_2(j_parentCategoryInterface, j_newChildCategoryInterface)
  end subroutine

  recursive subroutine CategoryModifierTree_jas_CategoryModifierTreeInterface_178ac432(this, j_parentCategoryInterface, j_newChildCategoryInterface)
    class(CategoryModifierTree_jas_CategoryModifierTreeInterface), target :: this
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(CategoryInterface), target, optional :: j_newChildCategoryInterface
    call this%jtarget%jm_delete_2(j_parentCategoryInterface, j_newChildCategoryInterface)
  end subroutine

  recursive function CategoryModifierTree_jnew_1(j_categoryFactoryInterface) result(this)
    class(CategoryFactoryInterface), target, optional :: j_categoryFactoryInterface
    class(CategoryModifierTree), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CategoryModifierTree'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_directory => Directory_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N69634 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69634%jm_contains_1(jtemp1%f_CATEGORY)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)')
        end if
        end associate
  end function

  recursive subroutine CategoryModifierTree_jm_insert_2(this, j_parentCategoryInterface, j_newChildCategoryInterface)
    class(CategoryModifierTree), target :: this
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(CategoryInterface), target, optional :: j_newChildCategoryInterface
    class(AbPath), pointer :: j_directoryToBeCreatedAbPath
    class(LogConfigTypeFactory), pointer :: jtemp2
    logical :: jtemp3
    class(AbPath), pointer :: jtemp4
    class(AbPath), pointer :: jtemp5
    class(StringUtil), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N69798 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69798%jm_contains_1(jtemp2%f_CATEGORY)) then
                call this%f_logUtil%jm_putF_3('Inserting', this, 'insert()')
            end if
            end associate
            jtemp3 = j_parentCategoryInterface%jm_isValid_0()
            if (jtemp3) then
                jdiscardBoolean = j_parentCategoryInterface%jm_addChild_1(j_newChildCategoryInterface)
                jtemp4 => j_newChildCategoryInterface%jm_getRootFilePath_0()
                jtemp5 => j_newChildCategoryInterface%jm_getPath_0()
                jtemp6 => StringUtil_jm_getInstance_0()
                j_directoryToBeCreatedAbPath => AbPath_jnew_2((jtemp4%jm_toString_0() // jtemp5%jm_toString_0()), jtemp6%f_EMPTY_STRING)
                jdiscardBoolean = this%f_directory%jm_create_1(j_directoryToBeCreatedAbPath)
                associate (jstatic_N70140 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N70140%jm_contains_1(jtemp7%f_CATEGORY)) then
                    call this%f_logUtil%jm_putF_3('Saving', this, 'insert()')
                end if
                end associate
                call this%jm_save_1(j_parentCategoryInterface)
                call this%jm_save_1(j_newChildCategoryInterface)
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
  end subroutine

  recursive subroutine CategoryModifierTree_jm_delete_2(this, j_parentCategoryInterface, j_existingChildCategoryInterface)
    class(CategoryModifierTree), target :: this
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(CategoryInterface), target, optional :: j_existingChildCategoryInterface
    class(AbPath), pointer :: j_directoryToBeDeletedAbPath
    logical :: jtemp9
    class(AbPath), pointer :: jtemp10
    class(AbPath), pointer :: jtemp11
    class(StringUtil), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp9 = j_parentCategoryInterface%jm_isValid_0()
            if (jtemp9) then
                jdiscardBoolean = j_parentCategoryInterface%jm_addChild_1(j_existingChildCategoryInterface)
                jtemp10 => j_existingChildCategoryInterface%jm_getRootFilePath_0()
                jtemp11 => j_existingChildCategoryInterface%jm_getPath_0()
                jtemp12 => StringUtil_jm_getInstance_0()
                j_directoryToBeDeletedAbPath => AbPath_jnew_2((jtemp10%jm_toString_0() // jtemp11%jm_toString_0()), jtemp12%f_EMPTY_STRING)
                call this%jm_delete_1(j_existingChildCategoryInterface)
                jdiscardBoolean = j_parentCategoryInterface%jm_removeChild_1(j_existingChildCategoryInterface)
                call this%jm_save_1(j_parentCategoryInterface)
                call this%f_directory%jm_remove_1(j_directoryToBeDeletedAbPath)
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
  end subroutine
end module CategoryModifierTree_m

