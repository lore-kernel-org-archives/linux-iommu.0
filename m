Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364893;
	b=ukNN85vCjq7MHxNMe+AqEtYmR29tqogk65U8uPB7NpAtno1uq4/eQAyK38c2C501QwCB
	 Pj0N1HezNkJKoAjq9USVpCOQBcOhjg5skziGYxzVsfMQRUS/tzre9RcXs0bFXAz0TOppq
	 h7rEqiQRQGekBP2vTYiOzvOnF8veRNL4zXA+8hG07ydyaDd7ZqIFI4s/UIlfG/f3Hxl4F
	 xeewl1Ta0sUNIma66UCSHp1fpinzOmokkhFnF2rBjKDiPJhZTpnhOj8H1kxRbq17YxaWb
	 hS/rWfRB1EKECmMdxOCEzZw1nhMwSCQaAUZciZaoEJICc0B+f/xKK+e029cXIprJBXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364893;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s0DqOntq+n0Sn2QcaRxPvlQDBwzMtiCfbWD+VLSGsAU=;
	b=osfTsMUgN/C/M8Qx5wFixiGcfD9bT3+acKJbwmowt1a6h4dsa0Hq/k8qjt6CTPZvUCih
	 kcgIsEELZjlgUno57KwYTZ1yhji63wbDfY0ZQ6qcOVQhvi+RTOB+LeSzIkiZ6Q+gL9Bgs
	 ZzqajKuhr2yMRhUb7Fh8haFCBj+3T1K+UC2nR98NL/DA2ab3a9m6DOG1l+bIIK3jKh6S6
	 WiiU6p1EqnN1UJPKvkPU/VhXen3Aoh10wX9s/hIYHws9SXJktuldDvkDH3+OZphie+fvB
	 wen15laumTYVuXlujkJ/KDeJ25o70B9HPCrPg2TrRXLPifOfpRtVgWtrmoSId0FNhEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="HhVdXQ/n";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF4A606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 06:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF4A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HhVdXQ/n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796364892; x=1827900892;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=s0DqOntq+n0Sn2QcaRxPvlQDBwzMtiCfbWD+VLSGsAU=;
  b=HhVdXQ/nktRBfNmPlZHRzFtSjFJgan1DB9fU5te4U0HwXEjDp4bD95X1
   CFMRmLu84+rbHsN9vQpvBNN3xT+W17hPd6AlnAX0GLzEUhgUbJ/9JAp6b
   bXT1qovLX+6k9Si4kFzn4yzAWQFkBepraBUPqqP4+e6q1dj1rObT6Ek+J
   1AHjfLycnHQ8ZzGzsph1JxxT3XOmk6YH12yfPWwgKR4n8e7mdTGve8v4U
   +fg5AM3D3Z/PxFCt8N586lB6wnOrftKBYRvuF18wui6wDAnkHY9mlXdLG
   Vjb4QRmwpLThYIBCCYChDf8zKVVmuUGl193TPDG+uKapsmq/qpGZ5FcIv
   A==;
X-CSE-ConnectionGUID: WNnPkU1vTOKd0pqx4Eup4Q==
X-CSE-MsgGUID: uXxs2mlzSnGPV9h3SwY7JA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5318690"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5318690"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:14:37 -0800
X-CSE-ConnectionGUID: d8dI6a/IThqkiJgVYUlR0A==
X-CSE-MsgGUID: Bke2pgccTOa8CkpNR0LwDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5490509"
Received: from blu2-desk.sh.intel.com (HELO [10.239.156.26]) ([10.239.156.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:14:33 -0800
Message-ID: <9fbbfe18-485d-418d-87c4-57f6d4b2d582@linux.intel.com>
Date: Fri, 4 Dec 2026 14:14:30 +0800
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
Subject: Re: [PATCH v8 06/18] iommu: Implement device and IOMMU HW
 preservation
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
 <20261123044949.3610702-7-skhawaja@google.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261123044949.3610702-7-skhawaja@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/26 12:49, Samiullah Khawaja wrote:
> Add IOMMU ops to preserve/unpreserve the device state handled by the
> IOMMU driver. This is IOMMU specific state of the device that needs to
> be preserved for liveupdate. These ops can be implemented by the IOMMU
> drivers that support preservation of devices that have their IOMMU
> domains preserved. During device preservation the state of the
> associated IOMMU is also preserved as dependency.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>

[...]

> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index 8da858154949..f8837ab1b526 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -18,6 +18,7 @@
>   #include <linux/errno.h>
>   #include <linux/host1x_context_bus.h>
>   #include <linux/iommu.h>
> +#include <linux/iommu-liveupdate.h>
>   #include <linux/iommufd.h>
>   #include <linux/idr.h>
>   #include <linux/err.h>
> @@ -71,6 +72,10 @@ struct iommu_group {
>   	 */
>   	unsigned int recovery_cnt;
>   	void *owner;
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	/* Group is reserved for a device with live update state */
> +	bool liveupdate_reserved;
> +#endif
>   };
>   
>   struct group_device {
> @@ -624,6 +629,19 @@ static struct iommu_domain *pasid_array_entry_to_domain(void *entry)
>   
>   DEFINE_MUTEX(iommu_probe_device_lock);
>   
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +static bool iommu_group_liveupdate_reserved(struct iommu_group *group)
> +{
> +	lockdep_assert_held(&group->mutex);
> +	return group->liveupdate_reserved;
> +}
> +#else
> +static inline bool iommu_group_liveupdate_reserved(struct iommu_group *group)
> +{
> +	return false;
> +}
> +#endif
> +
>   static int __iommu_probe_device(struct device *dev, struct list_head *group_list)
>   {
>   	struct iommu_group *group;
> @@ -661,6 +679,11 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
>   		goto err_put_group;
>   	}
>   
> +	if (iommu_group_liveupdate_reserved(group)) {
> +		ret = -EBUSY;
> +		goto err_free_gdev;
> +	}
> +
>   	/*
>   	 * The gdev must be in the list before calling
>   	 * iommu_setup_default_domain()
> @@ -697,6 +720,7 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
>   
>   err_remove_gdev:
>   	list_del(&gdev->list);
> +err_free_gdev:
>   	__iommu_group_free_device(group, gdev);
>   err_put_group:
>   	iommu_deinit_device(dev);
> @@ -3545,6 +3569,40 @@ bool iommu_group_dma_owner_claimed(struct iommu_group *group)
>   }
>   EXPORT_SYMBOL_GPL(iommu_group_dma_owner_claimed);
>   
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +/**
> + * iommu_group_reserve_liveupdate() - Reserve a group for live update
> + * @group: The group.
> + *
> + * No other device can be added to a reserved group.
> + *
> + * Return: 0 on success, -EBUSY if the group is already reserved, or
> + * -EOPNOTSUPP if the group doesn't have exactly one device.
> + */
> +int iommu_group_reserve_liveupdate(struct iommu_group *group)
> +{
> +	guard(mutex)(&group->mutex);
> +	if (group->liveupdate_reserved)
> +		return -EBUSY;
> +
> +	if (!list_is_singular(&group->devices))
> +		return -EOPNOTSUPP;
> +
> +	group->liveupdate_reserved = true;
> +	return 0;
> +}

The preservation only blocks new devices from joining the group. What
happens if the preserved device is released, for example by a surprise
hot-unplug? It appears that the device is gone but its device_ser entry
stays live, the iommu_ser refcount is leaked.

Is this guaranteed not to happen because vfio keeps the device open? If
so, perhaps add a WARN_ON() in the release path when the device
still has preserved state?

> +
> +/**
> + * iommu_group_unreserve_liveupdate() - Drop the live update reservation
> + * @group: The group.
> + */
> +void iommu_group_unreserve_liveupdate(struct iommu_group *group)
> +{
> +	guard(mutex)(&group->mutex);
> +	group->liveupdate_reserved = false;
> +}
> +#endif
> +
>   static void iommu_remove_dev_pasid(struct device *dev, ioasid_t pasid,
>   				   struct iommu_domain *domain)
>   {
> diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
> index a98f16d11727..06234f9c604b 100644
> --- a/drivers/iommu/liveupdate.c
> +++ b/drivers/iommu/liveupdate.c
> @@ -43,6 +43,9 @@
>   #include <linux/kexec_handover.h>
>   #include <linux/kho_block.h>
>   #include <linux/liveupdate.h>
> +#include <linux/pci.h>
> +
> +#include "iommu-priv.h"
>   
>   /**
>    * struct iommu_ser_set - Set of serialized objects of one type
> @@ -358,3 +361,185 @@ void iommu_unpreserve_domain(struct iommu_domain *domain)
>   	liveupdate_flb_put_outgoing(&iommu_flb);
>   }
>   EXPORT_SYMBOL_GPL(iommu_unpreserve_domain);
> +
> +static int iommu_preserve_locked(struct iommu_device *iommu,
> +				 struct iommu_flb_obj *flb_obj)
> +{
> +	struct iommu_hw_ser *iommu_hw_ser;
> +	int ret;
> +
> +	if (!iommu->ops->preserve || !iommu->ops->unpreserve)
> +		return -EOPNOTSUPP;


nit: The only caller has already checked these ops. The same for
WARN_ON_ONCE() in iommu_unpreserve_locked(). Both can be dropped.

> +
> +	lockdep_assert_held(&flb_obj->lock);
> +	if (iommu->iommu_ser) {
> +		iommu->iommu_ser->hdr.ref_count++;
> +		return 0;
> +	}
> +
> +	iommu_hw_ser = iommu_ser_set_alloc(&flb_obj->iommu_set);
> +	if (IS_ERR(iommu_hw_ser))
> +		return PTR_ERR(iommu_hw_ser);
> +
> +	ret = iommu->ops->preserve(iommu, iommu_hw_ser);
> +	if (ret) {
> +		iommu_hw_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
> +		return ret;
> +	}
> +
> +	iommu->iommu_ser = iommu_hw_ser;
> +	return ret;
> +}
> +
> +static void iommu_unpreserve_locked(struct iommu_device *iommu,
> +				    struct iommu_flb_obj *flb_obj)
> +{
> +	struct iommu_hw_ser *iommu_hw_ser = iommu->iommu_ser;
> +
> +	lockdep_assert_held(&flb_obj->lock);
> +	if (WARN_ON(!iommu_hw_ser))
> +		return;
> +
> +	if (WARN_ON_ONCE(!iommu->ops->preserve ||
> +			 !iommu->ops->unpreserve))
> +		return;
> +
> +	iommu_hw_ser->hdr.ref_count--;
> +	if (iommu_hw_ser->hdr.ref_count)
> +		return;
> +
> +	iommu->iommu_ser = NULL;
> +	iommu->ops->unpreserve(iommu, iommu_hw_ser);
> +	iommu_hw_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
> +}
> +
> +/**
> + * iommu_preserve_device() - Preserve device state across live update
> + * @domain: Associated IOMMU domain
> + * @dev: Device to preserve
> + * @dma_owner_token: Token to identify DMA owner of this device
> + *
> + * Return: 0 on success, or negative error code.
> + */
> +int iommu_preserve_device(struct iommu_domain *domain,
> +			  struct device *dev, u64 dma_owner_token)
> +{
> +	struct iommu_device_ser *device_ser;
> +	struct iommu_flb_obj *flb_obj;
> +	struct dev_iommu *iommu;
> +	struct pci_dev *pdev;
> +	int ret;
> +
> +	if (!dev_is_pci(dev))
> +		return -EOPNOTSUPP;
> +
> +	if (!iommu_group_dma_owner_claimed(dev->iommu_group))
> +		return -EINVAL;
> +
> +	if (iommu_get_domain_for_dev(dev) != domain)
> +		return -EINVAL;

It's better to check dma ownership and domain with group->mutex locked.
Perhaps move them to iommu_group_reserve_liveupdate()?

> +
> +	pdev = to_pci_dev(dev);
> +	iommu = dev->iommu;
> +	if (!iommu->iommu_dev->ops->preserve_device ||
> +	    !iommu->iommu_dev->ops->unpreserve_device ||
> +	    !iommu->iommu_dev->ops->preserve ||
> +	    !iommu->iommu_dev->ops->unpreserve)
> +		return -EOPNOTSUPP;

nit: how aobut

	const struct iommu_ops *ops = dev_iommu_ops(dev);
	if (!ops->preserve_device || !ops->unpreserve_device ||
	    !ops->preserve || !ops->unpreserve)
		return -EOPNOTSUPP;

?

> +
> +	ret = iommu_group_reserve_liveupdate(dev->iommu_group);
> +	if (ret)
> +		return ret;
> +
> +	ret = liveupdate_flb_get_outgoing(&iommu_flb, (void **)&flb_obj);
> +	if (ret)
> +		goto out_unreserve;
> +
> +	mutex_lock(&flb_obj->lock);
> +	if (!domain->domain_ser) {
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +
> +	device_ser = iommu_ser_set_alloc(&flb_obj->device_set);
> +	if (IS_ERR(device_ser)) {
> +		ret = PTR_ERR(device_ser);
> +		goto out_unlock;
> +	}
> +
> +	ret = iommu_preserve_locked(iommu->iommu_dev, flb_obj);
> +	if (ret) {
> +		device_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
> +		goto out_unlock;
> +	}
> +
> +	device_ser->attachment.domain_phys = virt_to_phys(domain->domain_ser);
> +	device_ser->iommu_phys = virt_to_phys(iommu->iommu_dev->iommu_ser);
> +	device_ser->devid = pci_dev_id(pdev);
> +	device_ser->pci_domain_nr = pci_domain_nr(pdev->bus);
> +	device_ser->dma_owner_token = dma_owner_token;
> +
> +	ret = iommu->iommu_dev->ops->preserve_device(dev, device_ser);
> +	if (ret) {
> +		device_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
> +		iommu_unpreserve_locked(iommu->iommu_dev, flb_obj);
> +		goto out_unlock;
> +	}
> +
> +	WRITE_ONCE(dev->iommu->device_ser, device_ser);
> +
> +out_unlock:
> +	mutex_unlock(&flb_obj->lock);
> +	liveupdate_flb_put_outgoing(&iommu_flb);
> +out_unreserve:
> +	if (ret)
> +		iommu_group_unreserve_liveupdate(dev->iommu_group);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(iommu_preserve_device);
> +
> +/**
> + * iommu_unpreserve_device() - Unpreserve device state
> + * @dev: Device to unpreserve
> + */
> +void iommu_unpreserve_device(struct device *dev)
> +{
> +	struct iommu_device_ser *iommu_device_ser;
> +	struct iommu_flb_obj *flb_obj;
> +	struct dev_iommu *iommu;
> +	int ret;
> +
> +	if (!dev_is_pci(dev))
> +		return;
> +
> +	if (!iommu_group_dma_owner_claimed(dev->iommu_group))
> +		return;

Nit: iommu_unpreserve_device() is supposed to be called in
preserve_device failure path or after a successful perserve_device().

How could above checks be true? If these ever trigger, the preserved
state leaks silently and the group stays reserved forever.Perhaps drop
these checks, or at least make it a WARN_ON()?

> +
> +	iommu = dev->iommu;
> +	if (WARN_ON(!iommu->iommu_dev->ops->unpreserve_device ||
> +		    !iommu->iommu_dev->ops->unpreserve))
> +		return;
> +
> +	ret = liveupdate_flb_get_outgoing(&iommu_flb, (void **)&flb_obj);
> +	if (WARN_ON(ret))
> +		return;
> +
> +	mutex_lock(&flb_obj->lock);
> +	iommu_device_ser = dev_iommu_preserved_state(dev);
> +	if (WARN_ON(!iommu_device_ser)) {
> +		ret = -ENOENT;
> +		goto out_unlock;
> +	}
> +
> +	iommu_device_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
> +	iommu->iommu_dev->ops->unpreserve_device(dev, iommu_device_ser);

Nit: the driver callback gets an entry that is already marked DELETED.
Call ->unpreserve_device() first and then set the flag, the same order
as in iommu_unpreserve_locked().

> +	WRITE_ONCE(dev->iommu->device_ser, NULL);
> +
> +	iommu_unpreserve_locked(iommu->iommu_dev, flb_obj);
> +out_unlock:
> +	mutex_unlock(&flb_obj->lock);
> +	liveupdate_flb_put_outgoing(&iommu_flb);
> +	if (!ret)
> +		iommu_group_unreserve_liveupdate(dev->iommu_group);
> +}
> +EXPORT_SYMBOL_GPL(iommu_unpreserve_device);
> diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
> index caa9778eee2d..2d49885b9fcd 100644
> --- a/include/linux/iommu-liveupdate.h
> +++ b/include/linux/iommu-liveupdate.h
> @@ -8,6 +8,7 @@
>   #ifndef _LINUX_IOMMU_LIVEUPDATE_H
>   #define _LINUX_IOMMU_LIVEUPDATE_H
>   
> +#include <linux/device.h>
>   #include <linux/iommu.h>
>   #include <linux/liveupdate.h>
>   #include <linux/kho/abi/iommu.h>
> @@ -15,8 +16,58 @@
>   #ifdef CONFIG_IOMMU_LIVEUPDATE
>   int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler);
>   void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler);
> +
> +/**
> + * dev_iommu_has_preserved_state() - Check if a device has live update state
> + * @dev: Target device
> + *
> + * Unlike dev_iommu_preserved_state() and dev_iommu_restored_state(), this does
> + * not dereference the serialized state, so it is safe to call without holding
> + * a reference on the live update FLB.
> + *
> + * Return: true if @dev has preserved (outgoing) or restored (incoming) state.
> + */
> +static inline bool dev_iommu_has_preserved_state(struct device *dev)
> +{
> +	return dev->iommu && READ_ONCE(dev->iommu->device_ser);
> +}

Is this used anywhere? I couldn't find a caller in the tree. Clean it
up?

> +
> +/**
> + * dev_iommu_preserved_state() - Get preserved state of a device
> + * @dev: Target device
> + *
> + * Return: Pointer to preserved device state, or NULL if not preserved.
> + */
> +static inline void *dev_iommu_preserved_state(struct device *dev)
> +{
> +	struct iommu_device_ser *ser;
> +
> +	if (!dev->iommu)
> +		return NULL;
> +
> +	ser = READ_ONCE(dev->iommu->device_ser);
> +	if (ser && !(ser->hdr.flags & IOMMU_SER_FLAG_INCOMING))
> +		return ser;
> +
> +	return NULL;
> +}

nit: why not returning "struct iommu_device_ser *" instead of "void *"?

> +
>   int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser);
>   void iommu_unpreserve_domain(struct iommu_domain *domain);
> +int iommu_preserve_device(struct iommu_domain *domain,
> +			  struct device *dev, u64 dma_owner_token);
> +void iommu_unpreserve_device(struct device *dev);
> +
> +/**
> + * iommu_preserved_state() - Get preserved state of an IOMMU instance
> + * @iommu: IOMMU hardware instance
> + *
> + * Return: Pointer to preserved state, or NULL if not preserved.
> + */
> +static inline void *iommu_preserved_state(struct iommu_device *iommu)
> +{
> +	return iommu->iommu_ser;
> +}

READ_ONCE()/WRITE_ONCE() used for dev->iommu->device_ser, but not here.
Please handle it consistently.

>   #else
>   static inline int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler)
>   {
> @@ -27,6 +78,16 @@ static inline void iommu_liveupdate_unregister_flb(struct liveupdate_file_handle
>   {
>   }
>   
> +static inline bool dev_iommu_has_preserved_state(struct device *dev)
> +{
> +	return false;
> +}
> +
> +static inline void *dev_iommu_preserved_state(struct device *dev)
> +{
> +	return NULL;
> +}
> +
>   static inline int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser)
>   {
>   	return -EOPNOTSUPP;
> @@ -35,5 +96,20 @@ static inline int iommu_preserve_domain(struct iommu_domain *domain, struct iomm
>   static inline void iommu_unpreserve_domain(struct iommu_domain *domain)
>   {
>   }
> +
> +static inline int iommu_preserve_device(struct iommu_domain *domain,
> +					struct device *dev, u64 dma_owner_token)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline void iommu_unpreserve_device(struct device *dev)
> +{
> +}
> +
> +static inline void *iommu_preserved_state(struct iommu_device *iommu)
> +{
> +	return NULL;
> +}
>   #endif
>   #endif /* _LINUX_IOMMU_LIVEUPDATE_H */
> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index 77f78c88c627..c44f7d1c8498 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -684,6 +684,10 @@ __iommu_copy_struct_to_user(const struct iommu_user_data *dst_data,
>    *               resources shared/passed to user space IOMMU instance. Associate
>    *               it with a nesting @parent_domain. It is required for driver to
>    *               set @viommu->ops pointing to its own viommu_ops
> + * @preserve_device: Preserve state of a device for liveupdate.
> + * @unpreserve_device: Unpreserve state that was preserved earlier.
> + * @preserve: Preserve state of iommu translation hardware for liveupdate.
> + * @unpreserve: Unpreserve state of iommu that was preserved earlier.
>    * @owner: Driver module providing these ops
>    * @identity_domain: An always available, always attachable identity
>    *                   translation.
> @@ -740,6 +744,13 @@ struct iommu_ops {
>   			   struct iommu_domain *parent_domain,
>   			   const struct iommu_user_data *user_data);
>   
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	int (*preserve_device)(struct device *dev, struct iommu_device_ser *device_ser);
> +	void (*unpreserve_device)(struct device *dev, struct iommu_device_ser *device_ser);
> +	int (*preserve)(struct iommu_device *iommu, struct iommu_hw_ser *iommu_ser);
> +	void (*unpreserve)(struct iommu_device *iommu, struct iommu_hw_ser *iommu_ser);
> +#endif

nit: How about preserve_iommu/unpreserve_iommu, to match
preserve_device/unpreserve_device?

> +
>   	const struct iommu_domain_ops *default_domain_ops;
>   	struct module *owner;
>   	struct iommu_domain *identity_domain;
> @@ -829,6 +840,7 @@ struct iommu_domain_ops {
>    * @singleton_group: Used internally for drivers that have only one group
>    * @max_pasids: number of supported PASIDs
>    * @ready: set once iommu_device_register() has completed successfully
> + * @iommu_ser: preserved iommu state of outgoing kernel for liveupdate.
>    */
>   struct iommu_device {
>   	struct list_head list;
> @@ -838,6 +850,10 @@ struct iommu_device {
>   	struct iommu_group *singleton_group;
>   	u32 max_pasids;
>   	bool ready;
> +
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	struct iommu_hw_ser *iommu_ser;
> +#endif
>   };
>   
>   /**
> @@ -877,6 +893,8 @@ struct iommu_fault_param {
>    * @pci_32bit_workaround: Limit DMA allocations to 32-bit IOVAs
>    * @require_direct: device requires IOMMU_RESV_DIRECT regions
>    * @shadow_on_flush: IOTLB flushes are used to sync shadow tables
> + * @device_ser: preserved (outgoing) or restored (incoming) liveupdate state
> + *		of this device
>    *
>    * TODO: migrate other per device data pointers under iommu_dev_data, e.g.
>    *	struct iommu_group	*iommu_group;
> @@ -892,6 +910,9 @@ struct dev_iommu {
>   	u32				pci_32bit_workaround:1;
>   	u32				require_direct:1;
>   	u32				shadow_on_flush:1;
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	struct iommu_device_ser		*device_ser;
> +#endif
>   };
>   
>   int iommu_device_register(struct iommu_device *iommu,

Thanks,
baolu
