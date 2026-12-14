Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211018;
	b=yR9xIisdt0HpebBszV1qd3H472zHbxwhfggiOb1s8tZEik7JGanXbVBB/Ntt4H8NZsv9
	 kM6aFxH7dEJNJxMcThYToJEnAYaBRsOFV9LhoLrK+Z/cV0uDR20tqOxbRGN+zGjVsRdB3
	 gMWxbCZBem/cbCNbh3LGqfkOH0o+NKdHsolmwcZ4utxlo0ZeFY/56YWE1dCcKFIMZEkpk
	 fG9xV4sXV9s72dloS2MG/bRGEkxwWOTDZm5Ysetma/yWiuVnfItXtO5hJxR/hSNDZl0x6
	 CcSnbiUmHqbXtXE7OCiZQDc2XNGlolMt3djD//zaQt3wMjSlZuP2ZkHIsg57XDihXxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LbQX4jpWSDxoDniHNsTWB4RHfoIpqwlYmxm4ppvRSVA=;
	b=FzdI+RiQFEmoQzuHIGtW8V2hWXIhgMDzQlZOPeMjfFsY8Zly+m1xj8d2tmVgGb2vpdPE
	 F6OP0p9iWwmKKh8Zj0c2Yjnq77NBvVnVUl4UPMeTpPKG1oE9r6BK64fIzY+0J76LChQdT
	 lyAoqpseufLVp3vP0QUlzODsjfOFCsNTaXHTB0A1EWPSHrKBTJXkg+sbahpEDSVkQLkLH
	 inm89khkF5E2OAb/JFkXOPFAKuAGC/7zlKKM4eCtOe2xo4wIk1g2xAR/u/xcREugXYA0I
	 eb9zNc+GxA/IzGC8ikFpOtvj/OUcIQzU94IsCdI7wSrSIadHDJqnRBcu2f8fB4LUaIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFQEYEb8;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5516A60A3819
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5516A60A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFQEYEb8
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4f327bb8235so2989154fac.1
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211017; x=1797815817; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LbQX4jpWSDxoDniHNsTWB4RHfoIpqwlYmxm4ppvRSVA=;
        b=oFQEYEb8myYsYWvrm2QkxqJE9g/KEV4j2Mr0lup73/dsoriLIu/PT8S5vOQkIq5EjV
         43hWbWUlJa5LAb15auG6ycwQkgNSVNu/kntMCePGlraOJpOdO/zSPkhblpbj9W8VDM5g
         FwQItchbmdyywU6iWgVAvkxuhA3Dit38s6xkrnvE1gctSVWMeZXoP3luCfZC76bAJpeh
         sSBlVE5SwTT+EH8KugjW4FWiAvPwaU9w3YlHEzpY6LfM8JmSPx+YR8ervyu23MvHVOaW
         Ls1UXSWkH+t53lORq2djR6ngOGbCsJ18TdUhaa1fZDNlxsSpr5Dl7UXq+7LuJTRxGC0j
         usTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211017; x=1797815817;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LbQX4jpWSDxoDniHNsTWB4RHfoIpqwlYmxm4ppvRSVA=;
        b=jXCQyv/er8iYGkld4MKFRP/aHyoq8uL15xUzJTwQxaX+OZlzQ8h+hjQP/0AyeHchh0
         pAujvyFp+WPvoOldoqbAQRQL4bDCgnP+D/LuYELeourZxC7ppQ4IS89xPHIe4g9dfuxm
         JI63hRLdfc04wlPSWaWzu5mUoASHQ6hlZRxo/wCxm67YhUYtOI5MU4F3zmH5kFuifVDT
         p1OOY8O4+EFdZ7h+PkTKGTIEH2hVtKJ0ds/mmnRJSX7bqXXcdwsey+DkgSNknt5rBHKz
         izmbAIPjNDjAxKep2X/uIxUR/w5S4OKBktthCiwyE3pA/re8YQtrIr94P23A6z45K1D0
         nVOQ==
X-Forwarded-Encrypted: i=1; AL+hErHVXjSYNLrVaMJxd2eZu3CMctaIbKGPWr3YWvU6ASCe+UveigsHn0SehGla1z4f5pcJ4/MgWA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+5s11P5QjmEjr78vRIgIir+PH3vGAeF5DK7QAj68X/AlZ7Zjbp
	+5hHQdY9kS/BspSiZPtu6MVtwvPwBt+IGyZOmBwXTnhh7GLAygMcRFNblHPuBytgym+20S/rM3n
	o0P1zkI4PE+ENbQ==
X-Received: from ilbdx17-n1.prod.google.com ([2002:a05:6e02:4211:10b0:54f:4b24:f5d9])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:179a:b0:717:da:ba3e with SMTP id 006d021491bc7-71c62362abamr5029530eaf.19.1797211017169;
 Sun, 13 Dec 2026 17:16:57 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:35 +0000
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
Message-ID: <20261214011648.1324877-6-skhawaja@google.com>
Subject: [PATCH v9 05/18] iommu: Implement IOMMU domain preservation
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Samiullah Khawaja <skhawaja@google.com>, Pranjal Shrivastava <praan@google.com>, 
	Ankit Soni <Ankit.Soni@amd.com>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vipin Sharma <vipinsh@google.com>, Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

Add IOMMU domain preserve and unpreserve APIs that can be used to
preserve an IOMMU domain across liveupdate. These APIs use the iommupt
preserve and unpreserve ops of the domain to perform the respective live
update operations.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
---
 drivers/iommu/liveupdate.c       | 120 +++++++++++++++++++++++++++++++
 include/linux/iommu-liveupdate.h |  11 +++
 include/linux/iommu.h            |   5 ++
 3 files changed, 136 insertions(+)

diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
index e98b92e41a96..255b8d6da1a3 100644
--- a/drivers/iommu/liveupdate.c
+++ b/drivers/iommu/liveupdate.c
@@ -37,6 +37,7 @@
 #define pr_fmt(fmt)    "iommu: liveupdate: " fmt
 
 #include <linux/errno.h>
+#include <linux/generic_pt/iommu.h>
 #include <linux/iommu-liveupdate.h>
 #include <linux/iommu.h>
 #include <linux/kexec_handover.h>
@@ -67,6 +68,35 @@ struct iommu_flb_obj {
 	struct iommu_ser_set device_set;
 };
 
+/*
+ * Reserve a new serialized object at the end of the set. The deleted objects
+ * are not reused, so the objects never move and can be referenced by their
+ * physical address.
+ */
+static void *iommu_ser_set_alloc(struct iommu_ser_set *set)
+{
+	struct iommu_hdr_ser *hdr;
+	int ret;
+
+	ret = kho_block_set_grow(&set->bs, set->count + 1);
+	if (ret)
+		return ERR_PTR(ret);
+
+	if (!set->count)
+		kho_block_set_it_init(&set->it, &set->bs);
+
+	hdr = kho_block_set_it_reserve_entry(&set->it);
+	if (WARN_ON_ONCE(!hdr))
+		return ERR_PTR(-ENOSPC);
+
+	set->count++;
+	*set->head_pa = kho_block_set_head_pa(&set->bs);
+
+	hdr->ref_count = 1;
+	hdr->size = set->bs.entry_size;
+	return hdr;
+}
+
 /*
  * Restore a set of serialized objects from the previous kernel. The objects
  * are read using the size recorded by the previous kernel in their header,
@@ -251,3 +281,93 @@ void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler)
 	liveupdate_unregister_flb(handler, &iommu_flb);
 }
 EXPORT_SYMBOL_GPL(iommu_liveupdate_unregister_flb);
+
+/**
+ * iommu_preserve_domain() - Preserve an IOMMU domain across live update
+ * @domain: Domain to preserve
+ * @ser: Pointer to receive the virtual serialized domain state handle
+ *
+ * Return: 0 on success, or negative error code.
+ */
+int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser)
+{
+	struct pt_iommu *pt = iommupt_from_domain(domain);
+	struct iommu_domain_ser *domain_ser;
+	struct iommu_flb_obj *flb_obj;
+	int ret;
+
+	if (!pt || !pt->ops->preserve || !pt->ops->unpreserve)
+		return -EOPNOTSUPP;
+
+	ret = liveupdate_flb_get_outgoing(&iommu_flb, (void **)&flb_obj);
+	if (ret)
+		return ret;
+
+	mutex_lock(&flb_obj->lock);
+	if (domain->domain_ser) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
+	domain_ser = iommu_ser_set_alloc(&flb_obj->domain_set);
+	if (IS_ERR(domain_ser)) {
+		ret = PTR_ERR(domain_ser);
+		goto out_unlock;
+	}
+
+	ret = pt->ops->preserve(pt, domain_ser);
+	if (ret) {
+		domain_ser->hdr.flags |= IOMMU_SER_FLAG_DELETED;
+		goto out_unlock;
+	}
+
+	WRITE_ONCE(domain->domain_ser, domain_ser);
+	*ser = domain_ser;
+	ret = 0;
+out_unlock:
+	mutex_unlock(&flb_obj->lock);
+	liveupdate_flb_put_outgoing(&iommu_flb);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(iommu_preserve_domain);
+
+/**
+ * iommu_unpreserve_domain() - Unpreserve a preserved IOMMU domain
+ * @domain: Domain to unpreserve
+ */
+void iommu_unpreserve_domain(struct iommu_domain *domain)
+{
+	struct pt_iommu *pt = iommupt_from_domain(domain);
+	struct iommu_domain_ser *domain_ser;
+	struct iommu_flb_obj *flb_obj;
+	int ret;
+
+	if (WARN_ON(!pt || !pt->ops->unpreserve))
+		return;
+
+	ret = liveupdate_flb_get_outgoing(&iommu_flb, (void **)&flb_obj);
+	if (WARN_ON(ret))
+		return;
+
+	mutex_lock(&flb_obj->lock);
+	if (!domain->domain_ser)
+		goto out_unlock;
+
+	/*
+	 * There is no check for attached devices here. The correctness relies
+	 * on the Live Update Orchestrator's session lifecycle. All resources
+	 * (iommufd, vfio devices) are preserved within a single session. If the
+	 * session is torn down, the .unpreserve callbacks for all files will be
+	 * invoked, ensuring a consistent cleanup without needing explicit
+	 * refcounting for the serialized objects here.
+	 */
+	domain_ser = domain->domain_ser;
+	pt->ops->unpreserve(pt, domain_ser);
+	WRITE_ONCE(domain_ser->hdr.flags,
+		   domain_ser->hdr.flags | IOMMU_SER_FLAG_DELETED);
+	WRITE_ONCE(domain->domain_ser, NULL);
+out_unlock:
+	mutex_unlock(&flb_obj->lock);
+	liveupdate_flb_put_outgoing(&iommu_flb);
+}
+EXPORT_SYMBOL_GPL(iommu_unpreserve_domain);
diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
index d12fe34ee83e..d33a616c95f4 100644
--- a/include/linux/iommu-liveupdate.h
+++ b/include/linux/iommu-liveupdate.h
@@ -15,6 +15,8 @@
 #ifdef CONFIG_IOMMU_LIVEUPDATE
 int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler);
 void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler);
+int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser);
+void iommu_unpreserve_domain(struct iommu_domain *domain);
 #else
 static inline int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler)
 {
@@ -24,5 +26,14 @@ static inline int iommu_liveupdate_register_flb(struct liveupdate_file_handler *
 static inline void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler)
 {
 }
+
+static inline int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void iommu_unpreserve_domain(struct iommu_domain *domain)
+{
+}
 #endif
 #endif /* _LINUX_IOMMU_LIVEUPDATE_H */
diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index ef5043752a36..77f78c88c627 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -14,6 +14,7 @@
 #include <linux/err.h>
 #include <linux/of.h>
 #include <linux/iova_bitmap.h>
+#include <linux/kho/abi/iommu.h>
 #include <uapi/linux/iommufd.h>
 
 #define IOMMU_READ	(1 << 0)
@@ -249,6 +250,10 @@ struct iommu_domain {
 			struct list_head next;
 		};
 	};
+
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	struct iommu_domain_ser *domain_ser;
+#endif
 };
 
 static inline bool iommu_is_dma_domain(struct iommu_domain *domain)
-- 
2.56.1.987.g2ec0ab4260-goog

