Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796429953;
	b=xLY3uN8Ok2SVP0uXVlZJrdv1EqcfwNnmozoPAIcs9PsV4gZuU6KCet56KaThXyxMYuOG
	 cCrh0AR89zMv6pW7flynzdRq0kuYcZq/XQ3Txg6mewmALrrk2ojiMicDhmvNjE0YCxlmD
	 hOpl0CsscpgwG7ltJIuY0GgPqRpi0Otj2Em2UvHe+Qpcne6MKBbHv83jfBqqNgbdLWK6Y
	 QzDfDFq5Esz6lLRmrh6g/x9XpERxwzzGYzW4MB/VOaJCfjSxlujW2bgkk2f9dtKdFqWgw
	 Dx0njc7p05KHpdfXBu18+LHnxabH4b9l++4rOnHRu3MNhxOwR1bg+raVHExKpm1CWFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=odP/ahjIJp2WH5yWMUELgBqJwvvWYawooSkWlt+WLKU=;
	b=18/39TnsGl7Jf592/Os0fcK5E42cNqyJzuLbNDnaBO7Vv7WqWvFQA7KBAq5H0Mk6I6pr
	 SEFaIFIhYsqrOsPsBReOs0SD/7b8kouYXlE3k76KxTBWQKIbbN/q5nACBe+Le16fkvR+W
	 LaiLphKdivaK7MOOw9X9P2/eW+D4vbQmy3Vcoeji/zMRi52gamYtZbCNuSn9GqFxj8vrq
	 mKBncZCvRhf0fvzJLU8y0o7+veUkX9iCxQJ/+MBDaNOgGKPkltCfh3Ypbl0IPH4aHs20J
	 DNSkLHYJNJ8UV/I48lXCFkLv+N+jyj7jI7jGuEBTHEt+5anZaxyE4HhjNouz32if8LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VzhGbF4x;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71F5606A322
	for <iommu@lists.linux.dev>; Sat,  5 Dec 2026 00:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71F5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VzhGbF4x
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so11085ad.1
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 16:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796429952; x=1797034752; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odP/ahjIJp2WH5yWMUELgBqJwvvWYawooSkWlt+WLKU=;
        b=VzhGbF4xzgTjGiUp1+wQDPw/KCKRYLWlxw5/JD0zWyz5PXCzswv/F+fqPL+LeLzh0X
         CGp3Xc0WXgHDVC2z+o+TzBt2or8LUCk5MYR0x+YWWkMxekVHuIKwqhrogwG54x9STY+9
         KqF8qz775aAf5HJ7SyU8LKyYB5lCcPk5pDuTvH3jYiCmGXhKwDSFMJaEFVtGx/qM61DP
         YPTFJPzzL71XZ7K741N7s7YiqhKSYUAE4BB0dQcte8Je74JPUk+c+PpCoAR+bfjocv0K
         eqRRL3noG4E5+VPha9+BYhEfd5NaWDbPF8k/IpNoudjG7KYd7rWSA7vQePMA2zzSHxgW
         4Kqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796429952; x=1797034752;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odP/ahjIJp2WH5yWMUELgBqJwvvWYawooSkWlt+WLKU=;
        b=a4lUUoe3cWv4ittFpUlHu2lKi4aG1NTsJq37eQHCR1VVwMAnBzDOK5AKIH6PbEC6zX
         3E0c9LiswRhVWOY+n2h9HqZojxDH6xH6Lrkx8X2iNlyDzevvRUeWbTa+yk5YIdfxQm0c
         uteg2KLwuitz81Gcf/91orT97e1kll58i0q81E19Z7tC4SVBSZ8jbg75w5MN3S+73Nb3
         XbxyNBjRi+JLMiIjloPgV+9pk/eVaVIINJzlsPj1A5QlJbOmJUbOz40Pywo69KsTijXe
         VwUs+2oDG2bv+FEsBDTUI3y0z0O/pbarE/+9GZsFyDMPxBZUC0nHkFTs/dv/qKmCTx9H
         myyw==
X-Forwarded-Encrypted: i=1; AL+hErELyrvu0ARrM4cCxtfIdHrMINBLzD6n/Qr/U43k8i2FeMNM6o6jHJrqzQ1NlfSSPJ3d/++3ig==@lists.linux.dev
X-Gm-Message-State: AB4q+uGTfYOVusMbi8MBV3mP/FcBHH8zlVl7iFsDoO8ZQXjGjBUQGhPW
	qWjRsEQj3XYplHTEc1ZsUEL7A6z9+gXe/2ABXmGU+kkEdvudAjSMwfm2VsPq+dGyfQ==
X-Gm-Gg: AZFdTZeiv2mp6bgjCuAKNdzQWtbvGqa/rVWVWFVhL84JFG4M0BLLCfFnKsiDHSXv2aJ
	3yqUPPtguwnJuIUlOg7AVzlhPbTv9V7qQeJTpacOn/zTBRFFcZ+rK7t6sTQh09cjIFchFiWPW5r
	jchUT2s1PuEh8pZOYLEt47RHpGLaSaImNK6xI/9lumVrqTe8e8EYX7/4mPvNckH3KX+4ROnMC6p
	kS3bUSm/qjfT7FP7q8vo+a8U9cmsyjH+zaJBSyziXhPh+syIXXwP9V1xIgJLPl671l46m5NkICW
	LdoMw+5/dG50m7zgzpatLUN102hHFs3wfyL37JdhFze54IQM01cGgC+9mphTrmuEOAcwiwrR7j+
	dxBTeohdRWCGJ7+hV59zfZOSeK/26Ql+WxntnPb0TJIqVpejNrl5H5wxKk6u6afIvCvkqyqC49Q
	rx+zuvw3hzRDTXjcKiuoM59PAzdcdXEHvxlwuyMXj7sD+7ZgmU2A+2RYJPC2dQZm7eNiT7E8znf
	nYrok0Ckd1hpr3pV/op6pfIwaxFd4fv754Fo/+S9862D5I9oDHoBDiF233pgjjc37ZfIA69lCHu
	6gYxFGvq81VUwoqym9Kzj2acqcy3uuS5TiO4MHPANKZBkApwWXFeg3KZd9eYKpEU82WFfBbucw6
	uEa0Uid6BhBba/EWmLDOG
X-Received: by 2002:a17:902:fc48:b0:2f1:b8a0:222e with SMTP id d9443c01a7336-2f1f4d47876mr538375ad.26.1796429951334;
        Fri, 04 Dec 2026 16:19:11 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee00sm2513853b3a.18.2026.12.04.16.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:19:10 -0800 (PST)
Date: Sat, 5 Dec 2026 00:19:07 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, David Woodhouse <dwmw2@infradead.org>, 
	Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, David Matlack <dmatlack@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pranjal Shrivastava <praan@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 06/18] iommu: Implement device and IOMMU HW
 preservation
Message-ID: <axNVFkpAuMCfS2r9@google.com>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-7-skhawaja@google.com>
 <9fbbfe18-485d-418d-87c4-57f6d4b2d582@linux.intel.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <9fbbfe18-485d-418d-87c4-57f6d4b2d582@linux.intel.com>

On Fri, Dec 04, 2026 at 02:14:30PM +0800, Baolu Lu wrote:
>On 11/23/26 12:49, Samiullah Khawaja wrote:
>>Add IOMMU ops to preserve/unpreserve the device state handled by the
>>IOMMU driver. This is IOMMU specific state of the device that needs to
>>be preserved for liveupdate. These ops can be implemented by the IOMMU
>>drivers that support preservation of devices that have their IOMMU
>>domains preserved. During device preservation the state of the
>>associated IOMMU is also preserved as dependency.
>>
>>Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
>
>[...]
>
>>diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
>>index 8da858154949..f8837ab1b526 100644
>>--- a/drivers/iommu/iommu.c
>>+++ b/drivers/iommu/iommu.c
>>@@ -18,6 +18,7 @@
>>  #include <linux/errno.h>
>>  #include <linux/host1x_context_bus.h>
>>  #include <linux/iommu.h>
>>+#include <linux/iommu-liveupdate.h>
>>  #include <linux/iommufd.h>
>>  #include <linux/idr.h>
>>  #include <linux/err.h>
>>@@ -71,6 +72,10 @@ struct iommu_group {
>>  	 */
>>  	unsigned int recovery_cnt;
>>  	void *owner;
>>+#ifdef CONFIG_IOMMU_LIVEUPDATE
>>+	/* Group is reserved for a device with live update state */
>>+	bool liveupdate_reserved;
>>+#endif
>>  };
>>  struct group_device {
>>@@ -624,6 +629,19 @@ static struct iommu_domain *pasid_array_entry_to_domain(void *entry)
>>  DEFINE_MUTEX(iommu_probe_device_lock);
>>+#ifdef CONFIG_IOMMU_LIVEUPDATE
>>+static bool iommu_group_liveupdate_reserved(struct iommu_group *group)
>>+{
>>+	lockdep_assert_held(&group->mutex);
>>+	return group->liveupdate_reserved;
>>+}
>>+#else
>>+static inline bool iommu_group_liveupdate_reserved(struct iommu_group *group)
>>+{
>>+	return false;
>>+}
>>+#endif
>>+
>>  static int __iommu_probe_device(struct device *dev, struct list_head *group_list)
>>  {
>>  	struct iommu_group *group;
>>@@ -661,6 +679,11 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
>>  		goto err_put_group;
>>  	}
>>+	if (iommu_group_liveupdate_reserved(group)) {
>>+		ret = -EBUSY;
>>+		goto err_free_gdev;
>>+	}
>>+
>>  	/*
>>  	 * The gdev must be in the list before calling
>>  	 * iommu_setup_default_domain()
>>@@ -697,6 +720,7 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
>>  err_remove_gdev:
>>  	list_del(&gdev->list);
>>+err_free_gdev:
>>  	__iommu_group_free_device(group, gdev);
>>  err_put_group:
>>  	iommu_deinit_device(dev);
>>@@ -3545,6 +3569,40 @@ bool iommu_group_dma_owner_claimed(struct iommu_group *group)
>>  }
>>  EXPORT_SYMBOL_GPL(iommu_group_dma_owner_claimed);
>>+#ifdef CONFIG_IOMMU_LIVEUPDATE
>>+/**
>>+ * iommu_group_reserve_liveupdate() - Reserve a group for live update
>>+ * @group: The group.
>>+ *
>>+ * No other device can be added to a reserved group.
>>+ *
>>+ * Return: 0 on success, -EBUSY if the group is already reserved, or
>>+ * -EOPNOTSUPP if the group doesn't have exactly one device.
>>+ */
>>+int iommu_group_reserve_liveupdate(struct iommu_group *group)
>>+{
>>+	guard(mutex)(&group->mutex);
>>+	if (group->liveupdate_reserved)
>>+		return -EBUSY;
>>+
>>+	if (!list_is_singular(&group->devices))
>>+		return -EOPNOTSUPP;
>>+
>>+	group->liveupdate_reserved = true;
>>+	return 0;
>>+}
>
>The preservation only blocks new devices from joining the group. What
>happens if the preserved device is released, for example by a surprise
>hot-unplug? It appears that the device is gone but its device_ser entry
>stays live, the iommu_ser refcount is leaked.
>
>Is this guaranteed not to happen because vfio keeps the device open? If
>so, perhaps add a WARN_ON() in the release path when the device
>still has preserved state?

Yes, the device is not removed as vfio keeps the device open. I will add
a WARN_ON() in the release path.
>
>>+
>>+/**
>>+ * iommu_group_unreserve_liveupdate() - Drop the live update reservation
>>+ * @group: The group.
>>+ */
>>+void iommu_group_unreserve_liveupdate(struct iommu_group *group)
>>+{
>>+	guard(mutex)(&group->mutex);
>>+	group->liveupdate_reserved = false;
>>+}
>>+#endif
>>+
>>  static void iommu_remove_dev_pasid(struct device *dev, ioasid_t pasid,
>>  				   struct iommu_domain *domain)
>>  {
>>diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
>>index a98f16d11727..06234f9c604b 100644
>>--- a/drivers/iommu/liveupdate.c
>>+++ b/drivers/iommu/liveupdate.c
>>@@ -43,6 +43,9 @@
>>  #include <linux/kexec_handover.h>
>>  #include <linux/kho_block.h>
>>  #include <linux/liveupdate.h>
>>+#include <linux/pci.h>
>>+
>>+#include "iommu-priv.h"
>>  /**
>>   * struct iommu_ser_set - Set of serialized objects of one type
>>@@ -358,3 +361,185 @@ void iommu_unpreserve_domain(struct iommu_domain *domain)
>>  	liveupdate_flb_put_outgoing(&iommu_flb);
>>  }
>>  EXPORT_SYMBOL_GPL(iommu_unpreserve_domain);
>>+
>>+static int iommu_preserve_locked(struct iommu_device *iommu,
>>+				 struct iommu_flb_obj *flb_obj)
>>+{
>>+	struct iommu_hw_ser *iommu_hw_ser;
>>+	int ret;
>>+
>>+	if (!iommu->ops->preserve || !iommu->ops->unpreserve)
>>+		return -EOPNOTSUPP;
>
>
>nit: The only caller has already checked these ops. The same for
>WARN_ON_ONCE() in iommu_unpreserve_locked(). Both can be dropped.

Will do.
>
>>+
>>+	lockdep_assert_held(&flb_obj->lock);
>>+	if (iommu->iommu_ser) {
>>+		iommu->iommu_ser->hdr.ref_count++;
>>+		return 0;
>>+	}
>>+
>>+	iommu_hw_ser = iommu_ser_set_alloc(&flb_obj->iommu_set);
>>+	if (IS_ERR(iommu_hw_ser))
>>+		return PTR_ERR(iommu_hw_ser);
>>+
>>+	ret = iommu->ops->preserve(iommu, iommu_hw_ser);
>>+	if (ret) {
>>+		iommu_hw_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
>>+		return ret;
>>+	}
>>+
>>+	iommu->iommu_ser = iommu_hw_ser;
>>+	return ret;
>>+}
>>+
>>+static void iommu_unpreserve_locked(struct iommu_device *iommu,
>>+				    struct iommu_flb_obj *flb_obj)
>>+{
>>+	struct iommu_hw_ser *iommu_hw_ser = iommu->iommu_ser;
>>+
>>+	lockdep_assert_held(&flb_obj->lock);
>>+	if (WARN_ON(!iommu_hw_ser))
>>+		return;
>>+
>>+	if (WARN_ON_ONCE(!iommu->ops->preserve ||
>>+			 !iommu->ops->unpreserve))
>>+		return;
>>+
>>+	iommu_hw_ser->hdr.ref_count--;
>>+	if (iommu_hw_ser->hdr.ref_count)
>>+		return;
>>+
>>+	iommu->iommu_ser = NULL;
>>+	iommu->ops->unpreserve(iommu, iommu_hw_ser);
>>+	iommu_hw_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
>>+}
>>+
>>+/**
>>+ * iommu_preserve_device() - Preserve device state across live update
>>+ * @domain: Associated IOMMU domain
>>+ * @dev: Device to preserve
>>+ * @dma_owner_token: Token to identify DMA owner of this device
>>+ *
>>+ * Return: 0 on success, or negative error code.
>>+ */
>>+int iommu_preserve_device(struct iommu_domain *domain,
>>+			  struct device *dev, u64 dma_owner_token)
>>+{
>>+	struct iommu_device_ser *device_ser;
>>+	struct iommu_flb_obj *flb_obj;
>>+	struct dev_iommu *iommu;
>>+	struct pci_dev *pdev;
>>+	int ret;
>>+
>>+	if (!dev_is_pci(dev))
>>+		return -EOPNOTSUPP;
>>+
>>+	if (!iommu_group_dma_owner_claimed(dev->iommu_group))
>>+		return -EINVAL;
>>+
>>+	if (iommu_get_domain_for_dev(dev) != domain)
>>+		return -EINVAL;
>
>It's better to check dma ownership and domain with group->mutex locked.
>Perhaps move them to iommu_group_reserve_liveupdate()?

Agreed. Will move this to the reserve_liveupdate().
>
>>+
>>+	pdev = to_pci_dev(dev);
>>+	iommu = dev->iommu;
>>+	if (!iommu->iommu_dev->ops->preserve_device ||
>>+	    !iommu->iommu_dev->ops->unpreserve_device ||
>>+	    !iommu->iommu_dev->ops->preserve ||
>>+	    !iommu->iommu_dev->ops->unpreserve)
>>+		return -EOPNOTSUPP;
>
>nit: how aobut
>
>	const struct iommu_ops *ops = dev_iommu_ops(dev);
>	if (!ops->preserve_device || !ops->unpreserve_device ||
>	    !ops->preserve || !ops->unpreserve)
>		return -EOPNOTSUPP;
>
>?

Looks great. I will update this.
>
>>+
>>+	ret = iommu_group_reserve_liveupdate(dev->iommu_group);
>>+	if (ret)
>>+		return ret;
>>+
>>+	ret = liveupdate_flb_get_outgoing(&iommu_flb, (void **)&flb_obj);
>>+	if (ret)
>>+		goto out_unreserve;
>>+
>>+	mutex_lock(&flb_obj->lock);
>>+	if (!domain->domain_ser) {
>>+		ret = -EINVAL;
>>+		goto out_unlock;
>>+	}
>>+
>>+	device_ser = iommu_ser_set_alloc(&flb_obj->device_set);
>>+	if (IS_ERR(device_ser)) {
>>+		ret = PTR_ERR(device_ser);
>>+		goto out_unlock;
>>+	}
>>+
>>+	ret = iommu_preserve_locked(iommu->iommu_dev, flb_obj);
>>+	if (ret) {
>>+		device_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
>>+		goto out_unlock;
>>+	}
>>+
>>+	device_ser->attachment.domain_phys = virt_to_phys(domain->domain_ser);
>>+	device_ser->iommu_phys = virt_to_phys(iommu->iommu_dev->iommu_ser);
>>+	device_ser->devid = pci_dev_id(pdev);
>>+	device_ser->pci_domain_nr = pci_domain_nr(pdev->bus);
>>+	device_ser->dma_owner_token = dma_owner_token;
>>+
>>+	ret = iommu->iommu_dev->ops->preserve_device(dev, device_ser);
>>+	if (ret) {
>>+		device_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
>>+		iommu_unpreserve_locked(iommu->iommu_dev, flb_obj);
>>+		goto out_unlock;
>>+	}
>>+
>>+	WRITE_ONCE(dev->iommu->device_ser, device_ser);
>>+
>>+out_unlock:
>>+	mutex_unlock(&flb_obj->lock);
>>+	liveupdate_flb_put_outgoing(&iommu_flb);
>>+out_unreserve:
>>+	if (ret)
>>+		iommu_group_unreserve_liveupdate(dev->iommu_group);
>>+	return ret;
>>+}
>>+EXPORT_SYMBOL_GPL(iommu_preserve_device);
>>+
>>+/**
>>+ * iommu_unpreserve_device() - Unpreserve device state
>>+ * @dev: Device to unpreserve
>>+ */
>>+void iommu_unpreserve_device(struct device *dev)
>>+{
>>+	struct iommu_device_ser *iommu_device_ser;
>>+	struct iommu_flb_obj *flb_obj;
>>+	struct dev_iommu *iommu;
>>+	int ret;
>>+
>>+	if (!dev_is_pci(dev))
>>+		return;
>>+
>>+	if (!iommu_group_dma_owner_claimed(dev->iommu_group))
>>+		return;
>
>Nit: iommu_unpreserve_device() is supposed to be called in
>preserve_device failure path or after a successful perserve_device().
>
>How could above checks be true? If these ever trigger, the preserved
>state leaks silently and the group stays reserved forever.Perhaps drop
>these checks, or at least make it a WARN_ON()?

All your points are valid and yes I will make it a WARN_ON().
>
>>+
>>+	iommu = dev->iommu;
>>+	if (WARN_ON(!iommu->iommu_dev->ops->unpreserve_device ||
>>+		    !iommu->iommu_dev->ops->unpreserve))
>>+		return;
>>+
>>+	ret = liveupdate_flb_get_outgoing(&iommu_flb, (void **)&flb_obj);
>>+	if (WARN_ON(ret))
>>+		return;
>>+
>>+	mutex_lock(&flb_obj->lock);
>>+	iommu_device_ser = dev_iommu_preserved_state(dev);
>>+	if (WARN_ON(!iommu_device_ser)) {
>>+		ret = -ENOENT;
>>+		goto out_unlock;
>>+	}
>>+
>>+	iommu_device_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
>>+	iommu->iommu_dev->ops->unpreserve_device(dev, iommu_device_ser);
>
>Nit: the driver callback gets an entry that is already marked DELETED.
>Call ->unpreserve_device() first and then set the flag, the same order
>as in iommu_unpreserve_locked().

Agreed. Will update.
>
>>+	WRITE_ONCE(dev->iommu->device_ser, NULL);
>>+
>>+	iommu_unpreserve_locked(iommu->iommu_dev, flb_obj);
>>+out_unlock:
>>+	mutex_unlock(&flb_obj->lock);
>>+	liveupdate_flb_put_outgoing(&iommu_flb);
>>+	if (!ret)
>>+		iommu_group_unreserve_liveupdate(dev->iommu_group);
>>+}
>>+EXPORT_SYMBOL_GPL(iommu_unpreserve_device);
>>diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
>>index caa9778eee2d..2d49885b9fcd 100644
>>--- a/include/linux/iommu-liveupdate.h
>>+++ b/include/linux/iommu-liveupdate.h
>>@@ -8,6 +8,7 @@
>>  #ifndef _LINUX_IOMMU_LIVEUPDATE_H
>>  #define _LINUX_IOMMU_LIVEUPDATE_H
>>+#include <linux/device.h>
>>  #include <linux/iommu.h>
>>  #include <linux/liveupdate.h>
>>  #include <linux/kho/abi/iommu.h>
>>@@ -15,8 +16,58 @@
>>  #ifdef CONFIG_IOMMU_LIVEUPDATE
>>  int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler);
>>  void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler);
>>+
>>+/**
>>+ * dev_iommu_has_preserved_state() - Check if a device has live update state
>>+ * @dev: Target device
>>+ *
>>+ * Unlike dev_iommu_preserved_state() and dev_iommu_restored_state(), this does
>>+ * not dereference the serialized state, so it is safe to call without holding
>>+ * a reference on the live update FLB.
>>+ *
>>+ * Return: true if @dev has preserved (outgoing) or restored (incoming) state.
>>+ */
>>+static inline bool dev_iommu_has_preserved_state(struct device *dev)
>>+{
>>+	return dev->iommu && READ_ONCE(dev->iommu->device_ser);
>>+}
>
>Is this used anywhere? I couldn't find a caller in the tree. Clean it
>up?

I will remove this.
>
>>+
>>+/**
>>+ * dev_iommu_preserved_state() - Get preserved state of a device
>>+ * @dev: Target device
>>+ *
>>+ * Return: Pointer to preserved device state, or NULL if not preserved.
>>+ */
>>+static inline void *dev_iommu_preserved_state(struct device *dev)
>>+{
>>+	struct iommu_device_ser *ser;
>>+
>>+	if (!dev->iommu)
>>+		return NULL;
>>+
>>+	ser = READ_ONCE(dev->iommu->device_ser);
>>+	if (ser && !(ser->hdr.flags & IOMMU_SER_FLAG_INCOMING))
>>+		return ser;
>>+
>>+	return NULL;
>>+}
>
>nit: why not returning "struct iommu_device_ser *" instead of "void *"?

I will update this and return struct iommu_device_ser *.
>
>>+
>>  int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser);
>>  void iommu_unpreserve_domain(struct iommu_domain *domain);
>>+int iommu_preserve_device(struct iommu_domain *domain,
>>+			  struct device *dev, u64 dma_owner_token);
>>+void iommu_unpreserve_device(struct device *dev);
>>+
>>+/**
>>+ * iommu_preserved_state() - Get preserved state of an IOMMU instance
>>+ * @iommu: IOMMU hardware instance
>>+ *
>>+ * Return: Pointer to preserved state, or NULL if not preserved.
>>+ */
>>+static inline void *iommu_preserved_state(struct iommu_device *iommu)
>>+{
>>+	return iommu->iommu_ser;
>>+}
>
>READ_ONCE()/WRITE_ONCE() used for dev->iommu->device_ser, but not here.
>Please handle it consistently.

Will update.
>
>>  #else
>>  static inline int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler)
>>  {
>>@@ -27,6 +78,16 @@ static inline void iommu_liveupdate_unregister_flb(struct liveupdate_file_handle
>>  {
>>  }
>>+static inline bool dev_iommu_has_preserved_state(struct device *dev)
>>+{
>>+	return false;
>>+}
>>+
>>+static inline void *dev_iommu_preserved_state(struct device *dev)
>>+{
>>+	return NULL;
>>+}
>>+
>>  static inline int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser)
>>  {
>>  	return -EOPNOTSUPP;
>>@@ -35,5 +96,20 @@ static inline int iommu_preserve_domain(struct iommu_domain *domain, struct iomm
>>  static inline void iommu_unpreserve_domain(struct iommu_domain *domain)
>>  {
>>  }
>>+
>>+static inline int iommu_preserve_device(struct iommu_domain *domain,
>>+					struct device *dev, u64 dma_owner_token)
>>+{
>>+	return -EOPNOTSUPP;
>>+}
>>+
>>+static inline void iommu_unpreserve_device(struct device *dev)
>>+{
>>+}
>>+
>>+static inline void *iommu_preserved_state(struct iommu_device *iommu)
>>+{
>>+	return NULL;
>>+}
>>  #endif
>>  #endif /* _LINUX_IOMMU_LIVEUPDATE_H */
>>diff --git a/include/linux/iommu.h b/include/linux/iommu.h
>>index 77f78c88c627..c44f7d1c8498 100644
>>--- a/include/linux/iommu.h
>>+++ b/include/linux/iommu.h
>>@@ -684,6 +684,10 @@ __iommu_copy_struct_to_user(const struct iommu_user_data *dst_data,
>>   *               resources shared/passed to user space IOMMU instance. Associate
>>   *               it with a nesting @parent_domain. It is required for driver to
>>   *               set @viommu->ops pointing to its own viommu_ops
>>+ * @preserve_device: Preserve state of a device for liveupdate.
>>+ * @unpreserve_device: Unpreserve state that was preserved earlier.
>>+ * @preserve: Preserve state of iommu translation hardware for liveupdate.
>>+ * @unpreserve: Unpreserve state of iommu that was preserved earlier.
>>   * @owner: Driver module providing these ops
>>   * @identity_domain: An always available, always attachable identity
>>   *                   translation.
>>@@ -740,6 +744,13 @@ struct iommu_ops {
>>  			   struct iommu_domain *parent_domain,
>>  			   const struct iommu_user_data *user_data);
>>+#ifdef CONFIG_IOMMU_LIVEUPDATE
>>+	int (*preserve_device)(struct device *dev, struct iommu_device_ser *device_ser);
>>+	void (*unpreserve_device)(struct device *dev, struct iommu_device_ser *device_ser);
>>+	int (*preserve)(struct iommu_device *iommu, struct iommu_hw_ser *iommu_ser);
>>+	void (*unpreserve)(struct iommu_device *iommu, struct iommu_hw_ser *iommu_ser);
>>+#endif
>
>nit: How about preserve_iommu/unpreserve_iommu, to match
>preserve_device/unpreserve_device?

Yes that looks good. I will update this.
>
>>+
>>  	const struct iommu_domain_ops *default_domain_ops;
>>  	struct module *owner;
>>  	struct iommu_domain *identity_domain;
>>@@ -829,6 +840,7 @@ struct iommu_domain_ops {
>>   * @singleton_group: Used internally for drivers that have only one group
>>   * @max_pasids: number of supported PASIDs
>>   * @ready: set once iommu_device_register() has completed successfully
>>+ * @iommu_ser: preserved iommu state of outgoing kernel for liveupdate.
>>   */
>>  struct iommu_device {
>>  	struct list_head list;
>>@@ -838,6 +850,10 @@ struct iommu_device {
>>  	struct iommu_group *singleton_group;
>>  	u32 max_pasids;
>>  	bool ready;
>>+
>>+#ifdef CONFIG_IOMMU_LIVEUPDATE
>>+	struct iommu_hw_ser *iommu_ser;
>>+#endif
>>  };
>>  /**
>>@@ -877,6 +893,8 @@ struct iommu_fault_param {
>>   * @pci_32bit_workaround: Limit DMA allocations to 32-bit IOVAs
>>   * @require_direct: device requires IOMMU_RESV_DIRECT regions
>>   * @shadow_on_flush: IOTLB flushes are used to sync shadow tables
>>+ * @device_ser: preserved (outgoing) or restored (incoming) liveupdate state
>>+ *		of this device
>>   *
>>   * TODO: migrate other per device data pointers under iommu_dev_data, e.g.
>>   *	struct iommu_group	*iommu_group;
>>@@ -892,6 +910,9 @@ struct dev_iommu {
>>  	u32				pci_32bit_workaround:1;
>>  	u32				require_direct:1;
>>  	u32				shadow_on_flush:1;
>>+#ifdef CONFIG_IOMMU_LIVEUPDATE
>>+	struct iommu_device_ser		*device_ser;
>>+#endif
>>  };
>>  int iommu_device_register(struct iommu_device *iommu,
>
>Thanks,
>baolu

Thanks,
Sami
