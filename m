Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211032;
	b=H33L2EdoQ7cshd6ukMGgLlsYYZqGadgE0FNm3ECMcCJmNZ/dU830PYSpuuzsbKd4wBHw
	 23j58GsSfvSKikxGYgcEpYafWNqmXTEkJGcKHecs/HBF2r4tyLU6yLgs0ayIT1KmTwTns
	 mnHYQrf1gay+obmTAcRwjl+f1zw0IT4+TgH7VeXbxABdFHzLD/lDJCPtBOPCh7CBzew7m
	 6P54yqlvaQNJZZ3vAPEOQckwsg1VgpHlV2bHKwHdTRrGf+ZiAgZH3H7LL7/42tEqZ/pCz
	 njTQWCJ3bRAx0kC88+JLw9uur2iiX1/ek065IwwLLhvmbsPr1Q/+gNfrf+1T2EU4fqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=45BGEldHP+lR4F326JjTnMITB/jSEhpRHGu/Ghsj/7g=;
	b=T5/sGHxcIgMKNAMHs1e4+vrMtqX1ZYpgzMh0X7Ymhu2WWfWXuXclhGeg0JQXa/HcDkHH
	 WKCalcXtB0A3S+jlDQffFM/AhTdSY7MpNNsfCSyP0OERttM0ecWRp5LsP+0MlqU7ubk2H
	 AriuqfKDTZmBphBmCVnZoP+4/08hyN+d9Wej2FmwPj2aE86IOCsgcRlQEEg0b4AVP7HTH
	 ffjSyHUY+mXahyeE7g5A88mQAxwAJBsMyGxK39bK7NBVVONqqJZmRbXC/g1HJW0MxOVgO
	 +IP5lWz4J0yYbksbqKz/REo1Wlmxnznm0hw+3/5beGlzRAFEhSQP+Q/SmsR+pCpMFSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QCgi7DwF;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB3560A3804
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB3560A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QCgi7DwF
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-702889d6f22so1269313eaf.3
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211031; x=1797815831; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45BGEldHP+lR4F326JjTnMITB/jSEhpRHGu/Ghsj/7g=;
        b=QCgi7DwFYX9Qfo1KJdKCQlvfHSNqpp7pdKPUqsVXOSMDyvH51RUt+RNwIlZMhsLPOC
         2rRzKeodhRsBvl6rTWl++RNxYYLzz04kyonlocufBFQ1Ubx2Rxh3/HCl8TG/Anle5M99
         6pGTIpOTbWEg/lsPqumjDLgRl1UXIRpkPltFqoB4KtjD6QauYWsZb8kY+rfg7zos1ZFM
         IobmZSPIgZiwjBw24zWFjKZb2bI9DVyICi0mOiSWBzyYcOtKfoLNRfuYeXbuEx+RZDG6
         LAJcdg6OFYFwW1cmwGAd40hRZRSVqbgibOFMlg+MAH4LmYc62KDh1BSbZ98/k+Qi24Gw
         apjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211031; x=1797815831;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45BGEldHP+lR4F326JjTnMITB/jSEhpRHGu/Ghsj/7g=;
        b=iBjO1PlrDVXLgaOl14V4O7yNUY+iRNClfP+ouzbTZUGU00B9lCKkN6HBRknGDO3sQx
         e7rsSy2Fc/m7UDtUXAdOJJQETcOZCp/lWH5zOU2bCNMvS/50Vuvwjp+lovE+dl3FK47H
         q0fqCi1jEicNh4QNryLnPc7uyb3kEJCZDfHkUOJbsxzXPa64ABa1CpIu0KmoiqlBt6Br
         baBYHMX1NDaPPmMDpjbZllCl4XcJ4PzVQJIv8sE+rZvLPQfVpuENDAdMmg6X+KFpT7g0
         +C4mHj63uFZuHnbkKY3C4y4fPlv92t2abwsiXmqnhrk2Q1urCRHV3X7OyDLG4BYi2Aod
         92GQ==
X-Forwarded-Encrypted: i=1; AL+hErG3p1FU96rkxal5PenGujBltQWbdsSEhZXl2LExX4Tz9thF9WW9rU5SC/VDGBAT5hMG38Qhfw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8aJgvA/XaNru0sDX7VaGMHrYufbMPhXbz4A7iqjoY1+KJXnZfL
	O1/IwAQZ/tS9SGYwVzn3NoWx/DEBB+S+qvA9WEYZ56Hq2oSPKwm8iWzDzaPb3e851pJ4KM3JiQQ
	R/UEJG6ojruJiog==
X-Received: from ilei18-n2.prod.google.com ([2002:a05:6e02:61d2:20b0:54e:9044:5802])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1381:b0:71b:817f:63ac with SMTP id 006d021491bc7-71c621cbf14mr4578739eaf.6.1797211030852;
 Sun, 13 Dec 2026 17:17:10 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:47 +0000
In-Reply-To: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214011648.1324877-18-skhawaja@google.com>
Subject: [PATCH v9 17/18] iommufd: Add APIs to preserve/unpreserve a vfio cdev
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Samiullah Khawaja <skhawaja@google.com>, Pranjal Shrivastava <praan@google.com>, 
	Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

Add APIs that can be used to preserve and unpreserve a vfio cdev. Use
the APIs exported by the IOMMU core to preserve/unpreserve device.

The LUO token of the preserved iommufd is fetched and returned back to
the caller as that can be used during restore to get the restored
iommufd.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
---
 drivers/iommu/iommufd/device.c          | 171 ++++++++++++++++++++++++
 drivers/iommu/iommufd/iommufd_private.h |   8 ++
 drivers/iommu/iommufd/liveupdate.c      |  26 ++++
 include/linux/iommufd.h                 |  27 ++++
 4 files changed, 232 insertions(+)

diff --git a/drivers/iommu/iommufd/device.c b/drivers/iommu/iommufd/device.c
index eb86619bbb4e..aaee26cbf5c8 100644
--- a/drivers/iommu/iommufd/device.c
+++ b/drivers/iommu/iommufd/device.c
@@ -2,6 +2,7 @@
 /* Copyright (c) 2021-2022, NVIDIA CORPORATION & AFFILIATES
  */
 #include <linux/iommu.h>
+#include <linux/iommu-liveupdate.h>
 #include <linux/iommufd.h>
 #include <linux/pci-ats.h>
 #include <linux/slab.h>
@@ -688,6 +689,10 @@ int iommufd_hw_pagetable_attach(struct iommufd_hw_pagetable *hwpt,
 	int rc;
 
 	mutex_lock(&igroup->lock);
+	if (iommufd_device_is_preserved(idev)) {
+		rc = -EBUSY;
+		goto err_unlock;
+	}
 
 	attach = xa_cmpxchg(&igroup->pasid_attach, pasid, NULL,
 			    XA_ZERO_ENTRY, GFP_KERNEL);
@@ -779,6 +784,15 @@ iommufd_hw_pagetable_detach(struct iommufd_device *idev, ioasid_t pasid)
 	hwpt = attach->hwpt;
 	hwpt_paging = find_hwpt_paging(hwpt);
 
+	/*
+	 * Only the IOMMU_NO_PASID attachment is preserved, and its preserved
+	 * state is stale once it is detached, so unpreserve it. This is done
+	 * under the igroup lock so that it can't race with
+	 * iommufd_device_preserve().
+	 */
+	if (pasid == IOMMU_NO_PASID)
+		iommufd_device_unpreserve_locked(idev);
+
 	xa_erase(&attach->device_array, idev->obj.id);
 	if (xa_empty(&attach->device_array)) {
 		iommufd_hwpt_detach_device(hwpt, idev, pasid);
@@ -871,6 +885,10 @@ iommufd_device_do_replace(struct iommufd_device *idev, ioasid_t pasid,
 	int rc;
 
 	mutex_lock(&igroup->lock);
+	if (iommufd_device_is_preserved(idev)) {
+		rc = -EBUSY;
+		goto err_unlock;
+	}
 
 	attach = xa_load(&igroup->pasid_attach, pasid);
 	if (!attach) {
@@ -1816,3 +1834,156 @@ int iommufd_device_get_recommended_reservations(struct iommufd_ucmd *ucmd)
 	iommufd_put_object(ucmd->ictx, &idev->obj);
 	return rc;
 }
+
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+static bool iommufd_device_has_pasid_attachments(struct iommufd_device *idev)
+{
+	struct iommufd_group *igroup = idev->igroup;
+	unsigned long start = IOMMU_NO_PASID;
+
+	return xa_find_after(&igroup->pasid_attach, &start, UINT_MAX,
+			     XA_PRESENT) != NULL;
+}
+
+/**
+ * iommufd_device_preserve() - Preserve an iommufd device across live update
+ * @s: Live update session
+ * @idev: Target iommufd device
+ * @iommufd_tokenp: Pointer to store outgoing iommufd token
+ *
+ * Context: Called from a live update preserve callback with the session mutex
+ * held.
+ *
+ * Return: 0 on success, or negative error code.
+ */
+int iommufd_device_preserve(struct liveupdate_session *s,
+			    struct iommufd_device *idev,
+			    u64 *iommufd_tokenp)
+{
+	struct iommufd_hwpt_paging *hwpt_paging;
+	struct iommufd_hw_pagetable *hwpt;
+	struct iommufd_attach *attach;
+	struct iommufd_group *igroup;
+	int ret;
+
+	if (!idev)
+		return -EINVAL;
+
+	if (iommufd_device_is_noiommu(idev))
+		return -EOPNOTSUPP;
+
+	igroup = idev->igroup;
+	mutex_lock(&igroup->lock);
+	if (idev->liveupdate_preserved) {
+		ret = -EBUSY;
+		goto out;
+	}
+
+	if (iommufd_device_has_pasid_attachments(idev)) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
+	attach = xa_load(&igroup->pasid_attach, IOMMU_NO_PASID);
+	if (!attach) {
+		ret = -ENOENT;
+		goto out;
+	}
+
+	if (!xa_load(&attach->device_array, idev->obj.id)) {
+		ret = -ENOENT;
+		goto out;
+	}
+
+	hwpt = attach->hwpt;
+	if (!hwpt_is_paging(hwpt)) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
+	hwpt_paging = to_hwpt_paging(hwpt);
+	ret = liveupdate_get_token_outgoing(s, idev->ictx->file, iommufd_tokenp);
+	if (ret)
+		goto out;
+
+	if (!hwpt_paging->liveupdate_preserved) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	ret = iommu_preserve_device(hwpt_paging->common.domain,
+				    idev->dev,
+				    *iommufd_tokenp);
+
+	if (!ret)
+		WRITE_ONCE(idev->liveupdate_preserved, true);
+out:
+	mutex_unlock(&igroup->lock);
+	return ret;
+}
+EXPORT_SYMBOL_NS_GPL(iommufd_device_preserve, "IOMMUFD");
+
+/**
+ * iommufd_device_unpreserve_locked() - Unpreserve an iommufd device
+ * @idev: Target iommufd device
+ *
+ * Same as iommufd_device_unpreserve(), with the igroup lock held.
+ */
+void iommufd_device_unpreserve_locked(struct iommufd_device *idev)
+{
+	struct iommufd_group *igroup = idev->igroup;
+	struct iommufd_hwpt_paging *hwpt_paging;
+	struct iommufd_hw_pagetable *hwpt;
+	struct iommufd_attach *attach;
+
+	lockdep_assert_held(&igroup->lock);
+	if (!idev->liveupdate_preserved)
+		return;
+
+	attach = xa_load(&igroup->pasid_attach, IOMMU_NO_PASID);
+	if (!attach) {
+		WARN(1, "IOMMU_NO_PASID attachment not found");
+		return;
+	}
+
+	hwpt = attach->hwpt;
+	if (WARN(!hwpt_is_paging(hwpt), "Attached HWPT is not a paging HWPT"))
+		return;
+
+	hwpt_paging = to_hwpt_paging(hwpt);
+	if (!hwpt_paging->liveupdate_preserved) {
+		WARN(1, "Attached domain is not preserved");
+		return;
+	}
+
+	iommu_unpreserve_device(idev->dev);
+	WRITE_ONCE(idev->liveupdate_preserved, false);
+}
+
+/**
+ * iommufd_device_unpreserve() - Unpreserve an iommufd device
+ * @idev: Target iommufd device
+ */
+void iommufd_device_unpreserve(struct iommufd_device *idev)
+{
+	if (!idev)
+		return;
+
+	mutex_lock(&idev->igroup->lock);
+	iommufd_device_unpreserve_locked(idev);
+	mutex_unlock(&idev->igroup->lock);
+}
+EXPORT_SYMBOL_NS_GPL(iommufd_device_unpreserve, "IOMMUFD");
+
+/**
+ * iommufd_device_is_preserved() - Check if an iommufd device is preserved
+ * @idev: Target iommufd device
+ *
+ * Return: true if preserved, false otherwise.
+ */
+bool iommufd_device_is_preserved(struct iommufd_device *idev)
+{
+	return idev && READ_ONCE(idev->liveupdate_preserved);
+}
+EXPORT_SYMBOL_NS_GPL(iommufd_device_is_preserved, "IOMMUFD");
+#endif
diff --git a/drivers/iommu/iommufd/iommufd_private.h b/drivers/iommu/iommufd/iommufd_private.h
index 6ec32bcae179..59dc7f23fbc9 100644
--- a/drivers/iommu/iommufd/iommufd_private.h
+++ b/drivers/iommu/iommufd/iommufd_private.h
@@ -527,6 +527,9 @@ struct iommufd_device {
 	bool enforce_cache_coherency;
 	struct iommufd_vdevice *vdev;
 	bool destroying;
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	bool liveupdate_preserved;
+#endif
 };
 
 static inline struct iommufd_device *
@@ -757,6 +760,7 @@ int iommufd_liveupdate_register(void);
 void iommufd_liveupdate_unregister(void);
 
 int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd);
+void iommufd_device_unpreserve_locked(struct iommufd_device *idev);
 #else
 static inline int iommufd_liveupdate_register(void)
 {
@@ -766,6 +770,10 @@ static inline int iommufd_liveupdate_register(void)
 static inline void iommufd_liveupdate_unregister(void)
 {
 }
+
+static inline void iommufd_device_unpreserve_locked(struct iommufd_device *idev)
+{
+}
 #endif
 
 #ifdef CONFIG_IOMMUFD_TEST
diff --git a/drivers/iommu/iommufd/liveupdate.c b/drivers/iommu/iommufd/liveupdate.c
index 982403e36ed6..49690325e493 100644
--- a/drivers/iommu/iommufd/liveupdate.c
+++ b/drivers/iommu/iommufd/liveupdate.c
@@ -226,6 +226,30 @@ static int iommufd_preserve_hwpt(struct iommufd_hwpt_paging *hwpt,
 	return rc;
 }
 
+/* Preserved devices must be unpreserved when the iommufd is unpreserved. */
+static void iommufd_unpreserve_devices(struct iommufd_ctx *ictx)
+{
+	struct iommufd_device *idev;
+	struct iommufd_object *obj;
+	unsigned long index;
+
+	xa_lock(&ictx->objects);
+	xa_for_each(&ictx->objects, index, obj) {
+		if (obj->type != IOMMUFD_OBJ_DEVICE)
+			continue;
+
+		idev = container_of(obj, struct iommufd_device, obj);
+		if (!iommufd_device_is_preserved(idev) || !iommufd_lock_obj(obj))
+			continue;
+
+		xa_unlock(&ictx->objects);
+		iommufd_device_unpreserve(idev);
+		iommufd_put_object(ictx, obj);
+		xa_lock(&ictx->objects);
+	}
+	xa_unlock(&ictx->objects);
+}
+
 static void iommufd_unpreserve(struct iommufd_ctx *ictx,
 			       struct iommufd_ser *ser,
 			       struct iommufd_hwpt_ser *hwpts)
@@ -234,6 +258,8 @@ static void iommufd_unpreserve(struct iommufd_ctx *ictx,
 	struct iommufd_object *obj;
 	unsigned long index;
 
+	iommufd_unpreserve_devices(ictx);
+
 	xa_lock(&ictx->objects);
 	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
 		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
diff --git a/include/linux/iommufd.h b/include/linux/iommufd.h
index b0b382beed2f..bc37dba962a2 100644
--- a/include/linux/iommufd.h
+++ b/include/linux/iommufd.h
@@ -23,6 +23,7 @@ struct iommufd_access;
 struct iommufd_ctx;
 struct iommufd_device;
 struct iommufd_viommu_ops;
+struct liveupdate_session;
 struct page;
 
 enum iommufd_object_type {
@@ -215,6 +216,14 @@ int iommufd_access_rw(struct iommufd_access *access, unsigned long iova,
 int iommufd_vfio_compat_ioas_get_id(struct iommufd_ctx *ictx, u32 *out_ioas_id);
 int iommufd_vfio_compat_ioas_create(struct iommufd_ctx *ictx);
 int iommufd_vfio_compat_set_no_iommu(struct iommufd_ctx *ictx);
+
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+int iommufd_device_preserve(struct liveupdate_session *s,
+			    struct iommufd_device *idev,
+			    u64 *iommufd_tokenp);
+void iommufd_device_unpreserve(struct iommufd_device *idev);
+bool iommufd_device_is_preserved(struct iommufd_device *idev);
+#endif
 #else /* !CONFIG_IOMMUFD */
 static inline struct iommufd_ctx *iommufd_ctx_from_file(struct file *file)
 {
@@ -408,4 +417,22 @@ static inline void iommufd_viommu_destroy_mmap(struct iommufd_viommu *viommu,
 {
 	_iommufd_destroy_mmap(viommu->ictx, &viommu->obj, offset);
 }
+
+#if !IS_ENABLED(CONFIG_IOMMU_LIVEUPDATE) || !IS_ENABLED(CONFIG_IOMMUFD)
+static inline int iommufd_device_preserve(struct liveupdate_session *s,
+					  struct iommufd_device *idev,
+					  u64 *iommufd_tokenp)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void iommufd_device_unpreserve(struct iommufd_device *idev)
+{
+}
+
+static inline bool iommufd_device_is_preserved(struct iommufd_device *idev)
+{
+	return false;
+}
+#endif
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog

