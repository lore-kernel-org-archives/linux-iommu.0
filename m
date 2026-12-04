Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369607;
	b=lvabcgyOQcKixO7lbFsFasXL/43Hq3gn0rZrvI2JoMQm5NwAfRnww6jpgUpCxs+3XSTK
	 NJXFMms+pDUiyh8D5WPM8aoqSmK+Zpzisvj0lspqeOeyLBJBGmXmX/i1V9nKLf3TBUkaN
	 299TFxLfblqu1asbwxPjQHFa8cPdM6DFv8dZ13tw6Aqlqdf0D6d1NLZLlg6icugHxjvqn
	 MaifL5TC6NuIRh/3hT009sD9uZ8SWJOQDxj7xCUaMMPZ4LC7lkUK2/EL56vMWg1LyPZgW
	 mxMfhRJuKK11qS66yT62Bb/dSIA6JWlrbMKNzSzleF5ao+iEciLCl+HKefN1h1xhQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369607;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VYsm+3SvCezoE4tqN0Vq+GAZfuf6hGmnlWq1UyEkrug=;
	b=n1Wd3Jf3G3P15PL8PYfsAwIFmGMJOzyYsghXWMlwj3Jby1AeC/WhKWP16rvbzWR8XZmc
	 PxgYv/zR6o5gftAsZ1HO4yd1BOcRhR/Ouz+YyAaP0v6NTBSeZz01P0P61zTykr/Zi2GNy
	 361+YWLvN2FSZUOQnHB+edFVgkU7vj9qOYbTHuAUsuaDmUmTBvV/GVsPLe/fSn1Ctek5L
	 /ggfz5HO5yuoYPDUmWxza288nUvBylF3CRsiaTKJ2bgiP7OexS6/R4aJJ7VjRxD026LJy
	 16SVSb2P3DoZgWlxnNikhvy+UrCDgJcmO1BcCOA1DkZ1ie4QmlM8xhoRePtS+OsBqvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="eWh5cd/L";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A21606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 07:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eWh5cd/L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796369606; x=1827905606;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=VYsm+3SvCezoE4tqN0Vq+GAZfuf6hGmnlWq1UyEkrug=;
  b=eWh5cd/LHHDZ0BQhSJWPdQ9E6caV2ZTCLFs10lwkfO9LBRHMhi594qP3
   rh7Y7AOBvSnC1ouRNac7baSzFyIw2BR8jFo9DvevN3/YGVyrQrZH0D8p4
   bg2CZ51hTylqJ1lPkJOmJBJWUBFFwW5LONHF38HLYV5QVRB3biscS8DA6
   dO2cm4f2W/dOE7Yo2M3ZwV3ly4QZ8KsibTpk64Y0ER7J4/os0wkufELev
   tLAlm4CLgfB0B7fqAIDeZ/e35aYWqhIbVijM7fyLC9XYfZX5fpP0HaybT
   3QOpJO5NfizW5hJKUivOEYlKQBAfOZU+qJJYWZwqirW7SqXNViT502VCb
   w==;
X-CSE-ConnectionGUID: tBpVlz75SdS1Pme4f1Lh+g==
X-CSE-MsgGUID: nyVofCmgRua9yFSNkS/+oQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5207048"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5207048"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 23:33:25 -0800
X-CSE-ConnectionGUID: cxd73/kNRYGb5JvtYeGCtQ==
X-CSE-MsgGUID: zKOKLsWkSFacyiEYg/d0GQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14272760"
Received: from blu2-desk.sh.intel.com (HELO [10.239.156.26]) ([10.239.156.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 23:33:20 -0800
Message-ID: <7465e210-295a-431e-8621-9a93b22c0a24@linux.intel.com>
Date: Fri, 4 Dec 2026 15:33:17 +0800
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
Subject: Re: [PATCH v8 14/18] iommu/vt-d: Handle reattach of the restored
 domain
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
 <20261123044949.3610702-15-skhawaja@google.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261123044949.3610702-15-skhawaja@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/26 12:49, Samiullah Khawaja wrote:
> Reattach the restored domain to the preserved device using restored
> domain ID. While reattaching do not setup the context and PASID entries
> as those are preserved during liveupdate.
> 
> Note that in this phase nothing clears IOMMU_SER_FLAG_INCOMING of the
> restored domain or the restored state of the device, so the restored
> domain cannot be replaced yet. Replacing it is left to a later phase.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> ---
>   drivers/iommu/intel/iommu.c      |  36 ++++++-
>   drivers/iommu/intel/iommu.h      |  20 ++++
>   drivers/iommu/intel/liveupdate.c | 170 +++++++++++++++++++++++++++++++
>   3 files changed, 224 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index a487b6ca0415..3b31d0962e33 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -3174,6 +3174,25 @@ intel_iommu_domain_alloc_second_stage(struct device *dev,
>   	return &dmar_domain->domain;
>   }
>   
> +/*
> + * A restored device translates through the preserved page table, so use the
> + * stage of its preserved RID_PASID entry. The stage allocators reject flags
> + * that the stage doesn't support.
> + */
> +static struct iommu_domain *
> +intel_iommu_domain_alloc_restored(struct device *dev, struct intel_iommu *iommu,
> +				  u32 flags)
> +{
> +	switch (intel_iommu_restored_pgtt(dev)) {
> +	case PASID_ENTRY_PGTT_FL_ONLY:
> +		return intel_iommu_domain_alloc_first_stage(dev, iommu, flags);
> +	case PASID_ENTRY_PGTT_SL_ONLY:
> +		return intel_iommu_domain_alloc_second_stage(dev, iommu, flags);
> +	default:
> +		return ERR_PTR(-EINVAL);
> +	}
> +}
> +
>   static struct iommu_domain *
>   intel_iommu_domain_alloc_paging_flags(struct device *dev, u32 flags,
>   				      const struct iommu_user_data *user_data)
> @@ -3185,6 +3204,9 @@ intel_iommu_domain_alloc_paging_flags(struct device *dev, u32 flags,
>   	if (user_data)
>   		return ERR_PTR(-EOPNOTSUPP);
>   
> +	if (dev_iommu_restored_state(dev))
> +		return intel_iommu_domain_alloc_restored(dev, iommu, flags);

Hmm, this check is based on the device's state, not on the caller's
intent. Could the restore path in iommu core tell the driver explicitly
(through a @flags bit) that it is allocating the restored domain? Add a
attribute for this domain, ...

> +
>   	/* Prefer first stage if possible by default. */
>   	domain = intel_iommu_domain_alloc_first_stage(dev, iommu, flags);
>   	if (domain != ERR_PTR(-EOPNOTSUPP))
> @@ -3325,6 +3347,9 @@ static int intel_iommu_attach_device(struct iommu_domain *domain,
>   {
>   	int ret;
>   
> +	if (dev_iommu_restored_state(dev))
> +		return intel_iommu_attach_restored_device(domain, dev);

... and, here check the domain attribute instead.

> +
>   	device_block_translation(dev);
>   
>   	ret = paging_domain_compatible(domain, dev);
> @@ -3568,16 +3593,23 @@ static void intel_iommu_release_device(struct device *dev)
>   		info->pasid_enabled = 0;
>   	}
>   
> +	if (dev_iommu_restored_state(dev))
> +		intel_iommu_detach_restored_device(dev);
 > +>   	mutex_lock(&iommu->iopf_lock);
>   	if (dev_is_pci(dev) && pci_ats_supported(to_pci_dev(dev)))
>   		device_rbtree_remove(info);
>   	mutex_unlock(&iommu->iopf_lock);
>   
> -	if (sm_supported(iommu) && !dev_is_real_dma_subdevice(dev) &&
> +	if (!dev_iommu_restored_state(dev) && sm_supported(iommu) &&
> +	    !dev_is_real_dma_subdevice(dev) &&
>   	    !context_copied(iommu, info->bus, info->devfn))
>   		intel_pasid_teardown_sm_context(dev);
>   
> -	intel_pasid_free_table(dev);
> +	if (!dev_iommu_restored_state(dev))
> +		intel_pasid_free_table(dev);
> +	else
> +		kfree(info->pasid_table);

Nit: dev_iommu_restored_state() is now evaluated three times in this
function. Read it once into a local variable?

>   	intel_iommu_debugfs_remove_dev(info);
>   	kfree(info);
>   }
> diff --git a/drivers/iommu/intel/iommu.h b/drivers/iommu/intel/iommu.h
> index 633747672c22..7e397eed391a 100644
> --- a/drivers/iommu/intel/iommu.h
> +++ b/drivers/iommu/intel/iommu.h
> @@ -1322,6 +1322,10 @@ void intel_iommu_shutdown_preserved(struct dmar_drhd_unit *drhd);
>   void intel_iommu_liveupdate_restore_root_table(struct intel_iommu *iommu,
>   					       struct iommu_hw_ser *iommu_ser);
>   void intel_iommu_handle_drhd_restore_failure(struct intel_iommu *iommu);
> +int intel_iommu_attach_restored_device(struct iommu_domain *domain,
> +				       struct device *dev);
> +int intel_iommu_detach_restored_device(struct device *dev);
> +u16 intel_iommu_restored_pgtt(struct device *dev);
>   #else
>   static inline void intel_iommu_shutdown_preserved(struct dmar_drhd_unit *drhd)
>   {
> @@ -1335,6 +1339,22 @@ static inline void intel_iommu_liveupdate_restore_root_table(struct intel_iommu
>   static inline void intel_iommu_handle_drhd_restore_failure(struct intel_iommu *iommu)
>   {
>   }
> +
> +static inline int intel_iommu_attach_restored_device(struct iommu_domain *domain,
> +						     struct device *dev)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline int intel_iommu_detach_restored_device(struct device *dev)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline u16 intel_iommu_restored_pgtt(struct device *dev)
> +{
> +	return 0;
> +}
>   #endif
>   
>   #ifdef CONFIG_INTEL_IOMMU_SVM
> diff --git a/drivers/iommu/intel/liveupdate.c b/drivers/iommu/intel/liveupdate.c
> index 34651698b8e9..f907e52576e5 100644
> --- a/drivers/iommu/intel/liveupdate.c
> +++ b/drivers/iommu/intel/liveupdate.c
> @@ -444,6 +444,176 @@ void intel_iommu_handle_drhd_restore_failure(struct intel_iommu *iommu)
>   		      iommu->name);
>   }
>   
> +static void domain_detach_restored_iommu(struct dmar_domain *domain,
> +					 struct intel_iommu *iommu)
> +{
> +	struct iommu_domain_info *info;
> +
> +	/*
> +	 * Unlike domain_detach_iommu(), the restored domain ID is not freed
> +	 * here. A restored device can be removed and probed again while its
> +	 * preserved context and PASID entries still use this domain ID, so it
> +	 * stays reserved. Once iommufd reclaims the restored domain, the
> +	 * normal detach path frees it.
> +	 */
> +	guard(mutex)(&iommu->did_lock);
> +	info = xa_load(&domain->iommu_array, iommu->seq_id);
> +	if (--info->refcnt == 0) {
> +		xa_erase(&domain->iommu_array, iommu->seq_id);
> +		kfree(info);
> +	}
> +}
> +
> +static int domain_attach_restored_iommu(struct dmar_domain *domain,
> +					struct intel_iommu *iommu,
> +					struct iommu_device_ser *device_ser)
> +{
> +	struct iommu_domain_info *info, *curr;
> +	struct iommu_domain_ser *domain_ser;
> +	struct iommu_hw_ser *iommu_hw_ser;
> +	int restored_did;
> +	int ret;
> +
> +	if (!iommu_domain_restored_state(&domain->domain))
> +		return -EINVAL;
> +
> +	if (!device_ser->attachment.domain_phys ||
> +	    !device_ser->iommu_phys)
> +		return -EINVAL;
> +
> +	domain_ser = phys_to_virt(device_ser->attachment.domain_phys);
> +	if (domain_ser->restored_domain != &domain->domain)
> +		return -EINVAL;
> +
> +	iommu_hw_ser = phys_to_virt(device_ser->iommu_phys);
> +	if (iommu_hw_ser->type != IOMMU_SER_TYPE_INTEL ||
> +	    iommu_hw_ser->intel.phys_addr != iommu->reg_phys)
> +		return -EINVAL;
> +
> +	restored_did = device_ser->attachment.attachment_id;
> +	if (!ida_exists(&iommu->domain_ida, restored_did))
> +		return -EINVAL;
> +
> +	info = kzalloc_obj(*info);
> +	if (!info)
> +		return -ENOMEM;
> +
> +	guard(mutex)(&iommu->did_lock);
> +	curr = xa_load(&domain->iommu_array, iommu->seq_id);
> +	if (curr) {
> +		kfree(info);
> +		if (WARN_ON(curr->did != restored_did))
> +			return -EINVAL;
> +
> +		curr->refcnt++;
> +		return 0;
> +	}
> +
> +	info->refcnt	= 1;
> +	info->did	= restored_did;
> +	info->iommu	= iommu;
> +	curr = xa_cmpxchg(&domain->iommu_array, iommu->seq_id,
> +			  NULL, info, GFP_KERNEL);
> +	if (curr) {
> +		ret = xa_err(curr) ? : -EBUSY;
> +		goto err_unlock;
> +	}
> +
> +	return 0;
> +
> +err_unlock:
> +	kfree(info);
> +	return ret;

nit: cleanup.h asks no mix of goto-type unwind and guard(). Just kfree()
and return inline.

> +}
> +
> +/**
> + * intel_iommu_attach_restored_device() - Restore device domain attachment after live update
> + * @domain: Restored domain
> + * @dev: Restored device
> + *
> + * Return: 0 on success, or negative error code.
> + */
> +int intel_iommu_attach_restored_device(struct iommu_domain *domain,
> +				       struct device *dev)
> +{
> +	struct iommu_device_ser *device_ser = dev_iommu_restored_state(dev);
> +	struct device_domain_info *info = dev_iommu_priv_get(dev);
> +	struct dmar_domain *dmar_domain = to_dmar_domain(domain);
> +	struct intel_iommu *iommu = info->iommu;
> +	unsigned long flags;
> +	int ret;
> +
> +	if (!device_ser)
> +		return -EINVAL;
> +
> +	ret = domain_attach_restored_iommu(dmar_domain, iommu, device_ser);
> +	if (ret)
> +		return ret;
> +
> +	info->domain = dmar_domain;
> +	info->domain_attached = true;
> +	spin_lock_irqsave(&dmar_domain->lock, flags);
> +	list_add(&info->link, &dmar_domain->devices);
> +	spin_unlock_irqrestore(&dmar_domain->lock, flags);
> +
> +	return 0;
> +}
> +
> +int intel_iommu_detach_restored_device(struct device *dev)
> +{
> +	struct device_domain_info *info = dev_iommu_priv_get(dev);
> +	struct intel_iommu *iommu = info->iommu;
> +	struct iommu_domain *domain;
> +	unsigned long flags;
> +
> +	if (!info->domain_attached || !info->domain)
> +		return -EINVAL;
> +
> +	domain = &info->domain->domain;
> +	if (!iommu_domain_restored_state(domain))
> +		return -EINVAL;
> +
> +	info->domain_attached = false;
> +
> +	spin_lock_irqsave(&info->domain->lock, flags);
> +	list_del(&info->link);
> +	spin_unlock_irqrestore(&info->domain->lock, flags);
> +
> +	domain_detach_restored_iommu(info->domain, iommu);
> +	info->domain = NULL;
> +
> +	return 0;
> +}
> +
> +/**
> + * intel_iommu_restored_pgtt() - Get the translation type of a restored device
> + * @dev: Restored device
> + *
> + * Return: PGTT of the preserved RID_PASID entry of @dev, or 0 if the entry is
> + * not present. Without a preserved PASID table the IOMMU is in legacy mode,
> + * which only supports second stage, so PASID_ENTRY_PGTT_SL_ONLY is returned.
> + */
> +u16 intel_iommu_restored_pgtt(struct device *dev)
> +{
> +	struct iommu_device_ser *ser = dev_iommu_restored_state(dev);
> +	struct pasid_entry *table, *pte;
> +	struct pasid_dir_entry *dir;
> +
> +	if (!ser->intel.pasid_table)
> +		return PASID_ENTRY_PGTT_SL_ONLY;

Legacy vs. scalable mode should be decided with sm_supported(iommu), not
by whether a PASID table was preserved. In scalable mode, a restored
device without a preserved PASID table is an error, but here it is
silently treated as second stage.

The PASID table has already been restored into info->pasid_table in
intel_iommu_probe_device(). It's simpler to look up the RID_PASID entry
through that instead of parsing the serialized physical address again.

> +
> +	dir = phys_to_virt(ser->intel.pasid_table);
> +	table = get_pasid_table_from_pde(&dir[IOMMU_NO_PASID >> PASID_PDE_SHIFT]);
> +	if (!table)
> +		return 0;
> +
> +	pte = &table[IOMMU_NO_PASID & PASID_PTE_MASK];
> +	if (!pasid_pte_is_present(pte))
> +		return 0;
> +
> +	return pasid_pte_get_pgtt(pte);
> +}
> +
>   enum pasid_lu_op {
>   	PASID_LU_OP_PRESERVE = 1,
>   	PASID_LU_OP_UNPRESERVE,

Thanks,
baolu
