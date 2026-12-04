Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367363;
	b=JSD72nl3rb7lU177/qtymNGCBuZ0D514KCedjMBKacdMKL8UNBuRt6xFTy14HiuHTh41
	 3w6/Tcvp609t1hcRWODcryqJUXG64EGbDlqEfdlfiIUsUw6tMrB8yPgTeLATJomPwFRxc
	 3rRXe99YvGgP03gXt7PAAb/2c3gacx+IP6OcuBxNU0PUHvY81hbiQ1EexEgzpd76PdqwL
	 A3AQP3Yzaa3tlPGAZ93upMwrdGlkMjPGp3oLLtQltdcAe9nEg9PgjW/5LSWFzB3uhUJIw
	 ONNVbrSvQ4FK73qz9At+TshjzEkHYvRAnP/8JL9gXWmwP42rdWZcWYCBgZTDGKNJLug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367363;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=09z9Z+PcEXTg7PwrRit8X6ARMntcbZXk/i+Gie4C3Oc=;
	b=CW3UpNRlLlH2u6hQvIondJBufJs5h6P+LBpmxicrT0Uynb6ylsdq+Z1idPbH4wSYmGWl
	 allDAvTl+wCwYJM8VLTrhqREh20L8/PoKjesv2Ye9rAuIhvnQEBFdTKuj3rKqS75swC1L
	 pm1gUg+diTJT/5nhBlhheffDdwGmRMs9Lz/yNM/hlLB1a/EBpBDCLBbJ360LSEZysc4CT
	 OnFX4cLawKJB/7rxr980EfMWXz6NyeyCeqPIrRBlFzgSH2Qff8/ihEjLbmSspEpPiy7Rv
	 rosZCMvTQlh7YGDmMlbF0lBUeN9/ShOMgBKxCF4xD9cHA5e8UC7ugZoh2aknYadeW6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k87Leg0W;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6AD606A32F
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 06:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k87Leg0W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796367362; x=1827903362;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=09z9Z+PcEXTg7PwrRit8X6ARMntcbZXk/i+Gie4C3Oc=;
  b=k87Leg0WEm+h/vrihN7+ef7R+CAUEN0vYiwjDaHq9MDKG06xS5i1jjhm
   hMHYoxwWpDyw2RGTwD+IQKXwaEUWJgCf7N/xl8agYFUEhN/qiH5av7Xip
   1b/1sI5Kui/JON6C78WBAHLyy3qfI1e8+zfHhA2riVCofYnFblSrqpV6C
   L81fKjCMc8ChSUZwdb3Q2DXElHYMa2xaiuvBb/UOVfrdMg/L7XI0u+Dog
   dD+z0HMRy+otOp9Fra+ccDTNeqWZqLRmjbwHBTqddox6Q0743Hc0Z2IxK
   13F0Ykq/B8aixBOPm8ieA/Einvc3gC4dTWFSpeugXRTiR/uuxqtgHTtzO
   g==;
X-CSE-ConnectionGUID: sFZu3/hBThmVDMqu3mH9cw==
X-CSE-MsgGUID: c4y1Pj1ARzuVcaK30R+tCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5354309"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5354309"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:56:01 -0800
X-CSE-ConnectionGUID: gLJJjROlTIWE+thIpH4xvg==
X-CSE-MsgGUID: jYcBHpeJRCWTlv3EEXJHfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15660996"
Received: from blu2-desk.sh.intel.com (HELO [10.239.156.26]) ([10.239.156.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:55:04 -0800
Message-ID: <8f1bb7da-9cca-422c-b046-b053c92ec9c5@linux.intel.com>
Date: Fri, 4 Dec 2026 14:55:01 +0800
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 11/18] iommu/vt-d: Restore IOMMU state and reclaimed
 domain ids
To: Samiullah Khawaja <skhawaja@google.com>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 David Woodhouse <dwmw2@infradead.org>
Cc: Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>,
 Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 David Matlack <dmatlack@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>,
 Ankit Soni <Ankit.Soni@amd.com>, Nicolin Chen <nicolinc@nvidia.com>,
 John Starks <dev@jstarks.net>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-12-skhawaja@google.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261123044949.3610702-12-skhawaja@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/26 12:49, Samiullah Khawaja wrote:
> During boot fetch the preserved state of IOMMU unit and if found then
> restore the state.
> 
> - Reuse the root_table that was preserved in the previous kernel.
> - Reclaim the domain ids of the preserved domains for each preserved
>    devices so these are not acquired by another domain.

The commit message is out of date. This change also forces the iommu on
when preserved state exists, rejects hot-plug of a restored unit and
panics on any restore failure. Please add these changes and the reasons
for them.

Nit: "reclaimed domain ids" in the subject should be "reclaim domain
IDs", and "for each preserved devices" should be "for each preserved
device".

> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> ---
>   drivers/iommu/intel/iommu.c      |  86 ++++++++++++++++---
>   drivers/iommu/intel/iommu.h      |  14 ++++
>   drivers/iommu/intel/liveupdate.c | 139 +++++++++++++++++++++++++++++++
>   3 files changed, 226 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 6c86c155d12b..691bfe34e575 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -987,6 +987,8 @@ static void iommu_disable_translation(struct intel_iommu *iommu)
>   
>   static void release_dmar_iommu(struct intel_iommu *iommu)
>   {
> +	intel_iommu_handle_drhd_restore_failure(iommu);

The name is misleading. This function doesn't handle anything, it just
panics if the iommu has retored state. Perhaps rename it something like
intel_iommu_assert_not_restored()?

> +
>   	/*
>   	 * All iommu domains must have been detached from the devices,
>   	 * hence there should be no domain IDs in use.
> @@ -1452,7 +1454,7 @@ static void intel_iommu_init_qi(struct intel_iommu *iommu)
>    * Returns 0 when the ID is reserved, was already reserved, or cannot be
>    * re-assigned, and a negative errno for a genuine allocation failure.
>    */
> -static int reserve_domain_id(struct intel_iommu *iommu, int did)
> +int reserve_domain_id(struct intel_iommu *iommu, int did)
>   {
>   	int ret;
>   
> @@ -1743,12 +1745,16 @@ static int copy_translation_tables(struct intel_iommu *iommu)
>   
>   static int __init init_dmars(void)
>   {
> +	struct iommu_hw_ser *iommu_ser;
>   	struct dmar_drhd_unit *drhd;
>   	struct intel_iommu *iommu;
>   	int ret;
>   
>   	for_each_iommu(iommu, drhd) {
> +		iommu_ser = iommu_get_restored_state(iommu->reg_phys,
> +						     IOMMU_SER_TYPE_INTEL);

iommu_get_restored_state() is called for the same iommu in five places
in iommu.c. How aobut look it up once here and cache it in struct
intel_iommu, and use the cached value in all the other places?

>   		if (drhd->ignored) {
> +			intel_iommu_handle_drhd_restore_failure(iommu);
>   			iommu_disable_translation(iommu);
>   			continue;
>   		}
> @@ -1766,7 +1772,9 @@ static int __init init_dmars(void)
>   		}
>   
>   		intel_iommu_init_qi(iommu);
> -		init_translation_status(iommu);
> +
> +		if (!iommu_ser)
> +			init_translation_status(iommu);
>   
>   		if (translation_pre_enabled(iommu) && !is_kdump_kernel()) {
>   			iommu_disable_translation(iommu);
> @@ -1775,14 +1783,18 @@ static int __init init_dmars(void)
>   				iommu->name);
>   		}
>   
> -		/*
> -		 * TBD:
> -		 * we could share the same root & context tables
> -		 * among all IOMMU's. Need to Split it later.
> -		 */
> -		ret = iommu_alloc_root_entry(iommu);
> -		if (ret)
> -			goto free_iommu;
> +		if (iommu_ser) {
> +			intel_iommu_liveupdate_restore_root_table(iommu, iommu_ser);

The check that the hardware still matches the preserved state (TES,
RTADDR, SMT) runs here. How about run the sanity checks first, right
after above lookup, so that on a mismatch we panic before changing
anything.

> +		} else {
> +			/*
> +			 * TBD:
> +			 * we could share the same root & context tables
> +			 * among all IOMMU's. Need to Split it later.
> +			 */
> +			ret = iommu_alloc_root_entry(iommu);
> +			if (ret)
> +				goto free_iommu;
> +		}
>   
>   		if (translation_pre_enabled(iommu)) {
>   			pr_info("Translation already enabled - trying to copy translation structures\n");
> @@ -1818,7 +1830,11 @@ static int __init init_dmars(void)
>   	 */
>   	for_each_active_iommu(iommu, drhd) {
>   		iommu_flush_write_buffer(iommu);
> -		iommu_set_root_entry(iommu);
> +
> +		iommu_ser = iommu_get_restored_state(iommu->reg_phys,
> +						     IOMMU_SER_TYPE_INTEL);
> +		if (!iommu_ser)
> +			iommu_set_root_entry(iommu);
>   	}
>   
>   	check_tylersburg_isoch();
> @@ -2247,6 +2263,15 @@ static int intel_iommu_add(struct dmar_drhd_unit *dmaru)
>   	struct intel_iommu *iommu = dmaru->iommu;
>   	int ret;
>   
> +	/*
> +	 * Hot-add of an IOMMU with preserved state is not supported. A
> +	 * preserved IOMMU is restored during boot, so it should never get
> +	 * here.
> +	 */
> +	if (WARN_ON(iommu_get_restored_state(iommu->reg_phys,
> +					     IOMMU_SER_TYPE_INTEL)))
> +		return -EBUSY;
> +
>   	/*
>   	 * Disable translation if already enabled prior to OS handover.
>   	 */
> @@ -2689,6 +2714,33 @@ static __init void tboot_force_iommu(void)
>   	no_iommu = 0;
>   }
>   
> +/*
> + * Devices preserved across a live update keep doing DMA through the preserved
> + * translation tables, so the IOMMUs can't be turned off. Force them on if the
> + * previous kernel preserved any IOMMU state.
> + */
> +static void __init liveupdate_force_iommu(void)
> +{
> +	struct dmar_drhd_unit *drhd;
> +
> +	if (dmar_policy_on())
> +		return;
> +
> +	for_each_drhd_unit(drhd) {
> +		if (!iommu_get_restored_state(drhd->reg_base_addr,
> +					      IOMMU_SER_TYPE_INTEL))
> +			continue;
> +
> +		pr_warn("Forcing Intel-IOMMU to enabled for live update\n");
> +
> +		/* No concurrent access to dmar_policy at this point. */
> +		dmar_policy = DMAR_FORCE_ON;

This skips the precedence rules in dmar_can_force_on(). In particular,
it overrides DMAR_FW_OFF, which no force_on may override. Please add a
DMAR_FORCEON_LIVEUPDATE level to dmar_can_force_on(), document where it
sits in the precedence, and panic if it can't be honored.

> +		no_iommu = 0;
> +		pci_request_acs();

pci_request_acs() here comes too late for devices that have already been
enumerated.

> +		return;
> +	}
> +}
> +
>   int __init intel_iommu_init(void)
>   {
>   	int ret = -ENODEV;
> @@ -2716,6 +2768,8 @@ int __init intel_iommu_init(void)
>   		goto out_free_dmar;
>   	}
>   
> +	liveupdate_force_iommu();
> +
>   	up_write(&dmar_global_lock);
>   
>   	/*
> @@ -2797,7 +2851,8 @@ int __init intel_iommu_init(void)
>   		 * to avoid unnecessary lock order splat.
>   		 */
>   		up_read(&dmar_global_lock);
> -		iommu_device_register(&iommu->iommu, &intel_iommu_ops, NULL);
> +		if (iommu_device_register(&iommu->iommu, &intel_iommu_ops, NULL))
> +			intel_iommu_handle_drhd_restore_failure(iommu);
>   		down_read(&dmar_global_lock);
>   
>   		iommu_pmu_register(iommu);
> @@ -2808,7 +2863,12 @@ int __init intel_iommu_init(void)
>   
>   	/* Finally, we enable the DMA remapping hardware. */
>   	for_each_iommu(iommu, drhd) {
> -		if (!drhd->ignored && !translation_pre_enabled(iommu))
> +		/*
> +		 * The translation of a restored IOMMU was never disabled, so
> +		 * don't touch its GCMD register.
> +		 */
> +		if (!drhd->ignored && !translation_pre_enabled(iommu) &&
> +		    !iommu_get_restored_state(iommu->reg_phys, IOMMU_SER_TYPE_INTEL))
>   			iommu_enable_translation(iommu);
>   
>   		iommu_disable_protect_mem_regions(iommu);

[...]

> diff --git a/drivers/iommu/intel/liveupdate.c b/drivers/iommu/intel/liveupdate.c
> index c0c121bc3ea5..d43947879e78 100644
> --- a/drivers/iommu/intel/liveupdate.c
> +++ b/drivers/iommu/intel/liveupdate.c
> @@ -304,6 +304,145 @@ static int preserve_iommu_context_tables(struct device_domain_info *info)
>   	return 0;
>   }
>   
> +static int restore_context_table(struct intel_iommu *iommu,
> +				 struct iommu_hw_ser *ser,
> +				 u8 bus, u8 devfn, u64 root_val)
> +{
> +	bool present = root_val & 1;
> +
> +	/*
> +	 * The root entries of unpreserved context tables are cleared during
> +	 * shutdown, so the preserved bitmap must match the present bits.
> +	 */
> +	if (is_context_table_preserved(iommu, ser, bus, devfn) != present)
> +		return -EINVAL;
> +
> +	if (present)
> +		iommu_restore_pages(root_val & VTD_PAGE_MASK);
> +
> +	return 0;
> +}
> +
> +static int restore_iommu_context(struct intel_iommu *iommu,
> +				 struct iommu_hw_ser *ser)
> +{
> +	struct root_entry *root;
> +	int ret;
> +	int i;
> +
> +	for (i = 0; i < ROOT_ENTRY_NR; i++) {
> +		root = &iommu->root_entry[i];
> +
> +		ret = restore_context_table(iommu, ser, i, 0, root->lo);
> +		if (ret)
> +			return ret;
> +
> +		if (!sm_supported(iommu))
> +			continue;
> +
> +		ret = restore_context_table(iommu, ser, i, 0x80, root->hi);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int _restore_used_domain_ids(struct iommu_device_ser *ser, void *arg)
> +{
> +	int id = ser->attachment.attachment_id;
> +	struct iommu_hw_ser *iommu_hw_ser;
> +	struct intel_iommu *iommu = arg;
> +
> +	if (WARN_ON(!ser->iommu_phys))
> +		return 0;
> +
> +	iommu_hw_ser = phys_to_virt(ser->iommu_phys);
> +	if (iommu_hw_ser->type != IOMMU_SER_TYPE_INTEL)
> +		return 0;
> +
> +	/* Only allocate domain ID from associated IOMMU HW unit */
> +	if (iommu_hw_ser->intel.phys_addr != iommu->reg_phys)
> +		return 0;
> +
> +	/* An out of range domain ID means the preserved state is corrupt. */
> +	if (id < 0 || id >= iommu->max_domain_id)
> +		return -EINVAL;
> +
> +	return reserve_domain_id(iommu, id);
> +}
> +
> +/**
> + * intel_iommu_liveupdate_restore_root_table() - Restore root table and reclaim domain IDs
> + * @iommu: Target IOMMU
> + * @iommu_ser: Serialized IOMMU hardware state from previous kernel
> + *
> + * Restores the preserved root table and context tables for the IOMMU hardware
> + * instance across Live Update, and reclaims all domain IDs previously allocated
> + * to preserved devices so they are not reused.
> + *
> + * The preserved devices keep doing DMA through the preserved translation
> + * tables, so a failure to restore them is fatal.
> + */
> +void intel_iommu_liveupdate_restore_root_table(struct intel_iommu *iommu,
> +					       struct iommu_hw_ser *iommu_ser)

The name is not accurate because this function also restores the context
tables and reclaims domain IDs.

How about intel_iommu_liveupdate_restore()?

> +{
> +	u64 rtaddr;
> +	u32 gsts;
> +	int ret;
> +
> +	/*
> +	 * The kernel command line might have changed across kexec, e.g.
> +	 * intel_iommu=sm_off, so make sure the preserved tables are in the
> +	 * format this kernel is going to use.
> +	 */
> +	if (iommu_ser->intel.sm_enabled != sm_supported(iommu))
> +		panic("%s: preserved scalable mode %u does not match current %u\n",
> +		      iommu->name, iommu_ser->intel.sm_enabled,
> +		      sm_supported(iommu));
> +
> +	/*
> +	 * The preserved devices are still translated by the hardware, so it
> +	 * must be using the preserved root table.
> +	 */
> +	gsts = readl(iommu->reg + DMAR_GSTS_REG);
> +	rtaddr = readq(iommu->reg + DMAR_RTADDR_REG);
> +	if (!(gsts & DMA_GSTS_TES) ||
> +	    (rtaddr & VTD_PAGE_MASK) != iommu_ser->intel.root_table ||
> +	    !!(rtaddr & DMA_RTADDR_SMT) != !!iommu_ser->intel.sm_enabled)
> +		panic("%s: hardware state does not match preserved state (GSTS 0x%x, RTADDR 0x%llx)\n",
> +		      iommu->name, gsts, rtaddr);
> +
> +	iommu_restore_pages(iommu_ser->intel.root_table);
> +	iommu->root_entry = phys_to_virt(iommu_ser->intel.root_table);
> +
> +	ret = restore_iommu_context(iommu, iommu_ser);
> +	if (ret)
> +		panic("%s: failed to restore preserved context tables\n",
> +		      iommu->name);
> +
> +	ret = iommu_for_each_restored_device(_restore_used_domain_ids, iommu);
> +	if (ret)
> +		panic("%s: failed to reclaim preserved domain IDs: %d\n",
> +		      iommu->name, ret);
> +}
> +
> +/**
> + * intel_iommu_handle_drhd_restore_failure() - Handle DRHD restore failure
> + * @iommu: Target IOMMU
> + */
> +void intel_iommu_handle_drhd_restore_failure(struct intel_iommu *iommu)
> +{
> +	/*
> +	 * The preserved devices keep doing DMA through the preserved
> +	 * translation tables, so a failure to restore and register the IOMMU
> +	 * is fatal.
> +	 */
> +	if (iommu_get_restored_state(iommu->reg_phys, IOMMU_SER_TYPE_INTEL))
> +		panic("%s: failed to restore IOMMU with preserved state\n",
> +		      iommu->name);
> +}
> +
>   /**
>    * intel_iommu_preserve_device() - Intel IOMMU callback to preserve device state
>    * @dev: Target device

Thanks,
baolu
