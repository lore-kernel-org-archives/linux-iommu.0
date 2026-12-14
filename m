Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211023;
	b=Df2b5U6bBSnCSQrbDzXUpSpj1vnZY4q3O70g68l3l2CsqQOuXpWXGwDQmllrTUsPNkqa
	 wU2Wpt0PsoxxZRr7Hg/b2+b/v02uhZmEBfeOA+4edD3xT7kPfimAKoMv8q+9R9NbAhHly
	 J4aoSLHyB9HpCX9Kn5DPpIQUqpe6F0ILM9/vC7uaay1K8kXmPWQh8fjNzgUHVvfzYEjEx
	 s0r8zr1ZCJxgyVocJtUWZlaiHPEtUQocmUlvCYizS2cNyNIS1EovZFk66FFLEsPbeaXrk
	 jugQ26dKjtO3k3eTLcL/VCx9+CnjUvZp2Ys3zfvAuq3ERY4adxwuujj90aD2QJe28tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SO+gD34VARONb62smUJB+Vzq0OQMyq+4TdGOzEGPmHU=;
	b=1Ka2ksH24xKkOIuIXQJN/kAG7r8iUnMaKyUDSEdVf4i2H9A4pWD2FGGGTfAY6oi7Y695
	 ubx411om6DHARYk5ClgHf6j/0RR71eOY6zfED8KvuQa95QJJThcSxLQCmn7WUT78kDF6n
	 YzghH3aMySBGpFwAamgCzMsl+FADfer4V+BA343JJGKuVOYnNRSO7PlZWKByHIeR0vxr7
	 iIPrd8sE5pWKnXGt5D/KWzGPP8sDjtd33LkIEzwpZnoacuk8XNqcazBTULVHw44OZnM4r
	 hluGaKkQrnf7H4SRa8c+yGDmOi4NUhMEYPRkSA82VgvZmuFkXqjI82L//S86RqRKzMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q6oM8MT7;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2859460A2607
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2859460A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q6oM8MT7
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86452e0ce56so3473250a34.0
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211022; x=1797815822; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SO+gD34VARONb62smUJB+Vzq0OQMyq+4TdGOzEGPmHU=;
        b=Q6oM8MT7a3B8Vz9blVaq0j/dFPv/aTQtG4l1jza21rHwxzhCEkmkXg4thfXb72XtPx
         vGyuJ8PAlzk/A0CzAuP4327kNPXu7tzWqLd3ETf6JfKrXFwJ9+uLdvaegHFavxWGmmli
         EiD4P5alr2K7YMQPM5oWqDFrZb8L23GB0zVFGhiNT/5tf+j8InUtIaRjDbpixSkUnhFl
         LUQykcRXs8c+b9b+E3g6i9lSnt1TaxNtYvdJAgAHhEDj5Ro/SEuc+ZjolheVFnzsoDgX
         2UJ0BHeYIdMIJDxJfhooDP6diLbFzIbmbixARDNvxx39y/sMapwi3VFRKpkSvCxA+K5T
         lLfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211022; x=1797815822;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SO+gD34VARONb62smUJB+Vzq0OQMyq+4TdGOzEGPmHU=;
        b=yplmCGTuaZ2oTdqVno7k41OY+lHCBdP7gx8vulkEbWygkWKNCYuu/gH7hNHANwKhID
         gmHZxQQ8R4DcpiGi+3s91tVYkpXhikbx3pUHB+ZSHJZc3zTmTC5w561mydM1zY31yU0E
         MtbzDTMOzhQXZCQw11eAmC6UF0enyaFxhgnFJ4ydgJJ6z0en0U2sI5dXdf2xaH3oOOlt
         bfWT/pOHaxUwcPQRZy5hv3zqdvuqeF3AhXbb1jpnwdPkG9xeDWLy1ua8juOmK674Ih/d
         oSp+5jxky5QqLU8bpQAv5gtEAdvh0PhQCoBlod/IlkoXnIrK9EVHtp+DaDghuMrMe2St
         m/lA==
X-Forwarded-Encrypted: i=1; AL+hErFCWzN279d8dGtNbJZ2HshstO9gvvL62cPme/g5JYb0lscmrclHkBk67WGNB3SXHldvaGow1g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9W6Z5cv9VrbF5I0nVZJXSjnCT1pY3M/3ehydg8c38wW2Ft1ME8
	GpXV2a6z9QWH5gxh5aKhZoqpcEZb4lpsYhdFlHiGC1tDYfjKLuL0h9RlaOM72Xse6xYYuj4cr5c
	steILWvmGWSEhAA==
X-Received: from iliy3.prod.google.com ([2002:a05:6e02:1183:b0:520:6d86:da98])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:179a:b0:717:da:ba3e with SMTP id 006d021491bc7-71c62362abamr5029672eaf.19.1797211021918;
 Sun, 13 Dec 2026 17:17:01 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:39 +0000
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
Message-ID: <20261214011648.1324877-10-skhawaja@google.com>
Subject: [PATCH v9 09/18] iommu: Add APIs to get iommu and device restored state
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

The restored state of the device, domain and IOMMU needs to be fetched
during boot in the next kernel. Add APIs that can be used to fetch the
restored state of a device, domain and IOMMU.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/liveupdate.c       | 70 +++++++++++++++++++++++++++++++
 include/linux/iommu-liveupdate.h | 72 ++++++++++++++++++++++++++++++++
 2 files changed, 142 insertions(+)

diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
index 07edd32dfaf3..22a42f5abe96 100644
--- a/drivers/iommu/liveupdate.c
+++ b/drivers/iommu/liveupdate.c
@@ -313,6 +313,76 @@ static int iommu_liveupdate_flb_get_incoming(struct iommu_flb_obj **flb_objp)
 	return 0;
 }
 
+/**
+ * iommu_for_each_restored_device() - Iterate on restored devices
+ * @fn: Iterator function to call for each restored device
+ * @arg: Argument to pass to iterator function
+ *
+ * Return: 0 on success, or an error.
+ */
+int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn,
+				   void *arg)
+{
+	struct iommu_device_ser *device_ser;
+	struct iommu_flb_obj *flb_obj;
+	struct kho_block_set_it it;
+	int ret;
+
+	ret = iommu_liveupdate_flb_get_incoming(&flb_obj);
+	if (ret)
+		return ret;
+
+	iommu_ser_set_for_each(&flb_obj->device_set, it, device_ser) {
+		ret = fn(device_ser, arg);
+		if (ret)
+			break;
+	}
+
+	liveupdate_flb_put_incoming(&iommu_flb);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(iommu_for_each_restored_device);
+
+/**
+ * iommu_get_restored_state() - Get restored state of an IOMMU HW
+ * @token: Token used to preserve this IOMMU HW
+ * @type: IOMMU type in preserved state
+ *
+ * Gets the preserved state of an IOMMU HW using token and the IOMMU type, and
+ * marks it as restored.
+ *
+ * Return: struct iommu_hw_ser on success, NULL if no preserved state found.
+ */
+struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type)
+{
+	struct iommu_hw_ser *iommu_ser;
+	struct iommu_flb_obj *flb_obj;
+	struct kho_block_set_it it;
+	int ret;
+
+	ret = iommu_liveupdate_flb_get_incoming(&flb_obj);
+	if (ret)
+		return NULL;
+
+	mutex_lock(&flb_obj->lock);
+	iommu_ser_set_for_each(&flb_obj->iommu_set, it, iommu_ser) {
+		if (iommu_ser->token == token && iommu_ser->type == type) {
+			iommu_ser->hdr.flags |= IOMMU_SER_FLAG_INCOMING;
+			break;
+		}
+	}
+	mutex_unlock(&flb_obj->lock);
+
+	/*
+	 * The incoming FLB data is only freed when the live update session
+	 * finishes, and iommufd does not allow its preserved files to finish,
+	 * so the returned state stays valid after the reference is dropped.
+	 */
+	liveupdate_flb_put_incoming(&iommu_flb);
+	return iommu_ser;
+}
+EXPORT_SYMBOL_GPL(iommu_get_restored_state);
+
 /*
  * The driver of every preserved IOMMU must restore its state. The IOMMU
  * drivers are initialized before the late initcalls, so preserved IOMMU state
diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
index 55af22d6c218..e79c92245e9c 100644
--- a/include/linux/iommu-liveupdate.h
+++ b/include/linux/iommu-liveupdate.h
@@ -13,6 +13,16 @@
 #include <linux/liveupdate.h>
 #include <linux/kho/abi/iommu.h>
 
+/**
+ * typedef iommu_restored_device_iter_fn - Callback for iterating restored devices
+ * @ser: Pointer to serialized device state
+ * @arg: User-defined context argument
+ *
+ * Return: 0 to continue iteration, or a negative error code to abort.
+ */
+typedef int (*iommu_restored_device_iter_fn)(struct iommu_device_ser *ser,
+					     void *arg);
+
 #ifdef CONFIG_IOMMU_LIVEUPDATE
 int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler);
 void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler);
@@ -37,6 +47,47 @@ static inline struct iommu_device_ser *dev_iommu_preserved_state(struct device *
 	return NULL;
 }
 
+/**
+ * iommu_domain_restored_state() - Get restored state of an IOMMU domain
+ * @domain: Pointer to struct iommu_domain to get restored state of.
+ *
+ * Return: Pointer to restored state on success, NULL on error.
+ */
+static inline struct iommu_domain_ser *
+iommu_domain_restored_state(struct iommu_domain *domain)
+{
+	struct iommu_domain_ser *ser;
+
+	ser = READ_ONCE(domain->domain_ser);
+	if (ser && (READ_ONCE(ser->hdr.flags) & IOMMU_SER_FLAG_INCOMING))
+		return ser;
+
+	return NULL;
+}
+
+/**
+ * dev_iommu_restored_state() - Get restored state of a device
+ * @dev: Target device
+ *
+ * Return: Restored state pointer or NULL.
+ */
+static inline struct iommu_device_ser *dev_iommu_restored_state(struct device *dev)
+{
+	struct iommu_device_ser *ser;
+
+	if (!dev->iommu)
+		return NULL;
+
+	ser = READ_ONCE(dev->iommu->device_ser);
+	if (ser && (READ_ONCE(ser->hdr.flags) & IOMMU_SER_FLAG_INCOMING))
+		return ser;
+
+	return NULL;
+}
+
+int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn,
+				   void *arg);
+struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type);
 int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser);
 void iommu_unpreserve_domain(struct iommu_domain *domain);
 int iommu_preserve_device(struct iommu_domain *domain,
@@ -68,6 +119,27 @@ static inline struct iommu_device_ser *dev_iommu_preserved_state(struct device *
 	return NULL;
 }
 
+static inline struct iommu_device_ser *dev_iommu_restored_state(struct device *dev)
+{
+	return NULL;
+}
+
+static inline struct iommu_domain_ser *
+iommu_domain_restored_state(struct iommu_domain *domain)
+{
+	return NULL;
+}
+
+static inline int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn, void *arg)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type)
+{
+	return NULL;
+}
+
 static inline int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser)
 {
 	return -EOPNOTSUPP;
-- 
2.56.1.987.g2ec0ab4260-goog

