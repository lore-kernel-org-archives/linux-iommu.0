Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211020;
	b=zT3IP61h0CvBp5t1D3tjphcW0tfwvnZdObruePiw0WQLlHnTia3xRjSWzL/SPSU6CwZw
	 /Rxj6HmnB76z13ToYyGCUiarRMiOXp3VgCHPTjpywM2i/QLBt5x2jBqERWYo66ddw460E
	 QLSs/onA/cQG9esJYKA4a0zKGFAtdFP/Ug1NMZ9IozyT83pRuW61g4J4mKFq8bKukG3Tb
	 n2fnqnAM0a2voXPnnSZiL1oA4zDp8gK6UT0Z7jlhDwsvop6kg3aqbqLMXAJ0hW0ArT2f3
	 jTnQpYqFe12MjCLSvbivOv0GIdia8ES7dep14W42/9kNu4H4LQHSwPxCh18SU4fmrLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aovRCVH2ZcJfXhyxu3PMoL7/WwUVkIZiog1959SmXsY=;
	b=b8xSB/QbDoCv0FaYGCBfIoobkQX3FDBh4iI23hv8kaUg/g5r1CoTNuZwqljUwkP7tH/U
	 JsDRb8trTC73Ws/Ze6Of7zJMw4daBgxl5J8Eb/jrwYRC/OLON9Q+Pycqs3WgwvngXSFoT
	 MmKabJCIWxtgVIBULOri8cQLzRaqdCqSNW8MjsX/sOXIWsJiYKOFzZU6D/tJKH5F/K2fE
	 ENQ0ViYbif2E0/tqA9N57o/9CKd+z6hHpPXY2mXuSZ/BEtI/CRqZdDO37cMUxyf8hiAkN
	 ufsYMsF7hDbahBOAR95RI6H4vMTpz5QmpiSHo7JKmk4vFpapGYI9B6JZQfTkRd2+0/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=McjzAfeN;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93315606A6B1
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93315606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=McjzAfeN
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b270fa756so2817595eaf.1
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211018; x=1797815818; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aovRCVH2ZcJfXhyxu3PMoL7/WwUVkIZiog1959SmXsY=;
        b=McjzAfeNZbvtLg1orpQrp4J65PSOzgau8JdKei2FyvS0CydSEaq+w7I2tXpdXM20xt
         jqZ5Ehtt8R7je+gAeH85iYeofzQDvUNoEY4HvjHTXdnJ0QS+06IA0jF3nDYZJuH+DoO2
         ONnf1EgBBujiSq7cJHVi7Bjrz+EvWwhhEPFQbI+V4pBhmpMLDtr6KzpJXvTh4mkP0HnX
         T0t7J+X05baz/IX5hAc5G23Nj6jb/ySa3EsLyAPUr2FYN4NKwoC+/Qn8O8VpmjRjDRLR
         A19oSm6bQTwge7NzrdXdX5m/eiIx2JkU50NzpW6dPz+SRPYh+MC3PkAQgjs8t3hyvsEO
         U/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211018; x=1797815818;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aovRCVH2ZcJfXhyxu3PMoL7/WwUVkIZiog1959SmXsY=;
        b=2GI+UIgKmfRLFP+dgBjwTYEwbsmhNu6zljXrvb969KKnm23LWczvjNBLrUstBUR/qK
         tRRJxGVIZQSgU4yPJBYpnWKFV+ZnA/JBYAORVslqBYbFtysGPdOYfeSHf4qHdETiNdGl
         hs1bCNVE9AHtmibAHDzuN7Kwe5oo0SBSKZjTlzuQQ+oaXL5m2EbD2+yRm0Xigf8WqW2G
         VdPLQeNONis/3v61hZ2HlzAqNu7AxnUeQN/qKRbexRP8+SG/e3eDp5q3taKj8g2nbioz
         tuedxfCrZcOR1vK5G+gbzOL5E17Jdnpam3WjhhtV1HvOGoaR2IjEwC268l4qCCYyJFHE
         1tOw==
X-Forwarded-Encrypted: i=1; AL+hErGXnXKhpM4MJc9/M5qIYvmXF5ZMc3mNspaDjSPtVoOxtKleAge67z0AcydkJMzH9zQMEGmG4A==@lists.linux.dev
X-Gm-Message-State: APuU4Z8HO4OjWjTuKT0wO7pDM/WdS//xlaGF5HQTr6b6esauqKqBPTn/
	j4eIBngBqJLIPdAGsHkCi3Y8AOXDFVC4JXB1afu1SuJbVBR/umfjbs+6woJmUf4AMBkAV38NpVe
	7raVK1N8lmkDEGQ==
X-Received: from iobi34-n1.prod.google.com ([2002:a05:6602:c6a2:10b0:9c4:c2b7:385f])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:810:b0:70a:4053:52e7 with SMTP id 006d021491bc7-71c5f9de04bmr5323990eaf.8.1797211018295;
 Sun, 13 Dec 2026 17:16:58 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:36 +0000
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
Message-ID: <20261214011648.1324877-7-skhawaja@google.com>
Subject: [PATCH v9 06/18] iommu: Implement device and IOMMU HW preservation
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Samiullah Khawaja <skhawaja@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

Add IOMMU ops to preserve/unpreserve the device state handled by the
IOMMU driver. This is IOMMU specific state of the device that needs to
be preserved for liveupdate. These ops can be implemented by the IOMMU
drivers that support preservation of devices that have their IOMMU
domains preserved. During device preservation the state of the
associated IOMMU is also preserved as dependency.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
---
 drivers/iommu/iommu-priv.h       |   4 +
 drivers/iommu/iommu.c            |  72 ++++++++++
 drivers/iommu/liveupdate.c       | 239 +++++++++++++++++++++++++++++++
 include/linux/iommu-liveupdate.h |  56 ++++++++
 include/linux/iommu.h            |  21 +++
 5 files changed, 392 insertions(+)

diff --git a/drivers/iommu/iommu-priv.h b/drivers/iommu/iommu-priv.h
index 81c5b5ce67ec..510083180513 100644
--- a/drivers/iommu/iommu-priv.h
+++ b/drivers/iommu/iommu-priv.h
@@ -21,6 +21,10 @@ static inline const struct iommu_ops *dev_iommu_ops(struct device *dev)
 
 void dev_iommu_free(struct device *dev);
 
+int iommu_group_reserve_liveupdate(struct iommu_group *group,
+				   struct iommu_domain *domain);
+void iommu_group_unreserve_liveupdate(struct iommu_group *group);
+
 const struct iommu_ops *iommu_ops_from_fwnode(const struct fwnode_handle *fwnode);
 
 static inline const struct iommu_ops *iommu_fwspec_ops(struct iommu_fwspec *fwspec)
diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index 253e1a1efcde..b1c9fe854ac9 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -18,6 +18,7 @@
 #include <linux/errno.h>
 #include <linux/host1x_context_bus.h>
 #include <linux/iommu.h>
+#include <linux/iommu-liveupdate.h>
 #include <linux/iommufd.h>
 #include <linux/idr.h>
 #include <linux/err.h>
@@ -71,6 +72,10 @@ struct iommu_group {
 	 */
 	unsigned int recovery_cnt;
 	void *owner;
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	/* Group is reserved for a device with live update state */
+	bool liveupdate_reserved;
+#endif
 };
 
 struct group_device {
@@ -624,6 +629,19 @@ static struct iommu_domain *pasid_array_entry_to_domain(void *entry)
 
 DEFINE_MUTEX(iommu_probe_device_lock);
 
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+static bool iommu_group_liveupdate_reserved(struct iommu_group *group)
+{
+	lockdep_assert_held(&group->mutex);
+	return group->liveupdate_reserved;
+}
+#else
+static inline bool iommu_group_liveupdate_reserved(struct iommu_group *group)
+{
+	return false;
+}
+#endif
+
 static int __iommu_probe_device(struct device *dev, struct list_head *group_list)
 {
 	struct iommu_group *group;
@@ -661,6 +679,11 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
 		goto err_put_group;
 	}
 
+	if (iommu_group_liveupdate_reserved(group)) {
+		ret = -EBUSY;
+		goto err_free_gdev;
+	}
+
 	/*
 	 * The gdev must be in the list before calling
 	 * iommu_setup_default_domain()
@@ -697,6 +720,7 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
 
 err_remove_gdev:
 	list_del(&gdev->list);
+err_free_gdev:
 	__iommu_group_free_device(group, gdev);
 err_put_group:
 	iommu_deinit_device(dev);
@@ -779,6 +803,9 @@ static void iommu_release_device(struct device *dev)
 {
 	struct iommu_group *group = dev->iommu_group;
 
+	/* The owner of a preserved device keeps it from being released */
+	WARN_ON(dev_iommu_preserved_state(dev));
+
 	if (group)
 		__iommu_group_remove_device(dev);
 
@@ -3582,6 +3609,47 @@ bool iommu_group_dma_owner_claimed(struct iommu_group *group)
 }
 EXPORT_SYMBOL_GPL(iommu_group_dma_owner_claimed);
 
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+/**
+ * iommu_group_reserve_liveupdate() - Reserve a group for live update
+ * @group: The group.
+ * @domain: The domain the device of the group is attached to.
+ *
+ * No other device can be added to a reserved group.
+ *
+ * Return: 0 on success, -EINVAL if the DMA ownership of the group is not
+ * claimed or the group is not attached to @domain, -EBUSY if the group is
+ * already reserved or a device of the group is being reset, or -EOPNOTSUPP if
+ * the group doesn't have exactly one device.
+ */
+int iommu_group_reserve_liveupdate(struct iommu_group *group,
+				   struct iommu_domain *domain)
+{
+	guard(mutex)(&group->mutex);
+	if (!group->owner_cnt || group->domain != domain)
+		return -EINVAL;
+
+	if (group->liveupdate_reserved || group->recovery_cnt)
+		return -EBUSY;
+
+	if (!list_is_singular(&group->devices))
+		return -EOPNOTSUPP;
+
+	group->liveupdate_reserved = true;
+	return 0;
+}
+
+/**
+ * iommu_group_unreserve_liveupdate() - Drop the live update reservation
+ * @group: The group.
+ */
+void iommu_group_unreserve_liveupdate(struct iommu_group *group)
+{
+	guard(mutex)(&group->mutex);
+	group->liveupdate_reserved = false;
+}
+#endif
+
 static void iommu_remove_dev_pasid(struct device *dev, ioasid_t pasid,
 				   struct iommu_domain *domain)
 {
@@ -4121,6 +4189,10 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 
 	guard(mutex)(&group->mutex);
 
+	/* A preserved device must keep its translation until the kexec */
+	if (iommu_group_liveupdate_reserved(group))
+		return -EBUSY;
+
 	gdev = __dev_to_gdev(&pdev->dev);
 	if (WARN_ON(!gdev))
 		return -ENODEV;
diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
index 255b8d6da1a3..07edd32dfaf3 100644
--- a/drivers/iommu/liveupdate.c
+++ b/drivers/iommu/liveupdate.c
@@ -43,6 +43,9 @@
 #include <linux/kexec_handover.h>
 #include <linux/kho/block.h>
 #include <linux/liveupdate.h>
+#include <linux/pci.h>
+
+#include "iommu-priv.h"
 
 /**
  * struct iommu_ser_set - Set of serialized objects of one type
@@ -58,6 +61,14 @@ struct iommu_ser_set {
 	u64 *head_pa;
 };
 
+/* Iterate over the serialized objects of a set, skipping the deleted ones */
+#define iommu_ser_set_for_each(_set, _it, _obj)				\
+	for (kho_block_set_it_init(&(_it), &(_set)->bs);		\
+	     ((_obj) = kho_block_set_it_read_entry(&(_it)));)		\
+		if ((_obj)->hdr.flags & IOMMU_SER_FLAG_DELETED)		\
+			continue;					\
+		else
+
 struct iommu_flb_obj {
 	/* Protects the serialized state and the object sets */
 	struct mutex lock;
@@ -282,6 +293,53 @@ void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler)
 }
 EXPORT_SYMBOL_GPL(iommu_liveupdate_unregister_flb);
 
+/*
+ * iommu_liveupdate_flb_get_incoming() - Helper function to get FLB state
+ * @flb_objp: Pointer to get the restored FLB object
+ *
+ * Return: 0 if FLB state found and restored, error if no data found
+ */
+static int iommu_liveupdate_flb_get_incoming(struct iommu_flb_obj **flb_objp)
+{
+	int ret;
+
+	ret = liveupdate_flb_get_incoming(&iommu_flb, (void **)flb_objp);
+	if (ret == -ENODATA || ret == -ENOENT || ret == -EOPNOTSUPP)
+		return ret;
+
+	if (ret)
+		panic("Failed to restore IOMMU Live Update FLB\n");
+
+	return 0;
+}
+
+/*
+ * The driver of every preserved IOMMU must restore its state. The IOMMU
+ * drivers are initialized before the late initcalls, so preserved IOMMU state
+ * that nobody looked up by now was never restored.
+ */
+static int __init iommu_liveupdate_assert_restored(void)
+{
+	struct iommu_hw_ser *iommu_ser;
+	struct iommu_flb_obj *flb_obj;
+	struct kho_block_set_it it;
+
+	if (iommu_liveupdate_flb_get_incoming(&flb_obj))
+		return 0;
+
+	mutex_lock(&flb_obj->lock);
+	iommu_ser_set_for_each(&flb_obj->iommu_set, it, iommu_ser) {
+		if (!(iommu_ser->hdr.flags & IOMMU_SER_FLAG_INCOMING))
+			panic("IOMMU 0x%llx has preserved state for live update but was not restored\n",
+			      iommu_ser->token);
+	}
+	mutex_unlock(&flb_obj->lock);
+
+	liveupdate_flb_put_incoming(&iommu_flb);
+	return 0;
+}
+late_initcall(iommu_liveupdate_assert_restored);
+
 /**
  * iommu_preserve_domain() - Preserve an IOMMU domain across live update
  * @domain: Domain to preserve
@@ -371,3 +429,184 @@ void iommu_unpreserve_domain(struct iommu_domain *domain)
 	liveupdate_flb_put_outgoing(&iommu_flb);
 }
 EXPORT_SYMBOL_GPL(iommu_unpreserve_domain);
+
+static int iommu_preserve_locked(struct iommu_device *iommu,
+				 struct iommu_flb_obj *flb_obj)
+{
+	struct iommu_hw_ser *iommu_hw_ser = READ_ONCE(iommu->iommu_ser);
+	int ret;
+
+	lockdep_assert_held(&flb_obj->lock);
+	if (iommu_hw_ser) {
+		iommu_hw_ser->hdr.ref_count++;
+		return 0;
+	}
+
+	iommu_hw_ser = iommu_ser_set_alloc(&flb_obj->iommu_set);
+	if (IS_ERR(iommu_hw_ser))
+		return PTR_ERR(iommu_hw_ser);
+
+	ret = iommu->ops->preserve_iommu(iommu, iommu_hw_ser);
+	if (ret) {
+		iommu_hw_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
+		return ret;
+	}
+
+	WRITE_ONCE(iommu->iommu_ser, iommu_hw_ser);
+	return ret;
+}
+
+static void iommu_unpreserve_locked(struct iommu_device *iommu,
+				    struct iommu_flb_obj *flb_obj)
+{
+	struct iommu_hw_ser *iommu_hw_ser = READ_ONCE(iommu->iommu_ser);
+
+	lockdep_assert_held(&flb_obj->lock);
+	if (WARN_ON(!iommu_hw_ser))
+		return;
+
+	iommu_hw_ser->hdr.ref_count--;
+	if (iommu_hw_ser->hdr.ref_count)
+		return;
+
+	WRITE_ONCE(iommu->iommu_ser, NULL);
+	iommu->ops->unpreserve_iommu(iommu, iommu_hw_ser);
+	iommu_hw_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
+}
+
+/* Reject any requester ID other than the device's own */
+static int iommu_check_dma_alias(struct pci_dev *pdev, u16 alias, void *data)
+{
+	return alias != pci_dev_id(data) ? -EOPNOTSUPP : 0;
+}
+
+/**
+ * iommu_preserve_device() - Preserve device state across live update
+ * @domain: Associated IOMMU domain
+ * @dev: Device to preserve
+ * @dma_owner_token: Token to identify DMA owner of this device
+ *
+ * Return: 0 on success, or negative error code.
+ */
+int iommu_preserve_device(struct iommu_domain *domain,
+			  struct device *dev, u64 dma_owner_token)
+{
+	struct iommu_device_ser *device_ser;
+	struct iommu_flb_obj *flb_obj;
+	const struct iommu_ops *ops;
+	struct dev_iommu *iommu;
+	struct pci_dev *pdev;
+	int ret;
+
+	if (!dev_is_pci(dev))
+		return -EOPNOTSUPP;
+
+	pdev = to_pci_dev(dev);
+	iommu = dev->iommu;
+	ops = dev_iommu_ops(dev);
+	if (!ops->preserve_device || !ops->unpreserve_device ||
+	    !ops->preserve_iommu || !ops->unpreserve_iommu)
+		return -EOPNOTSUPP;
+
+	/* Live update does not support preserving devices with DMA aliases */
+	ret = pci_for_each_dma_alias(pdev, iommu_check_dma_alias, pdev);
+	if (ret)
+		return ret;
+
+	ret = iommu_group_reserve_liveupdate(dev->iommu_group, domain);
+	if (ret)
+		return ret;
+
+	ret = liveupdate_flb_get_outgoing(&iommu_flb, (void **)&flb_obj);
+	if (ret)
+		goto out_unreserve;
+
+	mutex_lock(&flb_obj->lock);
+	if (!domain->domain_ser) {
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+
+	device_ser = iommu_ser_set_alloc(&flb_obj->device_set);
+	if (IS_ERR(device_ser)) {
+		ret = PTR_ERR(device_ser);
+		goto out_unlock;
+	}
+
+	ret = iommu_preserve_locked(iommu->iommu_dev, flb_obj);
+	if (ret) {
+		device_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
+		goto out_unlock;
+	}
+
+	device_ser->attachment.domain_phys = virt_to_phys(domain->domain_ser);
+	device_ser->iommu_phys = virt_to_phys(iommu_preserved_state(iommu->iommu_dev));
+	device_ser->devid = pci_dev_id(pdev);
+	device_ser->pci_domain_nr = pci_domain_nr(pdev->bus);
+	device_ser->dma_owner_token = dma_owner_token;
+
+	ret = ops->preserve_device(dev, device_ser);
+	if (ret) {
+		device_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
+		iommu_unpreserve_locked(iommu->iommu_dev, flb_obj);
+		goto out_unlock;
+	}
+
+	WRITE_ONCE(dev->iommu->device_ser, device_ser);
+
+out_unlock:
+	mutex_unlock(&flb_obj->lock);
+	liveupdate_flb_put_outgoing(&iommu_flb);
+out_unreserve:
+	if (ret)
+		iommu_group_unreserve_liveupdate(dev->iommu_group);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(iommu_preserve_device);
+
+/**
+ * iommu_unpreserve_device() - Unpreserve device state
+ * @dev: Device to unpreserve
+ */
+void iommu_unpreserve_device(struct device *dev)
+{
+	struct iommu_device_ser *iommu_device_ser;
+	struct iommu_flb_obj *flb_obj;
+	const struct iommu_ops *ops;
+	struct dev_iommu *iommu;
+	int ret;
+
+	/* Only called for a device that was preserved successfully */
+	if (WARN_ON(!dev_is_pci(dev) ||
+		    !iommu_group_dma_owner_claimed(dev->iommu_group)))
+		return;
+
+	iommu = dev->iommu;
+	ops = dev_iommu_ops(dev);
+	if (WARN_ON(!ops->unpreserve_device || !ops->unpreserve_iommu))
+		return;
+
+	ret = liveupdate_flb_get_outgoing(&iommu_flb, (void **)&flb_obj);
+	if (WARN_ON(ret))
+		return;
+
+	mutex_lock(&flb_obj->lock);
+	iommu_device_ser = dev_iommu_preserved_state(dev);
+	if (WARN_ON(!iommu_device_ser)) {
+		ret = -ENOENT;
+		goto out_unlock;
+	}
+
+	ops->unpreserve_device(dev, iommu_device_ser);
+	WRITE_ONCE(iommu_device_ser->hdr.flags,
+		   iommu_device_ser->hdr.flags | IOMMU_SER_FLAG_DELETED);
+	WRITE_ONCE(dev->iommu->device_ser, NULL);
+
+	iommu_unpreserve_locked(iommu->iommu_dev, flb_obj);
+out_unlock:
+	mutex_unlock(&flb_obj->lock);
+	liveupdate_flb_put_outgoing(&iommu_flb);
+	if (!ret)
+		iommu_group_unreserve_liveupdate(dev->iommu_group);
+}
+EXPORT_SYMBOL_GPL(iommu_unpreserve_device);
diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
index d33a616c95f4..55af22d6c218 100644
--- a/include/linux/iommu-liveupdate.h
+++ b/include/linux/iommu-liveupdate.h
@@ -8,6 +8,7 @@
 #ifndef _LINUX_IOMMU_LIVEUPDATE_H
 #define _LINUX_IOMMU_LIVEUPDATE_H
 
+#include <linux/device.h>
 #include <linux/iommu.h>
 #include <linux/liveupdate.h>
 #include <linux/kho/abi/iommu.h>
@@ -15,8 +16,43 @@
 #ifdef CONFIG_IOMMU_LIVEUPDATE
 int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler);
 void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler);
+
+/**
+ * dev_iommu_preserved_state() - Get preserved state of a device
+ * @dev: Target device
+ *
+ * Return: Pointer to preserved device state, or NULL if not preserved.
+ */
+static inline struct iommu_device_ser *dev_iommu_preserved_state(struct device *dev)
+{
+	struct iommu_device_ser *ser;
+
+	if (!dev->iommu)
+		return NULL;
+
+	ser = READ_ONCE(dev->iommu->device_ser);
+	if (ser && !(READ_ONCE(ser->hdr.flags) & IOMMU_SER_FLAG_INCOMING))
+		return ser;
+
+	return NULL;
+}
+
 int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser);
 void iommu_unpreserve_domain(struct iommu_domain *domain);
+int iommu_preserve_device(struct iommu_domain *domain,
+			  struct device *dev, u64 dma_owner_token);
+void iommu_unpreserve_device(struct device *dev);
+
+/**
+ * iommu_preserved_state() - Get preserved state of an IOMMU instance
+ * @iommu: IOMMU hardware instance
+ *
+ * Return: Pointer to preserved state, or NULL if not preserved.
+ */
+static inline struct iommu_hw_ser *iommu_preserved_state(struct iommu_device *iommu)
+{
+	return READ_ONCE(iommu->iommu_ser);
+}
 #else
 static inline int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler)
 {
@@ -27,6 +63,11 @@ static inline void iommu_liveupdate_unregister_flb(struct liveupdate_file_handle
 {
 }
 
+static inline struct iommu_device_ser *dev_iommu_preserved_state(struct device *dev)
+{
+	return NULL;
+}
+
 static inline int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser)
 {
 	return -EOPNOTSUPP;
@@ -35,5 +76,20 @@ static inline int iommu_preserve_domain(struct iommu_domain *domain, struct iomm
 static inline void iommu_unpreserve_domain(struct iommu_domain *domain)
 {
 }
+
+static inline int iommu_preserve_device(struct iommu_domain *domain,
+					struct device *dev, u64 dma_owner_token)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void iommu_unpreserve_device(struct device *dev)
+{
+}
+
+static inline struct iommu_hw_ser *iommu_preserved_state(struct iommu_device *iommu)
+{
+	return NULL;
+}
 #endif
 #endif /* _LINUX_IOMMU_LIVEUPDATE_H */
diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index 77f78c88c627..8da5988947f3 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -684,6 +684,10 @@ __iommu_copy_struct_to_user(const struct iommu_user_data *dst_data,
  *               resources shared/passed to user space IOMMU instance. Associate
  *               it with a nesting @parent_domain. It is required for driver to
  *               set @viommu->ops pointing to its own viommu_ops
+ * @preserve_device: Preserve state of a device for liveupdate.
+ * @unpreserve_device: Unpreserve state that was preserved earlier.
+ * @preserve_iommu: Preserve state of iommu translation hardware for liveupdate.
+ * @unpreserve_iommu: Unpreserve state of iommu that was preserved earlier.
  * @owner: Driver module providing these ops
  * @identity_domain: An always available, always attachable identity
  *                   translation.
@@ -740,6 +744,13 @@ struct iommu_ops {
 			   struct iommu_domain *parent_domain,
 			   const struct iommu_user_data *user_data);
 
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	int (*preserve_device)(struct device *dev, struct iommu_device_ser *device_ser);
+	void (*unpreserve_device)(struct device *dev, struct iommu_device_ser *device_ser);
+	int (*preserve_iommu)(struct iommu_device *iommu, struct iommu_hw_ser *iommu_ser);
+	void (*unpreserve_iommu)(struct iommu_device *iommu, struct iommu_hw_ser *iommu_ser);
+#endif
+
 	const struct iommu_domain_ops *default_domain_ops;
 	struct module *owner;
 	struct iommu_domain *identity_domain;
@@ -829,6 +840,7 @@ struct iommu_domain_ops {
  * @singleton_group: Used internally for drivers that have only one group
  * @max_pasids: number of supported PASIDs
  * @ready: set once iommu_device_register() has completed successfully
+ * @iommu_ser: preserved iommu state of outgoing kernel for liveupdate.
  */
 struct iommu_device {
 	struct list_head list;
@@ -838,6 +850,10 @@ struct iommu_device {
 	struct iommu_group *singleton_group;
 	u32 max_pasids;
 	bool ready;
+
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	struct iommu_hw_ser *iommu_ser;
+#endif
 };
 
 /**
@@ -877,6 +893,8 @@ struct iommu_fault_param {
  * @pci_32bit_workaround: Limit DMA allocations to 32-bit IOVAs
  * @require_direct: device requires IOMMU_RESV_DIRECT regions
  * @shadow_on_flush: IOTLB flushes are used to sync shadow tables
+ * @device_ser: preserved (outgoing) or restored (incoming) liveupdate state
+ *		of this device
  *
  * TODO: migrate other per device data pointers under iommu_dev_data, e.g.
  *	struct iommu_group	*iommu_group;
@@ -892,6 +910,9 @@ struct dev_iommu {
 	u32				pci_32bit_workaround:1;
 	u32				require_direct:1;
 	u32				shadow_on_flush:1;
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	struct iommu_device_ser		*device_ser;
+#endif
 };
 
 int iommu_device_register(struct iommu_device *iommu,
-- 
2.56.1.987.g2ec0ab4260-goog

