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
module CategoryPrivateTree_m
  use JR_m
  use CategoryComponent_m
  use CategoryData_m
  use CategoryFactoryInterface_m
  use CategoryInterface_m
  use LogUtil_m
  use CryptFileWriter_m
  use AbFile_m
  use CommonStrings_m
  use Document_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: CategoryPrivateTree
    class(LogUtil), pointer :: f_logUtil => null()
    class(CategoryFactoryInterface), pointer :: f_categoryFactoryInterface => null()
  contains
    procedure :: jm_save_1 => CategoryPrivateTree_jm_save_1
    procedure :: jm_delete_1 => CategoryPrivateTree_jm_delete_1
  end type


contains

  function CategoryPrivateTree_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryPrivateTree), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryPrivateTree)
      jresult => object
    end select
  end function

  recursive function CategoryPrivateTree_jnew_1(j_categoryFactoryInterface) result(this)
    class(CategoryFactoryInterface), target, optional :: j_categoryFactoryInterface
    class(CategoryPrivateTree), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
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
    this%jclass = 'CategoryPrivateTree'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        associate (jstatic_N70900 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70900%jm_contains_1(jtemp1%f_CATEGORY)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, 'CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)')
        end if
        end associate
        this%f_categoryFactoryInterface => j_categoryFactoryInterface
  end function

  recursive subroutine CategoryPrivateTree_jm_save_1(this, j_categoryInterface)
    class(CategoryPrivateTree), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(Document), pointer :: j_document
    class(CryptFileWriter), pointer :: j_cryptFileWriter
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(CategoryComponent), pointer :: jtemp3
    class(CategoryData), pointer :: jtemp4
    class(CategoryData), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N71131 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71131%jm_contains_1(jtemp2%f_SQLLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Saving Category File: ' // j_categoryInterface%jm_getFilePath_0()), this, 'save()')
        end if
        end associate
        jtemp3 => CategoryComponent_jnew_1(j_categoryInterface)
        j_document => jtemp3%jm_toXmlDoc_0()
        jtemp4 => CategoryData_jm_getInstance_0()
        jtemp5 => CategoryData_jm_getInstance_0()
        j_cryptFileWriter => CryptFileWriter_jnew_2(jtemp4%f_UNCRYPTED_EXTENSION, jtemp5%f_ENCRYPTED_EXTENSION)
        call j_cryptFileWriter%jm_write_2(j_categoryInterface%jm_getFilePath_0(), j_document)
        associate (jstatic_N71450 => LogConfigTypes_jstatic_LOGGING())
        jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71450%jm_contains_1(jtemp6%f_SQLLOGGING)) then
            call this%f_logUtil%jm_putF_3('end', this, 'save()')
        end if
        end associate
  end subroutine

  recursive subroutine CategoryPrivateTree_jm_delete_1(this, j_categoryInterface)
    class(CategoryPrivateTree), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(AbFile), pointer :: j_categoryFile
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
        if (j_categoryInterface%jm_isLeaf_0()) then
            j_categoryFile => AbFile_jm_createAbFileFromAbPath_1(j_categoryInterface%jm_getFilePath_0())
            if (j_categoryFile%jm_delete_0()) then
                associate (jstatic_N71825 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N71825%jm_contains_1(jtemp8%f_SQLLOGGING)) then
                    call this%f_logUtil%jm_putF_3(('Removed: ' // j_categoryInterface%jm_getFilePath_0()), this, 'delete(CategoryInterface)')
                end if
                end associate
            end if
        else
            associate (jstatic_N71633 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71633%jm_contains_1(jtemp7%f_SQLLOGGING)) then
                call this%f_logUtil%jm_putF_3('Not a leaf unable to remove', this, 'delete(CategoryInterface)')
            end if
            end associate
        end if
  end subroutine
end module CategoryPrivateTree_m

