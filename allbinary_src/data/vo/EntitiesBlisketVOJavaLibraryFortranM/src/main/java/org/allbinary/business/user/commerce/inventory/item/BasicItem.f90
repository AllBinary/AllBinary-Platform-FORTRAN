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
! package org.allbinary.business.user.commerce.inventory.item
module BasicItem_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use Money_m
  use MoneyException_m
  use ProductIdGenerator_m
  use StdUtil_m
  use LogUtil_m
  use StringUtil_m
  use StringValidationUtil_m
  use CommonPhoneStrings_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Long_m
  use ItemInterface_m
  use BasicItemData_m
  use Integer_m
  use Long_m
  implicit none

  type, extends(ItemInterface) :: BasicItem
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    character(len=:), allocatable :: f_itemId
    character(len=:), allocatable :: f_number
    character(len=:), allocatable :: f_inBaskets
    character(len=:), allocatable :: f_weight
    character(len=:), allocatable :: f_enabled
    character(len=:), allocatable :: f_newOrUsed
    character(len=:), allocatable :: f_summary
    character(len=:), allocatable :: f_distributor
    character(len=:), allocatable :: f_idUsedByDistributor
    character(len=:), allocatable :: f_producedBy
    character(len=:), allocatable :: f_productionDate
    character(len=:), allocatable :: f_startProductionDate
    character(len=:), allocatable :: f_description
    character(len=:), allocatable :: f_keywords
    character(len=:), allocatable :: f_category
    character(len=:), allocatable :: f_type
    character(len=:), allocatable :: f_smallImage
    character(len=:), allocatable :: f_mediumImage
    character(len=:), allocatable :: f_largeImage
    class(Money), pointer :: f_price => null()
    character(len=:), allocatable :: f_comment
    character(len=:), allocatable :: f_customs
    character(len=:), allocatable :: f_downloads
    character(len=:), allocatable :: f_groups
    character(len=:), allocatable :: f_options
    character(len=:), allocatable :: f_permissions
    character(len=:), allocatable :: f_specials
    logical :: f_downloadable = .false.
    character(len=:), allocatable :: f_timeEntered
    character(len=:), allocatable :: f_lastModified
  contains
    procedure :: jm_setId_1 => BasicItem_jm_setId_1
    procedure :: jm_setNumber_1 => BasicItem_jm_setNumber_1
    procedure :: jm_setInBaskets_1 => BasicItem_jm_setInBaskets_1
    procedure :: jm_setWeight_1 => BasicItem_jm_setWeight_1
    procedure :: jm_setNewOrUsed_1 => BasicItem_jm_setNewOrUsed_1
    procedure :: jm_setSummary_1 => BasicItem_jm_setSummary_1
    procedure :: jm_setDistributor_1 => BasicItem_jm_setDistributor_1
    procedure :: jm_setIdUsedByDistributor_1 => BasicItem_jm_setIdUsedByDistributor_1
    procedure :: jm_setProducedBy_1 => BasicItem_jm_setProducedBy_1
    procedure :: jm_setProductionDate_1 => BasicItem_jm_setProductionDate_1
    procedure :: jm_setStartProductionDate_1 => BasicItem_jm_setStartProductionDate_1
    procedure :: jm_setDescription_1 => BasicItem_jm_setDescription_1
    procedure :: jm_setKeywords_1 => BasicItem_jm_setKeywords_1
    procedure :: jm_setCategory_1 => BasicItem_jm_setCategory_1
    procedure :: jm_setType_1 => BasicItem_jm_setType_1
    procedure :: jm_setSmallImage_1 => BasicItem_jm_setSmallImage_1
    procedure :: jm_setMediumImage_1 => BasicItem_jm_setMediumImage_1
    procedure :: jm_setLargeImage_1 => BasicItem_jm_setLargeImage_1
    procedure :: jm_setTimeEntered_1 => BasicItem_jm_setTimeEntered_1
    procedure :: jm_setLastModified_1 => BasicItem_jm_setLastModified_1
    procedure :: jm_setPrice_1 => BasicItem_jm_setPrice_1
    procedure :: jm_setComment_1 => BasicItem_jm_setComment_1
    procedure :: jm_setCustoms_1 => BasicItem_jm_setCustoms_1
    procedure :: jm_setDownloads_1 => BasicItem_jm_setDownloads_1
    procedure :: jm_setGroups_1 => BasicItem_jm_setGroups_1
    procedure :: jm_setOptions_1 => BasicItem_jm_setOptions_1
    procedure :: jm_setPermissions_1 => BasicItem_jm_setPermissions_1
    procedure :: jm_setSpecials_1 => BasicItem_jm_setSpecials_1
    procedure :: jm_setEnabled_1 => BasicItem_jm_setEnabled_1
    procedure :: jm_getId_0 => BasicItem_jm_getId_0
    procedure :: jm_getNumber_0 => BasicItem_jm_getNumber_0
    procedure :: jm_getInBaskets_0 => BasicItem_jm_getInBaskets_0
    procedure :: jm_getWeight_0 => BasicItem_jm_getWeight_0
    procedure :: jm_getNewOrUsed_0 => BasicItem_jm_getNewOrUsed_0
    procedure :: jm_getSummary_0 => BasicItem_jm_getSummary_0
    procedure :: jm_getDistributor_0 => BasicItem_jm_getDistributor_0
    procedure :: jm_getIdUsedByDistributor_0 => BasicItem_jm_getIdUsedByDistributor_0
    procedure :: jm_getProducedBy_0 => BasicItem_jm_getProducedBy_0
    procedure :: jm_getProductionDate_0 => BasicItem_jm_getProductionDate_0
    procedure :: jm_getStartProductionDate_0 => BasicItem_jm_getStartProductionDate_0
    procedure :: jm_getDescription_0 => BasicItem_jm_getDescription_0
    procedure :: jm_getKeywords_0 => BasicItem_jm_getKeywords_0
    procedure :: jm_getCategory_0 => BasicItem_jm_getCategory_0
    procedure :: jm_getType_0 => BasicItem_jm_getType_0
    procedure :: jm_getSmallImage_0 => BasicItem_jm_getSmallImage_0
    procedure :: jm_getMediumImage_0 => BasicItem_jm_getMediumImage_0
    procedure :: jm_getLargeImage_0 => BasicItem_jm_getLargeImage_0
    procedure :: jm_getTimeEntered_0 => BasicItem_jm_getTimeEntered_0
    procedure :: jm_getLastModified_0 => BasicItem_jm_getLastModified_0
    procedure :: jm_getPrice_0 => BasicItem_jm_getPrice_0
    procedure :: jm_getComment_0 => BasicItem_jm_getComment_0
    procedure :: jm_getCustoms_0 => BasicItem_jm_getCustoms_0
    procedure :: jm_getDownloads_0 => BasicItem_jm_getDownloads_0
    procedure :: jm_getGroups_0 => BasicItem_jm_getGroups_0
    procedure :: jm_getOptions_0 => BasicItem_jm_getOptions_0
    procedure :: jm_getPermissions_0 => BasicItem_jm_getPermissions_0
    procedure :: jm_getSpecials_0 => BasicItem_jm_getSpecials_0
    procedure :: jm_setDownloadable_1 => BasicItem_jm_setDownloadable_1
    procedure :: jm_isDownloadable_0 => BasicItem_jm_isDownloadable_0
    procedure :: jm_getEnabled_0 => BasicItem_jm_getEnabled_0
    procedure :: jm_getTotal_0 => BasicItem_jm_getTotal_0
    procedure :: jm_toHashMap_0 => BasicItem_jm_toHashMap_0
    procedure :: jm_toVector_0 => BasicItem_jm_toVector_0
    procedure :: jm_getKey_0 => BasicItem_jm_getKey_0
  end type


contains

  function BasicItem_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicItem), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicItem)
      jresult => object
    end select
  end function

  recursive function BasicItem_jnew_1(j_itemHashMap) result(this)
    class(HashMap), target, optional :: j_itemHashMap
    class(BasicItem), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
    class(EntryData), pointer :: jtemp3
    class(EntryData), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicItem'
    this%f_itemId = ''
    this%f_number = ''
    this%f_inBaskets = ''
    this%f_weight = ''
    this%f_enabled = ''
    this%f_newOrUsed = ''
    this%f_summary = ''
    this%f_distributor = ''
    this%f_idUsedByDistributor = ''
    this%f_producedBy = ''
    this%f_productionDate = ''
    this%f_startProductionDate = ''
    this%f_description = ''
    this%f_keywords = ''
    this%f_category = ''
    this%f_type = ''
    this%f_smallImage = ''
    this%f_mediumImage = ''
    this%f_largeImage = ''
    this%f_comment = ''
    this%f_customs = ''
    this%f_downloads = ''
    this%f_groups = ''
    this%f_options = ''
    this%f_permissions = ''
    this%f_specials = ''
    this%f_timeEntered = ''
    this%f_lastModified = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        associate (jstatic_N74381 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74381%jm_contains_1(jtemp1%f_PRODUCTSEARCHLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'Constructor(HashMap)')
        end if
        end associate
        this%f_itemId = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_ID))
        this%f_number = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_NUMBER))
        this%f_inBaskets = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_INBASKETS))
        this%f_weight = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_WEIGHT))
        jtemp2 => EntryData_jm_getInstance_0()
        this%f_enabled = JR_toString(j_itemHashMap%jm_get_1(jtemp2%f_ENABLE))
        this%f_newOrUsed = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_NEWORUSED))
        this%f_summary = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_SUMMARY))
        this%f_distributor = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_DISTRIBUTOR))
        this%f_idUsedByDistributor = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_IDUSEDBYDISTRIBUTOR))
        this%f_producedBy = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_PRODUCEDBY))
        this%f_productionDate = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_PRODUCTIONDATE))
        this%f_startProductionDate = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_STARTPRODUCTIONDATE))
        this%f_description = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_DESCRIPTION))
        this%f_keywords = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_KEYWORDS))
        this%f_category = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_CATEGORY))
        this%f_type = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_TYPE))
        this%f_smallImage = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_SMALLIMAGE))
        this%f_mediumImage = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_MEDIUMIMAGE))
        this%f_largeImage = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_LARGEIMAGE))
        jtemp3 => EntryData_jm_getInstance_0()
        this%f_timeEntered = JR_toString(j_itemHashMap%jm_get_1(jtemp3%f_TIMECREATED))
        jtemp4 => EntryData_jm_getInstance_0()
        this%f_lastModified = JR_toString(j_itemHashMap%jm_get_1(jtemp4%f_LASTMODIFIED))
        this%f_price => Money_jnew_1(JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_PRICE)))
        this%f_comment = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_COMMENT))
        this%f_customs = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_CUSTOMS))
        call this%jm_setDownloads_1(JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_DOWNLOADS)))
        this%f_groups = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_GROUPS))
        this%f_options = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_OPTIONS))
        this%f_permissions = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_PERMISSIONS))
        this%f_specials = JR_toString(j_itemHashMap%jm_get_1(this%f_basicItemData%f_SPECIALS))
  end function

  recursive function BasicItem_jnew_0() result(this)
    class(BasicItem), pointer :: this
    character(len=:), allocatable :: j_EMPTY
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(StringUtil), pointer :: jtemp6
    class(ProductIdGenerator), pointer :: jtemp7
    class(CommonPhoneStrings), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicItem'
    this%f_itemId = ''
    this%f_number = ''
    this%f_inBaskets = ''
    this%f_weight = ''
    this%f_enabled = ''
    this%f_newOrUsed = ''
    this%f_summary = ''
    this%f_distributor = ''
    this%f_idUsedByDistributor = ''
    this%f_producedBy = ''
    this%f_productionDate = ''
    this%f_startProductionDate = ''
    this%f_description = ''
    this%f_keywords = ''
    this%f_category = ''
    this%f_type = ''
    this%f_smallImage = ''
    this%f_mediumImage = ''
    this%f_largeImage = ''
    this%f_comment = ''
    this%f_customs = ''
    this%f_downloads = ''
    this%f_groups = ''
    this%f_options = ''
    this%f_permissions = ''
    this%f_specials = ''
    this%f_timeEntered = ''
    this%f_lastModified = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        associate (jstatic_N76532 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N76532%jm_contains_1(jtemp5%f_PRODUCTSEARCHLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        jtemp6 => StringUtil_jm_getInstance_0()
        j_EMPTY = jtemp6%f_EMPTY_STRING
        jtemp7 => ProductIdGenerator_jnew_0()
        this%f_itemId = jtemp7%jm_getNext_0()
        jtemp8 => CommonPhoneStrings_jm_getInstance_0()
        this%f_number = jtemp8%f_ZERO
        this%f_inBaskets = j_EMPTY
        this%f_weight = j_EMPTY
        this%f_enabled = j_EMPTY
        this%f_newOrUsed = j_EMPTY
        this%f_summary = j_EMPTY
        this%f_distributor = j_EMPTY
        this%f_idUsedByDistributor = j_EMPTY
        this%f_producedBy = j_EMPTY
        this%f_productionDate = j_EMPTY
        this%f_startProductionDate = j_EMPTY
        this%f_description = j_EMPTY
        this%f_keywords = j_EMPTY
        this%f_category = j_EMPTY
        this%f_type = j_EMPTY
        this%f_smallImage = j_EMPTY
        this%f_mediumImage = j_EMPTY
        this%f_largeImage = j_EMPTY
        this%f_timeEntered = j_EMPTY
        this%f_lastModified = j_EMPTY
        this%f_price => Money_jnew_0()
        this%f_comment = j_EMPTY
        this%f_customs = j_EMPTY
        call this%jm_setDownloads_1(j_EMPTY)
        this%f_groups = j_EMPTY
        this%f_options = j_EMPTY
        this%f_permissions = j_EMPTY
        this%f_specials = j_EMPTY
  end function

  recursive subroutine BasicItem_jm_setId_1(this, j_itemId)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_itemId
        this%f_itemId = j_itemId
  end subroutine

  recursive subroutine BasicItem_jm_setNumber_1(this, j_number)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_number
        this%f_number = j_number
  end subroutine

  recursive subroutine BasicItem_jm_setInBaskets_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_inBaskets = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setWeight_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_weight = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setNewOrUsed_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_newOrUsed = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setSummary_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_summary = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setDistributor_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_distributor = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setIdUsedByDistributor_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_idUsedByDistributor = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setProducedBy_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_producedBy = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setProductionDate_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_productionDate = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setStartProductionDate_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_startProductionDate = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setDescription_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_description = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setKeywords_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_keywords = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setCategory_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_category = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setType_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_type = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setSmallImage_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_smallImage = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setMediumImage_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_mediumImage = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setLargeImage_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_largeImage = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setTimeEntered_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_timeEntered = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setLastModified_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_lastModified = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setPrice_1(this, j_value)
    class(BasicItem), target :: this
    class(Money), target, optional :: j_value
        this%f_price => j_value
  end subroutine

  recursive subroutine BasicItem_jm_setComment_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_comment = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setCustoms_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_customs = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setDownloads_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
    integer(4) :: j_downloadInteger
    class(StringValidationUtil), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_downloads = j_value
        jtemp9 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp9%jm_isEmpty_1(this%f_downloads))) then
            j_downloadInteger = Integer_jm_parseInt_1(this%f_downloads)
            if ((int(j_downloadInteger, 4) /= 0)) then
                call this%jm_setDownloadable_1(.true.)
            end if
        end if
  end subroutine

  recursive subroutine BasicItem_jm_setGroups_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_groups = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setOptions_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_options = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setPermissions_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_permissions = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setSpecials_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_specials = j_value
  end subroutine

  recursive subroutine BasicItem_jm_setEnabled_1(this, j_value)
    class(BasicItem), target :: this
    character(len=*), intent(in) :: j_value
        this%f_enabled = j_value
  end subroutine

  recursive function BasicItem_jm_getId_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_itemId
        return
  end function

  recursive function BasicItem_jm_getNumber_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_number
        return
  end function

  recursive function BasicItem_jm_getInBaskets_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_inBaskets
        return
  end function

  recursive function BasicItem_jm_getWeight_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_weight
        return
  end function

  recursive function BasicItem_jm_getNewOrUsed_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_newOrUsed
        return
  end function

  recursive function BasicItem_jm_getSummary_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_summary
        return
  end function

  recursive function BasicItem_jm_getDistributor_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_distributor
        return
  end function

  recursive function BasicItem_jm_getIdUsedByDistributor_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_idUsedByDistributor
        return
  end function

  recursive function BasicItem_jm_getProducedBy_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_producedBy
        return
  end function

  recursive function BasicItem_jm_getProductionDate_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_productionDate
        return
  end function

  recursive function BasicItem_jm_getStartProductionDate_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_startProductionDate
        return
  end function

  recursive function BasicItem_jm_getDescription_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_description
        return
  end function

  recursive function BasicItem_jm_getKeywords_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_keywords
        return
  end function

  recursive function BasicItem_jm_getCategory_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_category
        return
  end function

  recursive function BasicItem_jm_getType_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_type
        return
  end function

  recursive function BasicItem_jm_getSmallImage_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_smallImage
        return
  end function

  recursive function BasicItem_jm_getMediumImage_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_mediumImage
        return
  end function

  recursive function BasicItem_jm_getLargeImage_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_largeImage
        return
  end function

  recursive function BasicItem_jm_getTimeEntered_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_timeEntered
        return
  end function

  recursive function BasicItem_jm_getLastModified_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_lastModified
        return
  end function

  recursive function BasicItem_jm_getPrice_0(this) result(jresult)
    class(BasicItem), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_price
        return
  end function

  recursive function BasicItem_jm_getComment_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_comment
        return
  end function

  recursive function BasicItem_jm_getCustoms_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_customs
        return
  end function

  recursive function BasicItem_jm_getDownloads_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_downloads
        return
  end function

  recursive function BasicItem_jm_getGroups_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_groups
        return
  end function

  recursive function BasicItem_jm_getOptions_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_options
        return
  end function

  recursive function BasicItem_jm_getPermissions_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_permissions
        return
  end function

  recursive function BasicItem_jm_getSpecials_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_specials
        return
  end function

  recursive subroutine BasicItem_jm_setDownloadable_1(this, j_downloadable)
    class(BasicItem), target :: this
    logical, value :: j_downloadable
        this%f_downloadable = j_downloadable
  end subroutine

  recursive function BasicItem_jm_isDownloadable_0(this) result(jresult)
    class(BasicItem), target :: this
    logical :: jresult
        jresult = this%f_downloadable
        return
  end function

  recursive function BasicItem_jm_getEnabled_0(this) result(jresult)
    class(BasicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_enabled
        return
  end function

  recursive function BasicItem_jm_getTotal_0(this) result(jresult)
    class(BasicItem), target :: this
    class(Money), pointer :: jresult
    class(Money), pointer :: j_itemTotal
    integer(4) :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_itemTotal => Money_jnew_1(this%f_price)
        jtemp10 = this%f_number
        call j_itemTotal%jm_multiply_1(jtemp10%jm_intValue_0())
        jresult => j_itemTotal
        return
  end function

  recursive function BasicItem_jm_toHashMap_0(this) result(jresult)
    class(BasicItem), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(StdUtil), pointer :: jtemp12
    class(EntryData), pointer :: jtemp13
    integer(8) :: jtemp14
    class(EntryData), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N81444 => LogConfigTypes_jstatic_LOGGING())
        jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N81444%jm_contains_1(jtemp11%f_PRODUCTSEARCHLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'toHashMap')
        end if
        end associate
        jtemp12 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp12%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_ID, this%f_itemId)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_NUMBER, this%f_number)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_INBASKETS, this%f_inBaskets)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_WEIGHT, this%f_weight)
        jtemp13 => EntryData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp13%f_ENABLE, this%f_enabled)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_NEWORUSED, this%f_newOrUsed)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_SUMMARY, this%f_summary)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_DISTRIBUTOR, this%f_distributor)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_IDUSEDBYDISTRIBUTOR, this%f_idUsedByDistributor)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_PRODUCEDBY, this%f_producedBy)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_PRODUCTIONDATE, this%f_productionDate)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_STARTPRODUCTIONDATE, this%f_startProductionDate)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_DESCRIPTION, this%f_description)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_KEYWORDS, this%f_keywords)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_CATEGORY, this%f_category)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_TYPE, this%f_type)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_SMALLIMAGE, this%f_smallImage)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_MEDIUMIMAGE, this%f_mediumImage)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_LARGEIMAGE, this%f_largeImage)
        j_calendar => Calendar_jm_getInstance_0()
        jtemp14 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp14%jm_toString_0()
        jtemp15 => EntryData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp15%f_LASTMODIFIED, j_time)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_PRICE, this%f_price%jm_toString_0())
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_COMMENT, this%f_comment)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_CUSTOMS, this%f_customs)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_DOWNLOADS, this%jm_getDownloads_0())
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_GROUPS, this%f_groups)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_OPTIONS, this%f_options)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_PERMISSIONS, this%f_permissions)
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_SPECIALS, this%f_specials)
        jresult => j_hashMap
        return
  end function

  recursive function BasicItem_jm_toVector_0(this) result(jresult)
    class(BasicItem), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_values
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(LogConfigTypeFactory), pointer :: jtemp16
    integer(8) :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N83193 => LogConfigTypes_jstatic_LOGGING())
        jtemp16 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N83193%jm_contains_1(jtemp16%f_PRODUCTSEARCHLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'toVector')
        end if
        end associate
        j_values => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_itemId))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_number))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_inBaskets))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_weight))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_enabled))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_newOrUsed))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_summary))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_distributor))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_idUsedByDistributor))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_producedBy))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_productionDate))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_startProductionDate))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_description))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_keywords))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_category))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_type))
        jdiscardBoolean = j_values%jm_add_1(this%jm_getSmallImage_0())
        jdiscardBoolean = j_values%jm_add_1(this%jm_getMediumImage_0())
        jdiscardBoolean = j_values%jm_add_1(this%jm_getLargeImage_0())
        j_calendar => Calendar_jm_getInstance_0()
        jtemp17 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp17%jm_toString_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_price%jm_toString_0()))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_comment))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_customs))
        jdiscardBoolean = j_values%jm_add_1(this%jm_getDownloads_0())
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_groups))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_options))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_permissions))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_specials))
        jresult => j_values
        return
  end function

  recursive function BasicItem_jm_getKey_0(this) result(jresult)
    class(BasicItem), target :: this
    class(JObject), pointer :: jresult
        jresult => this%jm_getId_0()
        return
  end function
end module BasicItem_m

