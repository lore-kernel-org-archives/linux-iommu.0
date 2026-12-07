Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677584;
	b=2HdUqsVzE2s+O6XLLOITpFbCBQIFsUivCilfqizrITJ3oa3pUheK3ypuRtqELwcxnTEb
	 +6Ts1BjAj0Gm3BKhzyxXC9784jppOyaFQIZROMnb1bgSGUMIiz3aOrnNcKWgKS+MRbMaV
	 SCsbpUrLwl9OPbq3Mhh/NO0JfF8wpl3e6xEo++xu44kflITzYOmc7Glr7igMT5A9Xz1f4
	 1oNia9ozG9dgXFdN6fSCLFnT7H/72cPctp7zdx6AyPDDgalb/Tmm/3T++DycythtG4n7L
	 lQ/AcTKGhvCNBZrl9wAGbOWBkVEdZhbvEO81mp4fpWzcHG9zicLnxSpM4dXjJFiB82w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8HW+zXJ61z8Ss6UxC+EKeJz3bQSlq2Aj0yMwMGa2h30=;
	b=gxji0Vdbq9PJRE44esHlFAFG4nf0/wvxMzQpQlmNyfLzi3Oml4/BKHgDVaWGFx3PAu19
	 7oPRLjbU9yV7d/GPLj5aoQoWsz6TEjkGGyEP5Lr3ar5KchJQVC9adoT8ceXmAx/7qXq6M
	 NNAdsklH0xvbBu6QmdU7uAJ18hsNrPj5xlRCnWoKNh0s+R+sWiTDcW1gFyXJDhrFf5P90
	 IX4nHBSoubZqnP0lIyo8ChIBKrIgTeqo5k+xgY8xlROE/DVUQ3Q9YiU30tyY+eoGBNBZ6
	 HjDZOnTcuSYQuoZ6XjJwRGmQP8OiWKZFk/pB/Dal6f+t8r/cHDR7ALe9luRv3uaEL8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZAJ7QQop;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B4B606A32F
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 21:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B4B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZAJ7QQop
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so2415ad.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 13:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796677583; x=1797282383; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8HW+zXJ61z8Ss6UxC+EKeJz3bQSlq2Aj0yMwMGa2h30=;
        b=ZAJ7QQopFnZC/UvLQB1kiMcXEItOQ62PfaOrfjxtORSVvzr7qYHhpI8uE9VjYqzdnZ
         go07swSwaZ3vM3a97p46qieJXQLFUKisb9t78ZDxoqW8P0d5x8S6qj3PcRf/6lb2JEYR
         VQH7SLDzlg6p2HlVP7E4gEi1Xdg2ytmsmqithEOCCv3IqzOF2sWLyPBnut9l78BqMWA6
         FHTEjBghn9s1CDQe8ErCoAl9J2rIPMxIDajPuyFIVzVjTog1Y2OxrITdG3QJ41UqQaTp
         mtpXiRsDDJTjNt60qpf2R/n15hVhtWS9Ox/uPbTZ7VvLiMU762aEsU85d9NG3G1mg56W
         p9gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677583; x=1797282383;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HW+zXJ61z8Ss6UxC+EKeJz3bQSlq2Aj0yMwMGa2h30=;
        b=otsDSi1JTppSNEZepWVVRMrr4zPa7r5ugkkllX9PFe6IBFyfriK9V7oVZ/7WJfL+EJ
         cn0nFgi0q3BY86Ewy4PPs5t2xPb9dnh8GDjlcYYgHx+57VXwjIke6AZG+z/slCZK+75F
         HcVDn3j5p7wm9/iiR0O8L9uGKKSB3ScLfbDzZkZJLcXHLiY45/RxeMhjXkfurs/N6Gzr
         kf2F1hTOXhDYveMPU3V9JS0xJR2HnWgt3X7czy8e8nybfKL1WQHcjtC/evLzq9htch/X
         mAtJtJF28zraA5qaZwIuq/NM6md2dgpgpp7IkixePKC/mfw7OokS0mrCg4sYu/CuyyNL
         7Sgw==
X-Forwarded-Encrypted: i=1; AL+hErHJRm/6/04CIynmHUyl03dORNIMzIbapjWY+gSEKHpUl5RTFWTgpaHeb/YDXlw+zx/Ijt/E4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEAIcbZsF5MB37SfgUeyukYzQ7jLuJ7rJaBknmNUm1ThLTtiRnA
	DanQdTHS0ESO4Z+VuwWH9e6aIWXayI0PjM5QR1tKUjuXNU55BH7FSRvp1zKDI+BfhQ==
X-Gm-Gg: AZFdTZfLxClmGSny0IrO46vTJQ5fyPgjCkYEWBYjZjcXTAU8myuJqP23rxJPIzbyaAC
	8ffDSgHf0SzNBUErvrLNZ/daBqtPW9tKc7vWPoOW2Zou5GoAGzhky5uG5kCApkitoAEKrsQ7NsN
	f2EBJV9D0WE301OYvG24Bm0K/OUaM9k9X++/0C/PewiDBNots2e1rWl31+3FDHvZKT6SQtmsqNj
	NGcQU3ePXkerwWbFZ2aJzlY1Q8FUKBEZ2BFgiU3aHMTORVHlXJL/1Mmd13nHz6UnHSidjUKIZE+
	2oMPpQvlVIETM5KM6U/GsSx6y8Gw0BgnyDtHSNjOKzfAcPfIlWHDwcH8F+WHNcwXOyXcmNLRfBM
	HqxkreCjZelA+tQChuthopTG1kzGEcY396bLPJXmK60vKZEdTg6N3wB68Fj7B1cQ2rPFe/uWfIJ
	GXYFlyTVbxiyz//V2YptlAprHmeXoqfF19F5p2FgO6VqrCVo23Q5Wedb7G3/cFLVffFx8SzDQEA
	fFO/IZh2R0cEEyRaxlKsQtG3wK2AJDlfF525h/l+jL1RLQvZboTG1no7SewT5owgEYY5wnnz6W+
	1ZLg+zEoCnlHD5ccpUUOJp5CehikdPYwTF6dlT/tRi6eVjFOADN2xFOp4cF6dY2tDuzUvmE/k/V
	i2ypdKXtxSHcNlZPzQ80j
X-Received: by 2002:a17:903:2f44:b0:2f1:b8a0:2230 with SMTP id d9443c01a7336-2f401e9f1e4mr110915ad.28.1796677582365;
        Mon, 07 Dec 2026 13:06:22 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3ec89f21fsm10612155ad.71.2026.12.07.13.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:06:21 -0800 (PST)
Date: Mon, 7 Dec 2026 21:06:18 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, David Woodhouse <dwmw2@infradead.org>, 
	Pranjal Shrivastava <praan@google.com>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
	Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, David Matlack <dmatlack@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vipin Sharma <vipinsh@google.com>, 
	Ankit Soni <Ankit.Soni@amd.com>, Nicolin Chen <nicolinc@nvidia.com>, 
	John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 17/18] iommufd: Add APIs to preserve/unpreserve a vfio
 cdev
Message-ID: <axcRF0m4koViZF6K@google.com>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-18-skhawaja@google.com>
 <ba6e9695-51ae-4b9b-a10f-1257d69bb569@linux.intel.com>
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
In-Reply-To: <ba6e9695-51ae-4b9b-a10f-1257d69bb569@linux.intel.com>

On Sat, Dec 05, 2026 at 10:19:13AM +0800, Baolu Lu wrote:
>On 11/23/2026 12:49 PM, Samiullah Khawaja wrote:
>>Add APIs that can be used to preserve and unpreserve a vfio cdev. Use
>>the APIs exported by the IOMMU core to preserve/unpreserve device.
>>
>>The LUO token of the preserved iommufd is fetched and returned back to
>>the caller as that can be used during restore to get the restored
>>iommufd.
>>
>>Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
>>Reviewed-by: Pranjal Shrivastava <praan@google.com>
>>---
>>  drivers/iommu/iommufd/device.c          | 154 ++++++++++++++++++++++++
>>  drivers/iommu/iommufd/iommufd_private.h |   3 +
>>  drivers/iommu/iommufd/liveupdate.c      |  26 ++++
>>  include/linux/iommufd.h                 |  27 +++++
>>  4 files changed, 210 insertions(+)
>>
>>diff --git a/drivers/iommu/iommufd/device.c b/drivers/iommu/iommufd/device.c
>>index 1b0bdf57ac8a..ebfc96445f71 100644
>>--- a/drivers/iommu/iommufd/device.c
>>+++ b/drivers/iommu/iommufd/device.c
>>@@ -2,6 +2,7 @@
>>  /* Copyright (c) 2021-2022, NVIDIA CORPORATION & AFFILIATES
>>   */
>>  #include <linux/iommu.h>
>>+#include <linux/iommu-liveupdate.h>
>>  #include <linux/iommufd.h>
>>  #include <linux/pci-ats.h>
>>  #include <linux/slab.h>
>>@@ -686,6 +687,10 @@ int iommufd_hw_pagetable_attach(struct iommufd_hw_pagetable *hwpt,
>>  	int rc;
>>  	mutex_lock(&igroup->lock);
>>+	if (iommufd_device_is_preserved(idev)) {
>>+		rc = -EBUSY;
>>+		goto err_unlock;
>>+	}
>>  	attach = xa_cmpxchg(&igroup->pasid_attach, pasid, NULL,
>>  			    XA_ZERO_ENTRY, GFP_KERNEL);
>>@@ -869,6 +874,10 @@ iommufd_device_do_replace(struct iommufd_device *idev, ioasid_t pasid,
>>  	int rc;
>>  	mutex_lock(&igroup->lock);
>>+	if (iommufd_device_is_preserved(idev)) {
>>+		rc = -EBUSY;
>>+		goto err_unlock;
>>+	}
>>  	attach = xa_load(&igroup->pasid_attach, pasid);
>>  	if (!attach) {
>>@@ -1135,6 +1144,9 @@ void iommufd_device_detach(struct iommufd_device *idev, ioasid_t pasid)
>>  {
>>  	struct iommufd_hw_pagetable *hwpt;
>>+	if (pasid == IOMMU_NO_PASID)
>>+		iommufd_device_unpreserve(idev);
>
>Could you add a comment explaining why detaching IOMMU_NO_PASID silently
>unpreserves the device?
>
>>+
>>  	hwpt = iommufd_hw_pagetable_detach(idev, pasid);
>
>This also races with iommufd_device_preserve(). igroup->lock is dropped
>between iommufd_device_unpreserve() and iommufd_hw_pagetable_detach(),
>so a concurrent iommufd_device_preserve() can slip into that window, see
>the device still attached, and succeed. The device then ends up detached
>while still marked as preserved.

In the normal case the preservation is only triggered by vfio, which
holds the dev_set lock and doesn't allow detach while the device is
preserved. This is here only to do the cleanup if the preservation was
triggered by the selftest.

To make it robust, I will move this into the hwpt detach function and
call iommufd_device_unpreserve_locked(), a locked variant, in there. I
will also add a comment there as you mentioned above.
>
>>  	if (!hwpt)
>>  		return;
>>@@ -1749,3 +1761,145 @@ int iommufd_get_hw_info(struct iommufd_ucmd *ucmd)
>>  	iommufd_put_object(ucmd->ictx, &idev->obj);
>>  	return rc;
>>  }
>>+
>>+#ifdef CONFIG_IOMMU_LIVEUPDATE
>>+static bool _iommufd_device_has_pasid_attachments(struct iommufd_device *idev)
>>+{
>>+	struct iommufd_group *igroup = idev->igroup;
>>+	unsigned long start = IOMMU_NO_PASID;
>>+
>>+	if (xa_find_after(&igroup->pasid_attach, &start, UINT_MAX, XA_PRESENT))
>>+		return true;
>>+
>>+	return false;
>
>Nit: this can simply be
>
>        return xa_find_after(...) != NULL;
>
>?

Agreed. I will update this.
>
>Also, how about dropping the leading underscore. There is no non-
>underscore version of this helper.

Will update this also.
>
>>+}
>>+
>>+/**
>>+ * iommufd_device_preserve() - Preserve an iommufd device across live update
>>+ * @s: Live update session
>>+ * @idev: Target iommufd device
>>+ * @iommufd_tokenp: Pointer to store outgoing iommufd token
>>+ *
>>+ * Return: 0 on success, or negative error code.
>>+ */
>>+int iommufd_device_preserve(struct liveupdate_session *s,
>>+			    struct iommufd_device *idev,
>>+			    u64 *iommufd_tokenp)
>>+{
>>+	struct iommufd_hwpt_paging *hwpt_paging;
>>+	struct iommufd_hw_pagetable *hwpt;
>>+	struct iommufd_attach *attach;
>>+	struct iommufd_group *igroup;
>>+	int ret;
>>+
>>+	if (!idev)
>>+		return -EINVAL;
>>+
>>+	if (iommufd_device_is_noiommu(idev))
>>+		return -EOPNOTSUPP;
>>+
>>+	igroup = idev->igroup;
>>+	mutex_lock(&igroup->lock);
>>+	if (idev->liveupdate_preserved) {
>>+		ret = -EBUSY;
>>+		goto out;
>>+	}
>>+
>>+	if (_iommufd_device_has_pasid_attachments(idev)) {
>>+		ret = -EOPNOTSUPP;
>>+		goto out;
>>+	}
>>+
>>+	attach = xa_load(&igroup->pasid_attach, IOMMU_NO_PASID);
>>+	if (!attach) {
>>+		ret = -ENOENT;
>>+		goto out;
>>+	}
>>+
>>+	if (!xa_load(&attach->device_array, idev->obj.id)) {
>>+		ret = -ENOENT;
>>+		goto out;
>>+	}
>>+
>>+	hwpt = attach->hwpt;
>>+	if (!hwpt_is_paging(hwpt)) {
>>+		ret = -EOPNOTSUPP;
>>+		goto out;
>>+	}
>>+
>>+	hwpt_paging = to_hwpt_paging(hwpt);
>>+	ret = liveupdate_get_token_outgoing(s, idev->ictx->file, iommufd_tokenp);
>>+	if (ret)
>>+		goto out;
>>+
>>+	if (!hwpt_paging->liveupdate_preserved) {
>>+		ret = -EINVAL;
>>+		goto out;
>>+	}
>>+
>>+	ret = iommu_preserve_device(hwpt_paging->common.domain,
>>+				    idev->dev,
>>+				    *iommufd_tokenp);
>>+
>>+	if (!ret)
>>+		idev->liveupdate_preserved = true;
>>+out:
>>+	mutex_unlock(&igroup->lock);
>>+	return ret;
>>+}
>>+EXPORT_SYMBOL_NS_GPL(iommufd_device_preserve, "IOMMUFD");
>>+
>>+/**
>>+ * iommufd_device_unpreserve() - Unpreserve an iommufd device
>>+ * @idev: Target iommufd device
>>+ */
>>+void iommufd_device_unpreserve(struct iommufd_device *idev)
>>+{
>>+	struct iommufd_hwpt_paging *hwpt_paging;
>>+	struct iommufd_hw_pagetable *hwpt;
>>+	struct iommufd_attach *attach;
>>+	struct iommufd_group *igroup;
>>+
>>+	if (!idev)
>>+		return;
>>+
>>+	igroup = idev->igroup;
>>+	mutex_lock(&igroup->lock);
>>+	if (!idev->liveupdate_preserved)
>>+		goto out;
>>+
>>+	attach = xa_load(&igroup->pasid_attach, IOMMU_NO_PASID);
>>+	if (!attach) {
>>+		WARN(1, "IOMMU_NO_PASID attachment not found");
>>+		goto out;
>>+	}
>>+
>>+	hwpt = attach->hwpt;
>>+	if (WARN(!hwpt_is_paging(hwpt), "Attached HWPT is not a paging HWPT"))
>>+		goto out;
>>+
>>+	hwpt_paging = to_hwpt_paging(hwpt);
>>+	if (!hwpt_paging->liveupdate_preserved) {
>>+		WARN(1, "Attached domain is not preserved");
>>+		goto out;
>>+	}
>>+
>>+	iommu_unpreserve_device(idev->dev);
>>+	idev->liveupdate_preserved = false;
>>+out:
>>+	mutex_unlock(&igroup->lock);
>>+}
>>+EXPORT_SYMBOL_NS_GPL(iommufd_device_unpreserve, "IOMMUFD");
>>+
>>+/**
>>+ * iommufd_device_is_preserved() - Check if an iommufd device is preserved
>>+ * @idev: Target iommufd device
>>+ *
>>+ * Return: true if preserved, false otherwise.
>>+ */
>>+bool iommufd_device_is_preserved(struct iommufd_device *idev)
>>+{
>>+	return idev && idev->liveupdate_preserved;
>>+}
>>+EXPORT_SYMBOL_NS_GPL(iommufd_device_is_preserved, "IOMMUFD");
>>+#endif
>
>[...]
>
>>diff --git a/include/linux/iommufd.h b/include/linux/iommufd.h
>>index 3087f5b2def8..1ad2a21cfcdf 100644
>>--- a/include/linux/iommufd.h
>>+++ b/include/linux/iommufd.h
>>@@ -9,6 +9,7 @@
>>  #include <linux/err.h>
>>  #include <linux/errno.h>
>>  #include <linux/iommu.h>
>>+#include <linux/liveupdate.h>
>
>Nit: Would a forward declaration of "struct liveupdate_session;" be
>enough here? There seems to be no need to pull liveupdate.h into every
>user of linux/iommufd.h.

Agreed. Will update this.
>
>>  #include <linux/refcount.h>
>>  #include <linux/types.h>
>>  #include <linux/xarray.h>
>>@@ -215,6 +216,14 @@ int iommufd_access_rw(struct iommufd_access *access, unsigned long iova,
>>  int iommufd_vfio_compat_ioas_get_id(struct iommufd_ctx *ictx, u32 *out_ioas_id);
>>  int iommufd_vfio_compat_ioas_create(struct iommufd_ctx *ictx);
>>  int iommufd_vfio_compat_set_no_iommu(struct iommufd_ctx *ictx);
>>+
>>+#ifdef CONFIG_IOMMU_LIVEUPDATE
>>+int iommufd_device_preserve(struct liveupdate_session *s,
>>+			    struct iommufd_device *idev,
>>+			    u64 *iommufd_tokenp);
>>+void iommufd_device_unpreserve(struct iommufd_device *idev);
>>+bool iommufd_device_is_preserved(struct iommufd_device *idev);
>>+#endif
>>  #else /* !CONFIG_IOMMUFD */
>>  static inline struct iommufd_ctx *iommufd_ctx_from_file(struct file *file)
>>  {
>>@@ -399,4 +408,22 @@ static inline void iommufd_viommu_destroy_mmap(struct iommufd_viommu *viommu,
>>  {
>>  	_iommufd_destroy_mmap(viommu->ictx, &viommu->obj, offset);
>>  }
>>+
>>+#if !IS_ENABLED(CONFIG_IOMMU_LIVEUPDATE) || !IS_ENABLED(CONFIG_IOMMUFD)
>>+static inline int iommufd_device_preserve(struct liveupdate_session *s,
>>+					  struct iommufd_device *idev,
>>+					  u64 *iommufd_tokenp)
>>+{
>>+	return -EOPNOTSUPP;
>>+}
>>+
>>+static inline void iommufd_device_unpreserve(struct iommufd_device *idev)
>>+{
>>+}
>>+
>>+static inline bool iommufd_device_is_preserved(struct iommufd_device *idev)
>>+{
>>+	return false;
>>+}
>>+#endif
>>  #endif
>
>Thanks,
>baolu

Thanks,
Sami
