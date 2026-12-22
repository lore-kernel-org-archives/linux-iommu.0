Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903678;
	b=fKQu4APop3BODotn45quE49jWoA3xjexqyTolVMaWKh7wT2bHoRG3USPOKwcZ1eXquuB
	 eQGijSS6LI6o1yhNNJUFWxfiZxwIwvOTRwgcDxbTqrDwLK2x+xzaX5diCKKKBeTGZB8VC
	 cRD2UP8vxakcx8DdilPbHnDoz2R7/v/ZjHUiwJ35wsntno/Sx8sv5SBmpqzYqoa2DKpM3
	 P7kF3Kt9KKpMl1QxATNEzzHJHX1ARjNsW58ob0AkyaLp8COWpmmT0djz9KBYOqRDvKZkv
	 7npFLUly7zP1/GStZj5aDJOXfQwBVGjsIc12Wuoli3EEB0OBVysWHH46dvKv8pxmcXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903678;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Rjw1yQfgpPFG+cHxRmO7Lm8zDYVJdRVPruUQiNCZnms=;
	b=jE0USjPQjgyjOwUtObUqxUDOJVQhg8LPt/Eq7NJ/dJnQM6lM2nBiCROqqJYVPXyk81oC
	 m/zzPHbeBbXSGUIoG2kxg1Flf1mkBy0teDZXb1eDk6uEcn2u4x+O5FXw/xRYMK5M5S0ej
	 Da2WFSZ90FZ93//Yr1vyanLh7m7itCUaEQ23GXJPDERv60IkLy3dampo6HfCHBh7eHT1U
	 82s3YA+QWp0q7aX6GOsOLD0RbjOpY/PtlrARglCaxHqZvQypXVlbIdloKxTuX9zW/xXDA
	 jwZmnQGdjmCUTMfdFGx/ZFLwyTE3dQiAvmB6NgA+oi0/OdZrT1OgdRzFbKV/TrY69Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOVda1jF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF574606A688;
	Tue, 22 Dec 2026 01:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOVda1jF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230781F000DB;
	Tue, 22 Dec 2026 01:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903677;
	bh=Rjw1yQfgpPFG+cHxRmO7Lm8zDYVJdRVPruUQiNCZnms=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IOVda1jF/WbGqjqcgLPp7epn97pMdLxqRMx7HorQHlGfrKD7oX+kNb4CWSAZsfmVz
	 CZ46ANkOsMRzMVg2kJAsUqmudvtt0yWd8AGqUlbq3JuwzCrkiFDvU9OQVnUCBAs8I1
	 szjdlTvz8AuYCxBCQ6AYQBGhCb09u+V07gPuzSfpAmzmR8UguaT2YL28ql7ZI/6MkZ
	 4vH75bcoegCr9yky5VUkDfwwOlydb158HR2TXQ0OpuFh6Ef6vnANq4m/yFaUaZ10lR
	 9YOgetMwsPPwGiiVA0Kdpv5Xaf5TL7z2RNKCR3ilJjEdjjeyjHnI2REdoJ9GPTgy2X
	 LF3MA2LvqxevQ==
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 06/18] iommu: Implement device and IOMMU HW
 preservation
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, Ankit Soni <Ankit.Soni@amd.com>, 
 Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
 Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, 
 Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-7-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-7-skhawaja@google.com>
Date: Mon, 21 Dec 2026 20:41:08 -0500
Message-Id: <179790366835.2593083.8535118442772934449.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8681; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=hIXGlsH6DrXFCw4RvXQOfidNMhCa12f7b7OUeURvZ9g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKdU4KJmL8/fa8yoxgEK86AuGcsBHIEyvJwXKL
 QmPnB0sTeCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynVOAAKCRC7dyhM23N6
 3ntREACyEUy+cnE3wU//UiK/ZXLh0xurXLG2YocA5+CphfNid+1hHMxQublCUj+eWVGIDibUIgF
 xayApVzbEfIa/3q01QO1ouXEgMT6SIyce9WtoeZI5Ku/KuQQ/D/aRu3D/lBbyGaaHcBD7CfRzT+
 632GU8O/GQp/fSpqNjMK5SJIieaHcO88pggojsGo9lxHvgQdTVSpKdoyiuwA3YQul9P+YlF6iXD
 /Hfyq7DKb0FF0SiaGdyGnIbgwWKsPNrfQVvR1R/ahwjPEGeiq9gIkCP2CbWU7BHgGe83zhkuFBK
 ia5mKOeTrnoGzprqAViLekh0QWXD4DBZU+CgqYXTkucnyrTg+Q+D28yL/vhX+SP366HkIHV3dtz
 0MPcyCB1lLP4Zh3l9g4vkbuvmbZlWbXR0cLYlRrxNYf6XKjb91Wrvcg3Afxhw/k7+VDH7LZtwDM
 kY//CxooGABbuZdGEgZhKKX1hAJYlQyymP1yFvA00iolfK6vP7PJMPft5XgXloL3o6wdQLrQFwD
 452ySVSOWbtPkzQ/Cf1AN2AgfSii0VVZIUr/Mc2KU8ffm5BvLGDnGCNjtnxJWKt448ZcUueTeP+
 WUvHX8u5PtcWdRVJXKxuDi0ToXyOiOQ53gOUBD8kbTuG8TrHpK1BSBBnULFJEgDcpWIwT7xNl5j
 L3LqLOHA64iFE5g==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> Add IOMMU ops to preserve/unpreserve the device state handled by the
> IOMMU driver. This is IOMMU specific state of the device that needs to
> be preserved for liveupdate. These ops can be implemented by the IOMMU
> drivers that support preservation of devices that have their IOMMU
> domains preserved. During device preservation the state of the
> associated IOMMU is also preserved as dependency.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
> ---
>  drivers/iommu/iommu-priv.h       |   4 +
>  drivers/iommu/iommu.c            |  72 ++++++++++
>  drivers/iommu/liveupdate.c       | 239 +++++++++++++++++++++++++++++++
>  include/linux/iommu-liveupdate.h |  56 ++++++++
>  include/linux/iommu.h            |  21 +++
>  5 files changed, 392 insertions(+)
>
> diff --git a/drivers/iommu/iommu-priv.h b/drivers/iommu/iommu-priv.h
> index 81c5b5ce67ec..510083180513 100644
> --- a/drivers/iommu/iommu-priv.h
> +++ b/drivers/iommu/iommu-priv.h
> @@ -21,6 +21,10 @@ static inline const struct iommu_ops *dev_iommu_ops(struct device *dev)
>  
>  void dev_iommu_free(struct device *dev);
>  
> +int iommu_group_reserve_liveupdate(struct iommu_group *group,
> +				   struct iommu_domain *domain);
> +void iommu_group_unreserve_liveupdate(struct iommu_group *group);
> +
>  const struct iommu_ops *iommu_ops_from_fwnode(const struct fwnode_handle *fwnode);
>  
>  static inline const struct iommu_ops *iommu_fwspec_ops(struct iommu_fwspec *fwspec)
> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index 253e1a1efcde..b1c9fe854ac9 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -18,6 +18,7 @@
>  #include <linux/errno.h>
>  #include <linux/host1x_context_bus.h>
>  #include <linux/iommu.h>
> +#include <linux/iommu-liveupdate.h>
>  #include <linux/iommufd.h>
>  #include <linux/idr.h>
>  #include <linux/err.h>
> @@ -71,6 +72,10 @@ struct iommu_group {
>  	 */
>  	unsigned int recovery_cnt;
>  	void *owner;
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	/* Group is reserved for a device with live update state */
> +	bool liveupdate_reserved;
> +#endif
>  };
>  
>  struct group_device {
> @@ -624,6 +629,19 @@ static struct iommu_domain *pasid_array_entry_to_domain(void *entry)
>  
>  DEFINE_MUTEX(iommu_probe_device_lock);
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
>  static int __iommu_probe_device(struct device *dev, struct list_head *group_list)
>  {
>  	struct iommu_group *group;
> @@ -661,6 +679,11 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
>  		goto err_put_group;
>  	}
>  
> +	if (iommu_group_liveupdate_reserved(group)) {
> +		ret = -EBUSY;
> +		goto err_free_gdev;
> +	}
> +
>  	/*
>  	 * The gdev must be in the list before calling
>  	 * iommu_setup_default_domain()
> @@ -697,6 +720,7 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
>  
>  err_remove_gdev:
>  	list_del(&gdev->list);
> +err_free_gdev:
>  	__iommu_group_free_device(group, gdev);
>  err_put_group:
>  	iommu_deinit_device(dev);
> @@ -779,6 +803,9 @@ static void iommu_release_device(struct device *dev)
>  {
>  	struct iommu_group *group = dev->iommu_group;
>  
> +	/* The owner of a preserved device keeps it from being released */
> +	WARN_ON(dev_iommu_preserved_state(dev));
> +
>  	if (group)
>  		__iommu_group_remove_device(dev);
>  
> @@ -3582,6 +3609,47 @@ bool iommu_group_dma_owner_claimed(struct iommu_group *group)
>  }
>  EXPORT_SYMBOL_GPL(iommu_group_dma_owner_claimed);
>  
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +/**
> + * iommu_group_reserve_liveupdate() - Reserve a group for live update
> + * @group: The group.
> + * @domain: The domain the device of the group is attached to.
> + *
> + * No other device can be added to a reserved group.
> + *
> + * Return: 0 on success, -EINVAL if the DMA ownership of the group is not
> + * claimed or the group is not attached to @domain, -EBUSY if the group is
> + * already reserved or a device of the group is being reset, or -EOPNOTSUPP if
> + * the group doesn't have exactly one device.
> + */
> +int iommu_group_reserve_liveupdate(struct iommu_group *group,
> +				   struct iommu_domain *domain)
> +{
> +	guard(mutex)(&group->mutex);
> +	if (!group->owner_cnt || group->domain != domain)
> +		return -EINVAL;
> +
> +	if (group->liveupdate_reserved || group->recovery_cnt)
> +		return -EBUSY;
> +
> +	if (!list_is_singular(&group->devices))
> +		return -EOPNOTSUPP;
> +
> +	group->liveupdate_reserved = true;
> +	return 0;
> +}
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
>  static void iommu_remove_dev_pasid(struct device *dev, ioasid_t pasid,
>  				   struct iommu_domain *domain)
>  {
> @@ -4121,6 +4189,10 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
>  
>  	guard(mutex)(&group->mutex);
>  
> +	/* A preserved device must keep its translation until the kexec */
> +	if (iommu_group_liveupdate_reserved(group))
> +		return -EBUSY;
> +
>  	gdev = __dev_to_gdev(&pdev->dev);
>  	if (WARN_ON(!gdev))
>  		return -ENODEV;
> diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
> index 255b8d6da1a3..07edd32dfaf3 100644
> --- a/drivers/iommu/liveupdate.c
> +++ b/drivers/iommu/liveupdate.c
> @@ -43,6 +43,9 @@
>  #include <linux/kexec_handover.h>
>  #include <linux/kho/block.h>
>  #include <linux/liveupdate.h>
> +#include <linux/pci.h>
> +
> +#include "iommu-priv.h"
>  
>  /**
>   * struct iommu_ser_set - Set of serialized objects of one type
> @@ -58,6 +61,14 @@ struct iommu_ser_set {
>  	u64 *head_pa;
>  };
>  
> +/* Iterate over the serialized objects of a set, skipping the deleted ones */
> +#define iommu_ser_set_for_each(_set, _it, _obj)				\
> +	for (kho_block_set_it_init(&(_it), &(_set)->bs);		\
> +	     ((_obj) = kho_block_set_it_read_entry(&(_it)));)		\
> +		if ((_obj)->hdr.flags & IOMMU_SER_FLAG_DELETED)		\
> +			continue;					\
> +		else
> +
>  struct iommu_flb_obj {
>  	/* Protects the serialized state and the object sets */
>  	struct mutex lock;
> @@ -282,6 +293,53 @@ void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler)
>  }
>  EXPORT_SYMBOL_GPL(iommu_liveupdate_unregister_flb);
>  
> +/*
> + * iommu_liveupdate_flb_get_incoming() - Helper function to get FLB state
> + * @flb_objp: Pointer to get the restored FLB object
> + *
> + * Return: 0 if FLB state found and restored, error if no data found
> + */
> +static int iommu_liveupdate_flb_get_incoming(struct iommu_flb_obj **flb_objp)
> +{
> +	int ret;
> +
> +	ret = liveupdate_flb_get_incoming(&iommu_flb, (void **)flb_objp);
> +	if (ret == -ENODATA || ret == -ENOENT || ret == -EOPNOTSUPP)
> +		return ret;
> +
> +	if (ret)
> +		panic("Failed to restore IOMMU Live Update FLB\n");

Please include the error code (`%pe`, ERR_PTR(ret)) in the panic message 
for debugging.

> +
> +	return 0;
> +}
> +
> +/*
> + * The driver of every preserved IOMMU must restore its state. The IOMMU
> + * drivers are initialized before the late initcalls, so preserved IOMMU state
> + * that nobody looked up by now was never restored.
> + */
> +static int __init iommu_liveupdate_assert_restored(void)
> +{
> +	struct iommu_hw_ser *iommu_ser;
> +	struct iommu_flb_obj *flb_obj;
> +	struct kho_block_set_it it;
> +
> +	if (iommu_liveupdate_flb_get_incoming(&flb_obj))
> +		return 0;
> +
> +	mutex_lock(&flb_obj->lock);
> +	iommu_ser_set_for_each(&flb_obj->iommu_set, it, iommu_ser) {
> +		if (!(iommu_ser->hdr.flags & IOMMU_SER_FLAG_INCOMING))
> +			panic("IOMMU 0x%llx has preserved state for live update but was not restored\n",
> +			      iommu_ser->token);
> +	}
> +	mutex_unlock(&flb_obj->lock);
> +
> +	liveupdate_flb_put_incoming(&iommu_flb);
> +	return 0;
> +}
> +late_initcall(iommu_liveupdate_assert_restored);

Let's use late_initcall_sync() here so it is guaranteed to run after all 
late_initcalls, including deferred_probe_initcall()

-- 
Pasha

