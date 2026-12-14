Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211028;
	b=yA25e5I+fccg5/0v/qVFYsRxp203cO/y28e78KwSI3Sp8izLkQpwSoedmTx5gPb+WepB
	 GzbGYgXHyTFpjPqPJ0V6eEK4ZFJBXZcIPBwBOFV5m6K6dhhtwfwH9kbCBpRRBSk92Na3W
	 nYlw1+ovbIHrWkIv50kMYo3FQXoCOJTtOrLJVAw1UgeTgE5gABNSZn0SHu6ZnRHrpMDaH
	 CgCg7UOem9t20AEI3y08ZB+JeRweEZaTrVpu5zgsPDeVmciM2ApKYwHLkCkZGtaseEyJ+
	 nzMYwR7AptNsKWuPgbBM4NVK89KNgrwtpTUnqIV9bA4DckrKHK7A+pejzqvUP1y92Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hJjjezvX4RPrMJQWnBF6ORBQb+3D/Mtm46KUNsCPu74=;
	b=V7/2m1ZdVCrYTKAUo6WIClda6CuGFfj+KfWcb5xrQxjOfdZe8ma99+tLfpYMABFm8Bnb
	 rvsg+6DVy+1KPtgR/ZtYFgf/egHfpg57WBTuwyRsj4uIMSh03iGXllt8yytylKNTAxMM8
	 622VDZyWWk0NJ/+yUaMIyNy+7Vh5pqMDXEVOuZNy7dyphLokL/9sxsZrTPOg8pvPTDm0H
	 JjEv1xigETHYeePe7aW4ss5ITVTLJdpf3H1VA/RCknOrp6Ak1LYZNWkw2x1hfFEi9Kw8t
	 aU4D0K6jcrAdRIVdTCeaQBA+UR3+8D6mabwzkxTJ4IzRsEmzyawCEprm3wohNJMlAKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ApwJXt/8";
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854B360A2614
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 854B360A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ApwJXt/8
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6dd94f8fa25so2337148eaf.2
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211026; x=1797815826; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJjjezvX4RPrMJQWnBF6ORBQb+3D/Mtm46KUNsCPu74=;
        b=ApwJXt/8O+JtJG9Po4L0jzW5PcFftpUTxY/smZCkHjtLcIqBC0XleVuXQKx0OkqdfN
         CVwZ6JwZztBCADTwEJvOGeX2nCRYCxOT3j8Xks1EVvGM4Mcx1bICpsUF836WMgOIuRnX
         qRL0qL9DzWlx1VxPwb71GfB5yFqW4H0731wGc/BB93ma+m8GsmXAa9w4by5Bq4HsR1nO
         B5YAHLfc+dl/dES9+jY54G4mDF9ZmVGfcxhjX/JbXEb5xtWwOORVLWCSJFDSUocwevi8
         tDpOvAjyILHhVchtEUyicCoqXK5Qmg2xNuF6F/9/h0DyltCE8AnRb32xId1rR7taWyr+
         rptw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211026; x=1797815826;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJjjezvX4RPrMJQWnBF6ORBQb+3D/Mtm46KUNsCPu74=;
        b=xt4o3FNsGh4GOCI7od6c+yMU19CNG7mGRJ36vXBwDNtmMmBjVpPUCA6S4orG9hClUi
         89y5G9NCQj3+49r9ycEYxaUTI87SnZ2A+eGuQ4pFgiBL/NUmEdtZ5uB1btQaWsfXIRn1
         617uVxuMVxKBV1Iq1Vvqpv7L20dqzxBKJokV5SuaIHrh/BWt17PCilJ465cJICZ0fic5
         bLkKHK+QUH2cD+DUwd3YdzuiKVk7JigfUqrTgx7I/gNCnCHUkc1cs676yhC8GUVyZhFN
         ql5Go+tWc20cbmIOkTGNnD1Wrz/rfpd5ZjvePLEE6X5RYyzJjztaQ5WC2ZdF5TI37Lky
         9BOQ==
X-Forwarded-Encrypted: i=1; AL+hErF0C0PtHJj1dnq25ibvr/HuiN/aJ7IJqjY9JX81a3AJ2lVNXaLP3ga9Y3jBZgY46W6esuywkw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8/dhuq+q3HTkRh3FHr25OoXAj4MimLENoxBrZ7x1KTsMmo4HvW
	XAl5wMujxr+FHBuJKGKQh3pVjt0VCKt/sJtP8XkbwakfNtcv/u3SFU0a6SPFwRzm9Q8DwM6bHe1
	I7h+FV1KbfuMhDA==
X-Received: from iodf15.prod.google.com ([2002:a05:6602:62cf:b0:9c7:67b2:21c8])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1628:b0:6f5:6ba1:aeff with SMTP id 006d021491bc7-71c5fc42afemr6125922eaf.37.1797211026335;
 Sun, 13 Dec 2026 17:17:06 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:43 +0000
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
Message-ID: <20261214011648.1324877-14-skhawaja@google.com>
Subject: [PATCH v9 13/18] iommu: Restore and reattach preserved domains to devices
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Samiullah Khawaja <skhawaja@google.com>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

During default domain setup, restore the preserved domains by restoring
the page tables using restore() iommupt op. Associated the restored
domain with the iommu group of the preserved device, and reattach the
domain to the device.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
---
 drivers/iommu/iommu.c            | 181 ++++++++++++++++++++++++++++---
 drivers/iommu/liveupdate.c       | 116 ++++++++++++++++++++
 include/linux/iommu-liveupdate.h |  19 ++++
 3 files changed, 303 insertions(+), 13 deletions(-)

diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index b1c9fe854ac9..76d677221d7e 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -163,6 +163,8 @@ static void __iommu_group_set_domain_nofail(struct iommu_group *group,
 		group, new_domain, IOMMU_SET_DOMAIN_MUST_SUCCEED));
 }
 
+static int __iommu_group_alloc_blocking_domain(struct iommu_group *group);
+
 static int iommu_setup_default_domain(struct iommu_group *group,
 				      int target_type);
 static int iommu_create_device_direct_mappings(struct iommu_domain *domain,
@@ -513,6 +515,10 @@ static int iommu_init_device(struct device *dev)
 		goto err_free;
 	}
 
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	iommu_init_device_restored_data(dev);
+#endif
+
 	iommu_dev = ops->probe_device(dev);
 	if (IS_ERR(iommu_dev)) {
 		ret = PTR_ERR(iommu_dev);
@@ -577,7 +583,8 @@ static void iommu_deinit_device(struct device *dev)
 	 * Regardless, if a delayed attach never occurred, then the release
 	 * should still avoid touching any hardware configuration either.
 	 */
-	if (!dev->iommu->attach_deferred && ops->release_domain) {
+	if (!dev->iommu->attach_deferred && ops->release_domain &&
+	    !dev_iommu_restored_state(dev)) {
 		struct iommu_domain *release_domain = ops->release_domain;
 
 		/*
@@ -635,11 +642,39 @@ static bool iommu_group_liveupdate_reserved(struct iommu_group *group)
 	lockdep_assert_held(&group->mutex);
 	return group->liveupdate_reserved;
 }
+
+static int __iommu_group_reserve_liveupdate(struct iommu_group *group)
+{
+	lockdep_assert_held(&group->mutex);
+	if (group->liveupdate_reserved)
+		return -EBUSY;
+
+	if (!list_is_singular(&group->devices))
+		return -EOPNOTSUPP;
+
+	group->liveupdate_reserved = true;
+	return 0;
+}
+
+static void __iommu_group_unreserve_liveupdate(struct iommu_group *group)
+{
+	lockdep_assert_held(&group->mutex);
+	group->liveupdate_reserved = false;
+}
 #else
 static inline bool iommu_group_liveupdate_reserved(struct iommu_group *group)
 {
 	return false;
 }
+
+static inline int __iommu_group_reserve_liveupdate(struct iommu_group *group)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void __iommu_group_unreserve_liveupdate(struct iommu_group *group)
+{
+}
 #endif
 
 static int __iommu_probe_device(struct device *dev, struct list_head *group_list)
@@ -679,6 +714,16 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
 		goto err_put_group;
 	}
 
+	/*
+	 * A restored device keeps doing DMA through its preserved translation,
+	 * so it can't join an existing group: attaching the group's domain would
+	 * replace that translation, and failing the probe would leave it without
+	 * a group, so any driver could bind to it.
+	 */
+	if (dev_iommu_restored_state(dev) && group->default_domain)
+		panic("%s: restored device added to a group in use\n",
+		      dev_name(dev));
+
 	if (iommu_group_liveupdate_reserved(group)) {
 		ret = -EBUSY;
 		goto err_free_gdev;
@@ -723,6 +768,9 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
 err_free_gdev:
 	__iommu_group_free_device(group, gdev);
 err_put_group:
+	/* Without a group, any driver could bind to a restored device */
+	if (dev_iommu_restored_state(dev))
+		panic("%s: failed to probe restored device\n", dev_name(dev));
 	iommu_deinit_device(dev);
 	mutex_unlock(&group->mutex);
 	iommu_group_put(group);
@@ -748,6 +796,25 @@ int iommu_probe_device(struct device *dev)
 	return 0;
 }
 
+static void __iommu_group_remove_restored_device(struct iommu_group *group,
+						 struct device *dev)
+{
+	struct iommu_device_ser *device_ser;
+
+	lockdep_assert_held(&group->mutex);
+	device_ser = dev_iommu_restored_state(dev);
+	if (!device_ser)
+		return;
+
+	__iommu_group_unreserve_liveupdate(group);
+
+	if (!group->owner_cnt || group->owner != device_ser)
+		return;
+
+	group->owner_cnt = 0;
+	group->owner = NULL;
+}
+
 static void __iommu_group_free_device(struct iommu_group *group,
 				      struct group_device *grp_dev)
 {
@@ -759,13 +826,16 @@ static void __iommu_group_free_device(struct iommu_group *group,
 	trace_remove_device_from_group(group->id, dev);
 
 	/*
-	 * If the group has become empty then ownership must have been
-	 * released, and the current domain must be set back to NULL or
-	 * the default domain.
+	 * If the group has become empty then ownership must have been released,
+	 * and the current domain must be set back to NULL or the default
+	 * domain. A restored domain remains attached to the restored device on
+	 * removal.
 	 */
 	if (list_empty(&group->devices))
 		WARN_ON(group->owner_cnt ||
-			group->domain != group->default_domain);
+			(group->domain &&
+			 group->domain != group->default_domain &&
+			 !iommu_domain_restored_state(group->domain)));
 
 	kfree(grp_dev->name);
 	kfree(grp_dev);
@@ -778,6 +848,7 @@ static void __iommu_group_remove_device(struct device *dev)
 	struct group_device *device;
 
 	mutex_lock(&group->mutex);
+	__iommu_group_remove_restored_device(group, dev);
 	for_each_group_device(group, device) {
 		if (device->dev != dev)
 			continue;
@@ -3201,6 +3272,66 @@ int iommu_fwspec_add_ids(struct device *dev, const u32 *ids, int num_ids)
 }
 EXPORT_SYMBOL_GPL(iommu_fwspec_add_ids);
 
+static struct device *__iommu_group_restored_device(struct iommu_group *group)
+{
+	struct group_device *gdev;
+
+	for_each_group_device(group, gdev) {
+		if (dev_is_pci(gdev->dev) && dev_iommu_restored_state(gdev->dev))
+			return gdev->dev;
+	}
+
+	return NULL;
+}
+
+static int __iommu_device_restore_domain(struct device *dev)
+{
+	struct iommu_group *group = dev->iommu_group;
+	struct iommu_device_ser *device_ser;
+	struct iommu_domain *domain;
+	int ret;
+
+	lockdep_assert_held(&group->mutex);
+	if (group->domain)
+		return -EBUSY;
+
+	device_ser = dev_iommu_restored_state(dev);
+	if (!device_ser)
+		return -ENOENT;
+
+	/*
+	 * Ownership of groups with preserved devices is set during boot. These
+	 * will be reclaimed later by the entity (iommufd) that preserved them.
+	 * Claim ownership first so that even if the domain restoration fails,
+	 * no driver can bind to the device using default_domain.
+	 */
+	WARN_ON(group->owner);
+	group->owner = device_ser;
+	group->owner_cnt = 1;
+
+	/* A restored device must be the only device in its group */
+	ret = __iommu_group_reserve_liveupdate(group);
+	if (ret)
+		panic("%s: restored device shares its IOMMU group\n",
+		      dev_name(dev));
+
+	ret = __iommu_group_alloc_blocking_domain(group);
+	if (ret)
+		return ret;
+
+	/*
+	 * If attaching the restored domain fails below, the domain is not
+	 * leaked; it remains cached in domain_ser->restored_domain and will be
+	 * reused if the device is rescanned.
+	 */
+	domain = iommu_restore_domain(dev, device_ser);
+	if (IS_ERR(domain))
+		return PTR_ERR(domain);
+
+	/* The restored domain is attached with the restored device. */
+	return __iommu_group_set_domain(group, domain);
+}
+
 /**
  * iommu_setup_default_domain - Set the default_domain for the group
  * @group: Group to change
@@ -3217,9 +3348,10 @@ static int iommu_setup_default_domain(struct iommu_group *group,
 	struct iommu_domain *old_dom = group->default_domain;
 	struct group_device *gdev;
 	struct iommu_domain *dom;
+	struct device *dev;
 	bool direct_failed;
 	int req_type;
-	int ret;
+	int ret = 0;
 
 	lockdep_assert_held(&group->mutex);
 
@@ -3259,6 +3391,18 @@ static int iommu_setup_default_domain(struct iommu_group *group,
 
 	/* We must set default_domain early for __iommu_device_set_domain */
 	group->default_domain = dom;
+
+	/*
+	 * Preserved devices need to be attached to the restored domain. If the
+	 * restore fails, the group stays owned, so the default_domain is never
+	 * attached or used.
+	 */
+	dev = __iommu_group_restored_device(group);
+	if (dev) {
+		WARN_ON(__iommu_device_restore_domain(dev));
+		goto out_free_old;
+	}
+
 	if (!group->domain) {
 		/*
 		 * Drivers are not allowed to fail the first domain attach.
@@ -3629,14 +3773,10 @@ int iommu_group_reserve_liveupdate(struct iommu_group *group,
 	if (!group->owner_cnt || group->domain != domain)
 		return -EINVAL;
 
-	if (group->liveupdate_reserved || group->recovery_cnt)
+	if (group->recovery_cnt)
 		return -EBUSY;
 
-	if (!list_is_singular(&group->devices))
-		return -EOPNOTSUPP;
-
-	group->liveupdate_reserved = true;
-	return 0;
+	return __iommu_group_reserve_liveupdate(group);
 }
 
 /**
@@ -3646,7 +3786,7 @@ int iommu_group_reserve_liveupdate(struct iommu_group *group,
 void iommu_group_unreserve_liveupdate(struct iommu_group *group)
 {
 	guard(mutex)(&group->mutex);
-	group->liveupdate_reserved = false;
+	__iommu_group_unreserve_liveupdate(group);
 }
 #endif
 
@@ -4189,6 +4329,18 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 
 	guard(mutex)(&group->mutex);
 
+	/*
+	 * A restored device keeps its preserved translation across the reset.
+	 * ATS is never enabled on a preserved device, so there is no device
+	 * TLB to protect, and the restored state doesn't change while the
+	 * device is present, so pci_dev_reset_iommu_done() skips it as well.
+	 *
+	 * This is checked under the group mutex because the state of a
+	 * preserved device is only freed after its group is unreserved.
+	 */
+	if (dev_iommu_restored_state(&pdev->dev))
+		return 0;
+
 	/* A preserved device must keep its translation until the kexec */
 	if (iommu_group_liveupdate_reserved(group))
 		return -EBUSY;
@@ -4304,6 +4456,9 @@ void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 
 	guard(mutex)(&group->mutex);
 
+	if (dev_iommu_restored_state(&pdev->dev))
+		return;
+
 	gdev = __dev_to_gdev(&pdev->dev);
 	if (WARN_ON(!gdev))
 		return;
diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
index 22a42f5abe96..df14c5ab7af6 100644
--- a/drivers/iommu/liveupdate.c
+++ b/drivers/iommu/liveupdate.c
@@ -680,3 +680,119 @@ void iommu_unpreserve_device(struct device *dev)
 		iommu_group_unreserve_liveupdate(dev->iommu_group);
 }
 EXPORT_SYMBOL_GPL(iommu_unpreserve_device);
+
+static inline bool match_device_ser(struct iommu_device_ser *match,
+				    struct pci_dev *pdev)
+{
+	return match->devid == pci_dev_id(pdev) && match->pci_domain_nr == pci_domain_nr(pdev->bus);
+}
+
+/**
+ * iommu_init_device_restored_data() - Initialize restored state for device
+ * @dev: Target device
+ *
+ * Looks up incoming Live Update state for @dev and attaches it to the device if
+ * found.
+ */
+void iommu_init_device_restored_data(struct device *dev)
+{
+	struct iommu_device_ser *device_ser;
+	struct iommu_flb_obj *flb_obj;
+	struct kho_block_set_it it;
+	int ret;
+
+	if (!dev_is_pci(dev))
+		return;
+
+	ret = iommu_liveupdate_flb_get_incoming(&flb_obj);
+	if (ret)
+		return;
+
+	mutex_lock(&flb_obj->lock);
+	iommu_ser_set_for_each(&flb_obj->device_set, it, device_ser) {
+		if (match_device_ser(device_ser, to_pci_dev(dev))) {
+			device_ser->hdr.flags |= IOMMU_SER_FLAG_INCOMING;
+			/*
+			 * The incoming FLB data is only freed when the live
+			 * update session finishes, which iommufd does not
+			 * allow, so device_ser stays valid.
+			 */
+			WRITE_ONCE(dev->iommu->device_ser, device_ser);
+			break;
+		}
+	}
+
+	mutex_unlock(&flb_obj->lock);
+	liveupdate_flb_put_incoming(&iommu_flb);
+}
+EXPORT_SYMBOL_GPL(iommu_init_device_restored_data);
+
+/**
+ * iommu_restore_domain() - Restore a preserved domain for a device
+ * @dev: Target device
+ * @ser: Serialized device state
+ *
+ * Restores or reuses a restored preserved domain for @dev from serialized state
+ * @ser.
+ *
+ * Return: Restored iommu_domain pointer, or ERR_PTR.
+ */
+struct iommu_domain *iommu_restore_domain(struct device *dev,
+					  struct iommu_device_ser *ser)
+{
+	struct iommu_domain_ser *domain_ser;
+	struct iommu_flb_obj *flb_obj;
+	struct iommu_domain *domain;
+	struct pt_iommu *pt;
+	int ret;
+
+	ret = iommu_liveupdate_flb_get_incoming(&flb_obj);
+	if (ret)
+		return ERR_PTR(ret);
+
+	mutex_lock(&flb_obj->lock);
+
+	/* Preserved device should have a preserved domain */
+	if (!ser->attachment.domain_phys) {
+		domain = ERR_PTR(-EINVAL);
+		goto out;
+	}
+
+	domain_ser = phys_to_virt(ser->attachment.domain_phys);
+	if (domain_ser->restored_domain) {
+		domain = domain_ser->restored_domain;
+		goto out;
+	}
+
+	domain_ser->hdr.flags |= IOMMU_SER_FLAG_INCOMING;
+	domain = iommu_paging_domain_alloc_flags(dev, IOMMU_ALLOC_LIVEUPDATE_RESTORE);
+	if (IS_ERR(domain))
+		goto out;
+
+	pt = iommupt_from_domain(domain);
+	if (!pt) {
+		iommu_domain_free(domain);
+		domain = ERR_PTR(-EOPNOTSUPP);
+		goto out;
+	}
+
+	ret = pt->ops->restore(pt, domain_ser);
+	if (ret) {
+		iommu_domain_free(domain);
+		domain = ERR_PTR(ret);
+		goto out;
+	}
+
+	WRITE_ONCE(domain->domain_ser, domain_ser);
+	/*
+	 * The incoming FLB data is only freed when the live update session
+	 * finishes, and iommufd does not allow its preserved files to finish,
+	 * so domain_ser and the cached restored domain stay valid.
+	 */
+	domain_ser->restored_domain = domain;
+
+out:
+	mutex_unlock(&flb_obj->lock);
+	liveupdate_flb_put_incoming(&iommu_flb);
+	return domain;
+}
diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
index e79c92245e9c..8b5ec686fa82 100644
--- a/include/linux/iommu-liveupdate.h
+++ b/include/linux/iommu-liveupdate.h
@@ -13,6 +13,12 @@
 #include <linux/liveupdate.h>
 #include <linux/kho/abi/iommu.h>
 
+/*
+ * Internal domain_alloc_paging_flags() flag to allocate the restored domain of
+ * a device preserved across live update.
+ */
+#define IOMMU_ALLOC_LIVEUPDATE_RESTORE	(1U << 31)
+
 /**
  * typedef iommu_restored_device_iter_fn - Callback for iterating restored devices
  * @ser: Pointer to serialized device state
@@ -85,8 +91,11 @@ static inline struct iommu_device_ser *dev_iommu_restored_state(struct device *d
 	return NULL;
 }
 
+struct iommu_domain *iommu_restore_domain(struct device *dev,
+					  struct iommu_device_ser *ser);
 int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn,
 				   void *arg);
+void iommu_init_device_restored_data(struct device *dev);
 struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type);
 int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser);
 void iommu_unpreserve_domain(struct iommu_domain *domain);
@@ -130,11 +139,21 @@ iommu_domain_restored_state(struct iommu_domain *domain)
 	return NULL;
 }
 
+static inline struct iommu_domain *iommu_restore_domain(struct device *dev,
+							struct iommu_device_ser *ser)
+{
+	return ERR_PTR(-EOPNOTSUPP);
+}
+
 static inline int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn, void *arg)
 {
 	return -EOPNOTSUPP;
 }
 
+static inline void iommu_init_device_restored_data(struct device *dev)
+{
+}
+
 static inline struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type)
 {
 	return NULL;
-- 
2.56.1.987.g2ec0ab4260-goog

