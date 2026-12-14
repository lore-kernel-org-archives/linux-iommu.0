Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211031;
	b=G/2zvRLfUZvwuH/ALeeOtDQOCFak80H/Bi4n3KTZRm7OowfgpFqCxPSJO9ZPtBtuxnVb
	 fsc68B1z5OkoWBrDPwLaQqQh12Az91RgPJJzbYn+C/+Cnu1D2rxs5eKZcIAPzWG6xWZV1
	 rbayzoqWqYvSCIQfyLEda1w9OTH/lm/TmeQqEKGEiRggwrk8gHN/bZHJBP0b1hYsdt/+8
	 KWo3qFipH/t70u6imxt6Y6DgZ4Gx3HWYJa65aSVSnG4SAD1tzdclMCl64FsVS3t8RQjrK
	 otwZn2DWEUu+7rYNi+x6riV8CiPMIUowtuUrlslZHwWMh2O+U/Y2nJiHtm1wza+2Edw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YcdLBZsOOAjmQS25uEngPtEteuDmNpCzbll9X+xPWsc=;
	b=LJr6VYaQu7Zf9/ENrhFY0Gvw3v5J5j/Lt7YeKeRM9lVtRX9jcqEnL5IFSq3Pw9sp1NSP
	 HP6HFvBtAXqnGx23MCwxwkKWL0rAcBn67BmQ4bB1i3zLMYR347nCiokFGmEjMy2YSxht2
	 TJPVnA2exj0Dqu5/Ipp3Gl3+eDaqYF62jNn6lwstfS4zkJdz6zUA43VOdGZW9k9YFGM4V
	 9e16a0b9VXE25BszX0AU2eli+RprYSmcjD3UCcbnCW5Hj4pz0J3sB+K/nf0VZDCKXbux+
	 dqQTuczIQHNBRBZbkKs2Tkz1DhqyQeG8pWfvnFZb4aM1ItB1Km/mcwt+tRNelPwO8Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fbah1oo7;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1114B60A261E
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1114B60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fbah1oo7
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71be386bb06so6363989eaf.1
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211030; x=1797815830; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcdLBZsOOAjmQS25uEngPtEteuDmNpCzbll9X+xPWsc=;
        b=Fbah1oo7W9cVwvG9CCDUGwgVcMTLFulB7j2uL3VxjR4+sINRkr2bAsJ1ojGaMaG6r0
         4Rcpim2195nAl5oo55+c3J3YpPGi4zMbX+3SxdLqy5/UrMrf0iHao3Ex2SY7R1rCV2JY
         AyjLi3OkcKwLKbJqvC6YWhWijq6320kLvw0MUSCrbLwHJ6UdOMImOS725gdKGGBN7ovZ
         4WtcnYEAmVvvtaL1ebBkf4lQ37/tHN33ygo2mM6QXwI25/34Y6EsPEad9KMwaEZcUlpF
         jRaRs8zaulVx0pFccuAEc31ylSoSU3LnWYq5F4fBdXGsoiRgVCRY28xR4jH58ivYIPJU
         ekjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211030; x=1797815830;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcdLBZsOOAjmQS25uEngPtEteuDmNpCzbll9X+xPWsc=;
        b=2LMMMVtGAslxGcRb9WbUq2b2gsp/jLs7trbOBXm2u+z/bXDLxUAYYH0T7bEa52RQNQ
         hURPg18Ke+z0KAj/qzz6K4X9Vq2uVTkKmoxikpHAEPrienJdn1aGaNrw93J5kwOvD9t2
         m4fqrbb5rPHEfeqDWrtYbCdngVvh/pl2q9FvWO000fMw6yCqGmZNRvkzzP0ltm5iXqe1
         BiSKyKNgk8MvKD8JA6N3fhKC4DYYfq1iYuUy4QtY53A1b7fh8ANGZaF4ex/hl9FhMXlL
         sMnbD6Ya7xqkFVc9IwMLyEDzvmkAIVEULpd47hXy+Xg2vME4+0dGmgHJjk2ZNM69aLWg
         aqlw==
X-Forwarded-Encrypted: i=1; AL+hErFtseCC/f249sym5R7YJTZFA8qi7yGbeHLd8OHP+kuUMedmLrFmCbbf/mUNNGWYcZgvE+l3wg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+wmj/YbZfPXpj1D0WXLDSRAof9fNxsZ92DYyiYHPvqoGe1Oyni
	4R2dt1CQaM8NRCVr24kmFOXex4ZY/YYK/L06u5uiKk+6cUDw7BRkvYszKqLacb9kGTPXKgweJXn
	LAgvhf2s8D7adsA==
X-Received: from ilbdw18-n1.prod.google.com ([2002:a05:6e02:4112:10b0:523:a008:3bb])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:61e:b0:713:da3b:938f with SMTP id 006d021491bc7-71c5fbb0d31mr5949522eaf.50.1797211029782;
 Sun, 13 Dec 2026 17:17:09 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:46 +0000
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
Message-ID: <20261214011648.1324877-17-skhawaja@google.com>
Subject: [PATCH v9 16/18] iommufd: Persist iommu hardware pagetables for live update
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: YiFei Zhu <zhuyifei@google.com>, Samiullah Khawaja <skhawaja@google.com>, 
	Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

From: YiFei Zhu <zhuyifei@google.com>

Register iommufd with the LUO framework and implement the preserve and
unpreserve ops to save marked HWPTs.

To make sure mappings do not change during preserved state, count the
preserved domains of an IOAS in iopt->num_preserved_domains. While an
IOAS has preserved domains it is immutable, and map, unmap and SW MSI
install attempts fail with -EBUSY. This is synchronized using the
domains_rwsem to prevent races with concurrent mapping operations.

The preserve callback iterates over the marked HWPTs, verifies that the
backing memory pages are preserved, and calls iommu_preserve_domain() to
preserve the associated IOMMU domain. Once the iommufd is preserved, the
mark ioctl fails with -EBUSY.

Signed-off-by: YiFei Zhu <zhuyifei@google.com>
Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
---
 MAINTAINERS                             |   1 +
 drivers/iommu/iommufd/driver.c          |   8 +
 drivers/iommu/iommufd/io_pagetable.c    |  29 ++
 drivers/iommu/iommufd/iommufd_private.h |  18 ++
 drivers/iommu/iommufd/liveupdate.c      | 383 ++++++++++++++++++++++++
 drivers/iommu/iommufd/main.c            |  14 +-
 include/linux/kho/abi/iommufd.h         |  56 ++++
 7 files changed, 508 insertions(+), 1 deletion(-)
 create mode 100644 include/linux/kho/abi/iommufd.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 8928e3670769..21131a0eb40c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14222,6 +14222,7 @@ F:	drivers/iommu/iommufd/liveupdate.c
 F:	drivers/iommu/liveupdate.c
 F:	include/linux/iommu-liveupdate.h
 F:	include/linux/kho/abi/iommu.h
+F:	include/linux/kho/abi/iommufd.h
 
 IOMMUFD
 M:	Jason Gunthorpe <jgg@nvidia.com>
diff --git a/drivers/iommu/iommufd/driver.c b/drivers/iommu/iommufd/driver.c
index 4512a1ceeb31..bd5c2a22ea51 100644
--- a/drivers/iommu/iommufd/driver.c
+++ b/drivers/iommu/iommufd/driver.c
@@ -244,6 +244,14 @@ int iommufd_sw_msi_install(struct iommufd_ctx *ictx,
 	if (!test_bit(msi_map->id, hwpt_paging->present_sw_msi.bitmap)) {
 		int rc;
 
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+		struct io_pagetable *iopt = &hwpt_paging->ioas->iopt;
+
+		/* The IOAS is immutable while it has preserved domains */
+		guard(rwsem_read)(&iopt->domains_rwsem);
+		if (iopt->num_preserved_domains)
+			return -EBUSY;
+#endif
 		rc = iommu_map(hwpt_paging->common.domain, iova,
 			       msi_map->msi_addr, PAGE_SIZE,
 			       IOMMU_WRITE | IOMMU_READ | IOMMU_MMIO,
diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
index 6118f1d10015..71d6c802d0f2 100644
--- a/drivers/iommu/iommufd/io_pagetable.c
+++ b/drivers/iommu/iommufd/io_pagetable.c
@@ -30,6 +30,19 @@ struct iopt_pages_list {
 	unsigned long length;
 };
 
+static bool iopt_liveupdate_immutable(const struct io_pagetable *iopt)
+{
+	bool immutable = false;
+
+	lockdep_assert_held(&iopt->domains_rwsem);
+
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	/* iopt becomes immutable once liveupdate preservation starts */
+	immutable = iopt->num_preserved_domains;
+#endif
+	return immutable;
+}
+
 struct iopt_area *iopt_area_contig_init(struct iopt_area_contig_iter *iter,
 					struct io_pagetable *iopt,
 					unsigned long iova,
@@ -384,6 +397,11 @@ int iopt_map_pages(struct io_pagetable *iopt, struct list_head *pages_list,
 		return rc;
 
 	down_read(&iopt->domains_rwsem);
+	if (iopt_liveupdate_immutable(iopt)) {
+		rc = -EBUSY;
+		goto out_unlock_domains;
+	}
+
 	rc = iopt_fill_domains_pages(pages_list);
 	if (rc)
 		goto out_unlock_domains;
@@ -770,6 +788,12 @@ static int iopt_unmap_iova_range(struct io_pagetable *iopt, unsigned long start,
 again:
 	down_read(&iopt->domains_rwsem);
 	down_write(&iopt->iova_rwsem);
+
+	if (iopt_liveupdate_immutable(iopt)) {
+		rc = -EBUSY;
+		goto out_unlock_iova;
+	}
+
 	while ((area = iopt_area_iter_first(iopt, start, last))) {
 		unsigned long area_last = iopt_area_last_iova(area);
 		unsigned long area_first = iopt_area_iova(area);
@@ -1564,6 +1588,11 @@ int iopt_add_access(struct io_pagetable *iopt, struct iommufd_access *access)
 
 	down_write(&iopt->domains_rwsem);
 	down_write(&iopt->iova_rwsem);
+	if (iopt_liveupdate_immutable(iopt)) {
+		rc = -EBUSY;
+		goto out_unlock;
+	}
+
 	rc = xa_alloc(&iopt->access_list, &new_id, access, xa_limit_16b,
 		      GFP_KERNEL_ACCOUNT);
 
diff --git a/drivers/iommu/iommufd/iommufd_private.h b/drivers/iommu/iommufd/iommufd_private.h
index e330ee6759b7..6ec32bcae179 100644
--- a/drivers/iommu/iommufd/iommufd_private.h
+++ b/drivers/iommu/iommufd/iommufd_private.h
@@ -48,6 +48,8 @@ struct iommufd_ctx {
 #define IOMMUFD_OBJ_LIVEUPDATE_MARK XA_MARK_1
 	/* @liveupdate_mutex: Protects the preservation of HWPTs. */
 	struct mutex liveupdate_mutex;
+	/* @liveupdate_preserved: The iommufd is preserved, protected by liveupdate_mutex */
+	bool liveupdate_preserved;
 #endif
 	wait_queue_head_t destroy_wait;
 	struct rw_semaphore ioas_creation_lock;
@@ -98,6 +100,9 @@ struct io_pagetable {
 	/* IOVA that cannot be allocated, struct iopt_reserved */
 	struct rb_root_cached reserved_itree;
 	u8 disable_large_pages;
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	u32 num_preserved_domains;
+#endif
 	unsigned long iova_alignment;
 };
 
@@ -399,6 +404,7 @@ struct iommufd_hwpt_paging {
 	bool enforce_cache_coherency : 1;
 	bool nest_parent : 1;
 #ifdef CONFIG_IOMMU_LIVEUPDATE
+	bool liveupdate_preserved;
 	u64 liveupdate_token;
 #endif
 	/* Head at iommufd_ioas::hwpt_list */
@@ -747,7 +753,19 @@ int iommufd_hw_queue_alloc_ioctl(struct iommufd_ucmd *ucmd);
 void iommufd_hw_queue_destroy(struct iommufd_object *obj);
 
 #ifdef CONFIG_IOMMU_LIVEUPDATE
+int iommufd_liveupdate_register(void);
+void iommufd_liveupdate_unregister(void);
+
 int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd);
+#else
+static inline int iommufd_liveupdate_register(void)
+{
+	return 0;
+}
+
+static inline void iommufd_liveupdate_unregister(void)
+{
+}
 #endif
 
 #ifdef CONFIG_IOMMUFD_TEST
diff --git a/drivers/iommu/iommufd/liveupdate.c b/drivers/iommu/iommufd/liveupdate.c
index 39c2045b5e1a..982403e36ed6 100644
--- a/drivers/iommu/iommufd/liveupdate.c
+++ b/drivers/iommu/iommufd/liveupdate.c
@@ -8,10 +8,32 @@
 #define pr_fmt(fmt) "iommufd: " fmt
 
 #include <linux/file.h>
+#include <linux/iommu-liveupdate.h>
 #include <linux/iommufd.h>
+#include <linux/kexec_handover.h>
+#include <linux/kho/abi/iommufd.h>
 #include <linux/liveupdate.h>
+#include <linux/mm.h>
+#include <linux/vmalloc.h>
 
 #include "iommufd_private.h"
+#include "io_pagetable.h"
+
+static int iopt_inc_num_preserved_domains(struct io_pagetable *iopt)
+{
+	guard(rwsem_write)(&iopt->domains_rwsem);
+	/* In-kernel access users, such as emulated devices, are not supported */
+	if (!xa_empty(&iopt->access_list))
+		return -EOPNOTSUPP;
+	return ++iopt->num_preserved_domains;
+}
+
+static void iopt_dec_num_preserved_domains(struct io_pagetable *iopt)
+{
+	guard(rwsem_write)(&iopt->domains_rwsem);
+	if (!WARN_ON(!iopt->num_preserved_domains))
+		iopt->num_preserved_domains--;
+}
 
 int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
 {
@@ -40,6 +62,20 @@ int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
 		goto out_unlock;
 	}
 
+	/* The marks and tokens can't change once the iommufd is preserved. */
+	if (ictx->liveupdate_preserved) {
+		rc = -EBUSY;
+		goto out_unlock;
+	}
+
+	/* Kernel managed and software only HWPTs are not supported. */
+	if (hwpt->auto_domain ||
+	    (IS_ENABLED(CONFIG_IOMMUFD_NOIOMMU) &&
+	     hwpt->common.domain->owner == &iommufd_noiommu_ops)) {
+		rc = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
 	xas_for_each_marked(&xas, obj, ULONG_MAX, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
 		struct iommufd_hwpt_paging *hwpt_marked;
 
@@ -73,3 +109,350 @@ int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
 	iommufd_put_object(ictx, &hwpt->common.obj);
 	return rc;
 }
+
+static int iopt_area_validate_file_pages(struct iopt_area *area)
+{
+	unsigned long last_index = iopt_area_last_index(area);
+	unsigned long index = iopt_area_index(area);
+	unsigned int page_offset = area->page_offset;
+	struct iopt_pages *pages = area->pages;
+	unsigned long iova = iopt_area_iova(area);
+
+	guard(mutex)(&pages->mutex);
+	if (WARN_ON(!area->storage_domain))
+		return -EINVAL;
+
+	/*
+	 * Walk the domain one page at a time instead of jumping ahead by the
+	 * folio size. When filling a domain, iommufd reuses pages that are
+	 * already pinned (by an access or another domain), so if the memfd
+	 * was punched in between, an old page from a different folio can sit
+	 * in the middle of a folio range. batch_from_domain() walks the domain
+	 * the same way.
+	 */
+	while (index <= last_index) {
+		phys_addr_t phys = iommu_iova_to_phys(area->storage_domain, iova);
+		struct folio *folio;
+
+		if (!phys)
+			return -EINVAL;
+
+		folio = page_folio(pfn_to_page(PHYS_PFN(phys - page_offset)));
+		if (folio->mapping != pages->file->f_mapping)
+			return -EINVAL;
+
+		iova += PAGE_SIZE - page_offset;
+		page_offset = 0;
+		index++;
+		cond_resched();
+	}
+
+	return 0;
+}
+
+static int iopt_validate_preserved_memory(struct io_pagetable *iopt,
+					  struct liveupdate_session *s)
+{
+	struct iopt_area *area;
+	int ret = 0;
+
+	down_read(&iopt->iova_rwsem);
+	for (area = iopt_area_iter_first(iopt, 0, ULONG_MAX); area;
+	     area = iopt_area_iter_next(area, 0, ULONG_MAX)) {
+		struct iopt_pages *pages = area->pages;
+
+		if (!pages)
+			continue;
+
+		/* Only allow file based mapping */
+		if (pages->type != IOPT_ADDRESS_FILE) {
+			ret = -EINVAL;
+			break;
+		}
+
+		/* Make sure that the file was preserved. */
+		ret = liveupdate_get_token_outgoing(s, pages->file, NULL);
+		if (ret)
+			break;
+
+		/*
+		 * Make sure the mapped pages are still associated with the
+		 * preserved memfd.
+		 */
+		ret = iopt_area_validate_file_pages(area);
+		if (ret)
+			break;
+	}
+	up_read(&iopt->iova_rwsem);
+
+	return ret;
+}
+
+static int iommufd_preserve_hwpt(struct iommufd_hwpt_paging *hwpt,
+				 struct iommufd_hwpt_ser *hwpt_ser,
+				 struct liveupdate_session *session)
+{
+	struct iommu_domain_ser *domain_ser;
+	int rc;
+
+	/*
+	 * Make IOAS immutable so the DMA mappings do not change while
+	 * the HWPT is preserved. Since one IOAS can have multiple
+	 * HWPTs, if an error occurs this call needs to make the IOAS
+	 * mutable again if it was the one that made it immutable.
+	 */
+	rc = iopt_inc_num_preserved_domains(&hwpt->ioas->iopt);
+	if (rc < 0)
+		return rc;
+
+	if (rc == 1) {
+		rc = iopt_validate_preserved_memory(&hwpt->ioas->iopt, session);
+		if (rc)
+			goto err;
+	}
+
+	hwpt_ser->size = sizeof(*hwpt_ser);
+	hwpt_ser->token = hwpt->liveupdate_token;
+
+	rc = iommu_preserve_domain(hwpt->common.domain, &domain_ser);
+	if (rc < 0)
+		goto err;
+
+	hwpt_ser->domain_ser_phys = virt_to_phys(domain_ser);
+	return 0;
+
+err:
+	iopt_dec_num_preserved_domains(&hwpt->ioas->iopt);
+	return rc;
+}
+
+static void iommufd_unpreserve(struct iommufd_ctx *ictx,
+			       struct iommufd_ser *ser,
+			       struct iommufd_hwpt_ser *hwpts)
+{
+	struct iommufd_hwpt_paging *hwpt;
+	struct iommufd_object *obj;
+	unsigned long index;
+
+	xa_lock(&ictx->objects);
+	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
+		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
+			continue;
+
+		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
+		if (!hwpt->liveupdate_preserved)
+			continue;
+
+		xa_unlock(&ictx->objects);
+
+		iommu_unpreserve_domain(hwpt->common.domain);
+		iopt_dec_num_preserved_domains(&hwpt->ioas->iopt);
+
+		hwpt->liveupdate_preserved = false;
+		refcount_dec(&obj->users);
+
+		xa_lock(&ictx->objects);
+	}
+	xa_unlock(&ictx->objects);
+
+	ictx->liveupdate_preserved = false;
+	if (hwpts)
+		kho_unpreserve_vmalloc(&ser->hwpt_array);
+	vfree(hwpts);
+	kho_unpreserve_free(ser);
+}
+
+static int iommufd_liveupdate_preserve(struct liveupdate_file_op_args *args)
+{
+	struct iommufd_ctx *ictx;
+	struct iommufd_hwpt_paging *hwpt;
+	struct iommufd_hwpt_ser *hwpts = NULL;
+	struct iommufd_ser *iommufd_ser;
+	struct iommufd_object *obj;
+	unsigned int num_hwpts;
+	unsigned long index;
+	unsigned int i;
+	int rc;
+
+	ictx = iommufd_ctx_from_file(args->file);
+	if (IS_ERR(ictx))
+		return PTR_ERR(ictx);
+
+	mutex_lock(&ictx->liveupdate_mutex);
+
+	/* Count the number of HWPTs to preserve */
+	num_hwpts = 0;
+	xa_lock(&ictx->objects);
+	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
+		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
+			continue;
+
+		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
+		if (!hwpt->common.domain) {
+			rc = -EINVAL;
+			xa_unlock(&ictx->objects);
+			goto out_unlock;
+		}
+		num_hwpts++;
+	}
+	xa_unlock(&ictx->objects);
+
+	iommufd_ser = kho_alloc_preserve(sizeof(*iommufd_ser));
+	if (IS_ERR(iommufd_ser)) {
+		rc = PTR_ERR(iommufd_ser);
+		goto out_unlock;
+	}
+
+	if (num_hwpts) {
+		hwpts = vcalloc(num_hwpts, sizeof(*hwpts));
+		if (!hwpts) {
+			kho_unpreserve_free(iommufd_ser);
+			rc = -ENOMEM;
+			goto out_unlock;
+		}
+
+		rc = kho_preserve_vmalloc(hwpts, &iommufd_ser->hwpt_array);
+		if (rc) {
+			vfree(hwpts);
+			kho_unpreserve_free(iommufd_ser);
+			goto out_unlock;
+		}
+	}
+
+	iommufd_ser->size = sizeof(*iommufd_ser);
+
+	/* Preserve HWPTs */
+	i = 0;
+	xa_lock(&ictx->objects);
+	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
+		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
+			continue;
+
+		/* Hold a users reference until the HWPT is unpreserved */
+		if (!refcount_inc_not_zero(&obj->users)) {
+			rc = -ENOENT;
+			xa_unlock(&ictx->objects);
+			goto out_unpreserve;
+		}
+
+		/*
+		 * The users reference keeps the HWPT from being destroyed. The
+		 * xarray lock can be released here before preserving the HWPT.
+		 */
+		xa_unlock(&ictx->objects);
+
+		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
+		rc = iommufd_preserve_hwpt(hwpt, &hwpts[i++], args->session);
+		if (rc) {
+			refcount_dec(&obj->users);
+			goto out_unpreserve;
+		}
+
+		/*
+		 * Mark the HWPT as successfully preserved. This is distinct
+		 * from IOMMUFD_OBJ_LIVEUPDATE_MARK, which only indicates the
+		 * userspace intent to preserve.
+		 */
+		hwpt->liveupdate_preserved = true;
+		xa_lock(&ictx->objects);
+	}
+	xa_unlock(&ictx->objects);
+
+	iommufd_ser->num_hwpts = i;
+
+	args->serialized_data = virt_to_phys(iommufd_ser);
+	args->private_data = hwpts;
+	ictx->liveupdate_preserved = true;
+	mutex_unlock(&ictx->liveupdate_mutex);
+	iommufd_ctx_put(ictx);
+	return 0;
+
+out_unpreserve:
+	iommufd_unpreserve(ictx, iommufd_ser, hwpts);
+out_unlock:
+	mutex_unlock(&ictx->liveupdate_mutex);
+	iommufd_ctx_put(ictx);
+	return rc;
+}
+
+static void iommufd_liveupdate_unpreserve(struct liveupdate_file_op_args *args)
+{
+	struct iommufd_ctx *ictx;
+
+	ictx = iommufd_ctx_from_file(args->file);
+	if (WARN_ON(IS_ERR(ictx)))
+		return;
+
+	mutex_lock(&ictx->liveupdate_mutex);
+	iommufd_unpreserve(ictx, phys_to_virt(args->serialized_data),
+			   args->private_data);
+	mutex_unlock(&ictx->liveupdate_mutex);
+
+	iommufd_ctx_put(ictx);
+}
+
+static int iommufd_liveupdate_retrieve(struct liveupdate_file_op_args *args)
+{
+	return -EOPNOTSUPP;
+}
+
+static bool iommufd_liveupdate_can_finish(struct liveupdate_file_op_args *args)
+{
+	return false;
+}
+
+static void iommufd_liveupdate_finish(struct liveupdate_file_op_args *args)
+{
+}
+
+static bool iommufd_liveupdate_can_preserve(struct liveupdate_file_handler *handler,
+					    struct file *file)
+{
+	struct iommufd_ctx *ictx = iommufd_ctx_from_file(file);
+
+	if (IS_ERR(ictx))
+		return false;
+
+	iommufd_ctx_put(ictx);
+	return true;
+}
+
+static struct liveupdate_file_ops iommufd_ser_file_ops = {
+	.can_preserve = iommufd_liveupdate_can_preserve,
+	.preserve = iommufd_liveupdate_preserve,
+	.unpreserve = iommufd_liveupdate_unpreserve,
+	.retrieve = iommufd_liveupdate_retrieve,
+	.can_finish = iommufd_liveupdate_can_finish,
+	.finish = iommufd_liveupdate_finish,
+	.owner = THIS_MODULE,
+};
+
+static struct liveupdate_file_handler iommufd_ser_handler = {
+	.compatible = IOMMUFD_LUO_COMPATIBLE,
+	.ops = &iommufd_ser_file_ops,
+};
+
+int iommufd_liveupdate_register(void)
+{
+	int ret;
+
+	ret = liveupdate_register_file_handler(&iommufd_ser_handler);
+	if (ret)
+		goto out;
+
+	ret = iommu_liveupdate_register_flb(&iommufd_ser_handler);
+	if (ret)
+		liveupdate_unregister_file_handler(&iommufd_ser_handler);
+
+out:
+	if (ret == -EOPNOTSUPP)
+		return 0;
+
+	return ret;
+}
+
+void iommufd_liveupdate_unregister(void)
+{
+	iommu_liveupdate_unregister_flb(&iommufd_ser_handler);
+	liveupdate_unregister_file_handler(&iommufd_ser_handler);
+}
diff --git a/drivers/iommu/iommufd/main.c b/drivers/iommu/iommufd/main.c
index 6c583cd1c75d..434e794c86f0 100644
--- a/drivers/iommu/iommufd/main.c
+++ b/drivers/iommu/iommufd/main.c
@@ -805,15 +805,24 @@ static int __init iommufd_init(void)
 {
 	int ret;
 
-	ret = misc_register(&iommu_misc_dev);
+	/*
+	 * Register for live update first, so no iommufd file can be preserved
+	 * while the live update registration is incomplete.
+	 */
+	ret = iommufd_liveupdate_register();
 	if (ret)
 		return ret;
 
+	ret = misc_register(&iommu_misc_dev);
+	if (ret)
+		goto err_liveupdate;
+
 	if (IS_ENABLED(CONFIG_IOMMUFD_VFIO_CONTAINER)) {
 		ret = misc_register(&vfio_misc_dev);
 		if (ret)
 			goto err_misc;
 	}
+
 	ret = iommufd_test_init();
 	if (ret)
 		goto err_vfio_misc;
@@ -824,6 +833,8 @@ static int __init iommufd_init(void)
 		misc_deregister(&vfio_misc_dev);
 err_misc:
 	misc_deregister(&iommu_misc_dev);
+err_liveupdate:
+	iommufd_liveupdate_unregister();
 	return ret;
 }
 
@@ -833,6 +844,7 @@ static void __exit iommufd_exit(void)
 	if (IS_ENABLED(CONFIG_IOMMUFD_VFIO_CONTAINER))
 		misc_deregister(&vfio_misc_dev);
 	misc_deregister(&iommu_misc_dev);
+	iommufd_liveupdate_unregister();
 }
 
 module_init(iommufd_init);
diff --git a/include/linux/kho/abi/iommufd.h b/include/linux/kho/abi/iommufd.h
new file mode 100644
index 000000000000..c7b6226c6723
--- /dev/null
+++ b/include/linux/kho/abi/iommufd.h
@@ -0,0 +1,56 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+/*
+ * Copyright (C) 2026, Google LLC
+ * Author: Samiullah Khawaja <skhawaja@google.com>
+ */
+
+#ifndef _LINUX_KHO_ABI_IOMMUFD_H
+#define _LINUX_KHO_ABI_IOMMUFD_H
+
+#include <linux/compiler.h>
+#include <linux/kho/abi/kexec_handover.h>
+#include <linux/types.h>
+
+/**
+ * DOC: IOMMUFD Live Update ABI
+ *
+ * This header defines the ABI for preserving the state of an IOMMUFD file
+ * across a kexec reboot using LUO.
+ *
+ * This interface is a contract. Any modification to any of the serialization
+ * structs defined here constitutes a breaking change. Such changes require
+ * incrementing the version number in the IOMMUFD_LUO_COMPATIBLE string.
+ */
+
+#define IOMMUFD_LUO_COMPATIBLE "iommufd-v1"
+
+/**
+ * struct iommufd_hwpt_ser - IOMMUFD HWPT serialized state
+ * @size: Size of this struct
+ * @padding: Padding
+ * @domain_ser_phys: Physical address of the serialized state of associated domain
+ * @token: User provided token
+ */
+struct iommufd_hwpt_ser {
+	u32 size;
+	u32 padding;
+	u64 domain_ser_phys;
+	u64 token;
+} __packed;
+
+/**
+ * struct iommufd_ser - IOMMUFD serialized state
+ * @size: Size of this struct
+ * @features: Bitmask of iommufd specific features used by the preserved state
+ * @num_hwpts: Number of preserved HWPTs
+ * @hwpt_array: Preserved vmalloc array of serialized state of preserved HWPTs
+ */
+struct iommufd_ser {
+	u32 size;
+	u32 features;
+	u64 num_hwpts;
+	struct kho_vmalloc hwpt_array;
+} __packed;
+
+#endif /* _LINUX_KHO_ABI_IOMMUFD_H */
-- 
2.56.1.987.g2ec0ab4260-goog

