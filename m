Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420804;
	b=STUJWhpquQ+VHXyGNg6FVJKoeuoyWPQVA5VZDnXb1npDNy+s71ODouqAw9gNyJZg3bul
	 Mm9NH/Iuqs/Ut1ytslXQRJQS5Uu9nmaXMyc24Ce5jZVoxddtgnYhfrYnkZeyT3udBtgfl
	 Lii64Jj+UNtOzfmOD2is81FeAT5fIF7Z/tgmWh0KaZonNRgbX31zIkxK8n5Y7mdOUP9ht
	 WLVvTEfuqq2JF5rI6i+G+LjthkssDxch5HXGZ86ZccCEAqnpbaG24s6KolJ9+BZibqGTS
	 ZYEcE5qF/cFKMvWO2kEjvWxbbcKaQm8foLNGr/LI0IdS5NxvL99dEOMTZX3FEBZG8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0KZ019SPS0FObR0AOIOKslyywNZIQL+icnvn7cVsRH4=;
	b=BaEC8bp7xPdk7TxsqcxcuojXXcrYlJ7Un+moBi+iuswS4BTa91hy1eaiiZJ7ZiM9IW28
	 pWt6p4pIbPzwnnMSD1ZvEq5WkSHnFmWtlTXQEAXATPeENZmYwbObka+4JxxTqn6bqrh62
	 t5nqfwq0Ua1efwDwJxyiZVltPsZcghKdFZ1Zb4ng8ymoacwatJswEopHuKi4yhvM+DEUd
	 DINsZDOxvsU9p0YZScKVOilyM4Kyco7M0u0/JEFppcnuL5IYFsF1jKkdsByTNrMMw3KGi
	 nSSNU/2Ali0k+LB4Miu9QrldorNnL5rQBmRCS7Me5yENokX+8L4+VYz4kU6W7aVTY/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fBLn2mux;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704CA606A32C
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 21:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704CA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fBLn2mux
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f146d5607aso16415ad.0
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 13:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796420803; x=1797025603; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0KZ019SPS0FObR0AOIOKslyywNZIQL+icnvn7cVsRH4=;
        b=fBLn2muxZ0EwAf6FDJ+M7QA4ExojxF8GZ1V4GpON5k3PitkRXnkLd22JXi3qIFX016
         WhSJ0MBAgiyWKMI6ZWC47IYib9PhCM2cx6BMjKNBeZ0DFtupHdE0pXxAC5sIJsj3dq2m
         ASOXOZmLTFUDb3duTa+598sQl4M/pgkGdsprvHnR/yNoosqyhxMuF9/Fbx5BFVZ5eFIM
         EXdqMwppmnxnxvXb0FctoSiMipD8IracrNR+BuTCudxIpN8hf7HZA4Z+052khWfOe2QK
         c1PXFS4SQ2xBzMSCcSzCGKDOeLRTPz0mGBGSzFabPBHLmPeUA//osE1I+JL2fUhwqBOV
         8g/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420803; x=1797025603;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KZ019SPS0FObR0AOIOKslyywNZIQL+icnvn7cVsRH4=;
        b=fkBOJ7nzugq1YXLHtRzHH4uVk6uWd5M3PHHofFMGrW4182J1/tbqY9H+UzV+6u90zI
         VZybpfLHPbx87Cor1Hf9VHW11E3qBM3dZfvVjAZK+B/35u26Wd5mxzqBzzawOWsxVUtG
         GXfu/azFH0eInV+dq+YoBp1NizGtaDsBxHod3ZN5a31Tos3jOtqgLYVUi0UrYkRCMGn7
         vUSza50zlQg6pu0t2eScEqkSsXOzhi5WUhqjNTS/b4I9Rt8eNXGtZND2kRspeDoi+IN+
         YUi1V4LJ7iMZlcAVVTOW0F9+A8N+Cf1ySnAuc//edzsX5q2izysrOHvRoS8rDxJEoKmq
         nD7w==
X-Forwarded-Encrypted: i=1; AL+hErFCpY0C5ADL009JT9eaZ/hvqpDRXNnBw0IgUF35tEdgGHTr+lnsxuKJ4ACnMM0M6kXfVfrGpw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGi3QmIj1auog8XnLX2o79Qkv2+RMlUracuXS00I4U795eqaubz
	OGWtveNQ8Ko9bZJUAnFzFa/JcUfNlDkMyGJuxhZQOP/eYuKZ5ge5Bmp1Iu+dynwYsA==
X-Gm-Gg: AZFdTZcteocZ+87PRT/uobgeI/L1gGAIef8GyofULL6gfZXaDGw0Br7zAZM8cLw6Wot
	sI5XbBg5TSxmNlzVPYozVDd5pcu0JP3W1HQP0TKARd44szWxa81JQNE6MwuJRgTxPMfKCh9NMB0
	XHAB+x81xcU8NbJUu13PnpqJ3l4Qx2mX4HCDbVeEnTZF3KRV4iPucjdvlxPn0YIZRZjR75dja7u
	2AKAt/7GsLzK/97d2Wd9yAt50e+lWlG4W8QJNkFVYZ0Y3BsCaxBIGhGG+v8z6wot1FxWzFlkAEI
	jjvtBjys9c0xiz3pMHem2E9WQ86gBF/F4OFvRK22YH+yzo/kpChiqn27T0M95rRQ+eHpAzLbzWw
	RCOkZV2aM/BC3QYL4FRYRZ79jYz2t2nZVPDltdu/rE6XwfFKkW9yVA9vpnqCERZp6TMw2wSsP8a
	GyyWCU7Cl7VM6Vy1Jm5WBoFKx3KknZc8ihHlmf93o4Hb+fkGbwb6x7TbNDqa1Jf6FBYEiMs+AOl
	VgVPR5y+4ZY4RAKHlGUO7ZUrnb3Fqi9+t7D3wKypfnaKAMX3CcG5TDHJ0sraMXLljubW8vgmo+v
	L/81A4pL2HGpp6KKy3m+Xam0pbkDOgvek0gJAOKYrO+x0/BF9Hv8JfeZrOQRzHHyxaYj2V8jJB4
	6YyjW+8QKcKz7f3LQhvj9
X-Received: by 2002:a17:902:ef46:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f1f4d282ccmr222345ad.21.1796420802098;
        Fri, 04 Dec 2026 13:46:42 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm18602395ad.16.2026.12.04.13.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:46:39 -0800 (PST)
Date: Fri, 4 Dec 2026 21:46:35 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, David Woodhouse <dwmw2@infradead.org>, 
	YiFei Zhu <zhuyifei@google.com>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
	Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, David Matlack <dmatlack@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pranjal Shrivastava <praan@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 16/18] iommufd: Persist iommu hardware pagetables for
 live update
Message-ID: <axMw8xFrRJwLH3fE@google.com>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-17-skhawaja@google.com>
 <13a27f99-5ac4-4e46-9d40-944800125f4f@linux.intel.com>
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
In-Reply-To: <13a27f99-5ac4-4e46-9d40-944800125f4f@linux.intel.com>

On Fri, Dec 04, 2026 at 09:47:52PM +0800, Baolu Lu wrote:
>On 11/23/2026 12:49 PM, Samiullah Khawaja wrote:
>>From: YiFei Zhu <zhuyifei@google.com>
>>
>>Register iommufd with the LUO framework and implement the preserve and
>>unpreserve ops to save marked HWPTs.
>>
>>To make sure mappings do not change during preserved state, add a
>>liveupdate_immutable flag to IOAS. When an HWPT is preserved, its IOAS
>
>The "liveupdate_immutable flag" is out of date. The code uses
>iopt->num_preserved_domains instead. Please update it.

I will update this in next revision.
>
>>is marked immutable and any map/unmap attempts will fail with -EBUSY.
>>This is synchronized using the domains_rwsem to prevent races with
>>concurrent mapping operations.
>>
>>The preserve callback iterates over the marked HWPTs, verifies that the
>>backing memory pages are preserved, and calls iommu_preserve_domain() to
>>preserve the associated IOMMU domain.
>>
>>Signed-off-by: YiFei Zhu <zhuyifei@google.com>
>>Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
>>---
>>  MAINTAINERS                             |   1 +
>>  drivers/iommu/iommufd/io_pagetable.c    |  24 ++
>>  drivers/iommu/iommufd/iommufd_private.h |  16 ++
>>  drivers/iommu/iommufd/liveupdate.c      | 344 ++++++++++++++++++++++++
>>  drivers/iommu/iommufd/main.c            |  10 +-
>>  include/linux/kho/abi/iommufd.h         |  56 ++++
>>  6 files changed, 450 insertions(+), 1 deletion(-)
>>  create mode 100644 include/linux/kho/abi/iommufd.h
>>
>
>[...]
>
>>diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
>>index 5ac736cf5bb5..01d0613ad617 100644
>>--- a/drivers/iommu/iommufd/io_pagetable.c
>>+++ b/drivers/iommu/iommufd/io_pagetable.c
>>@@ -30,6 +30,19 @@ struct iopt_pages_list {
>>  	unsigned long length;
>>  };
>>+static inline bool iopt_liveupdate_immutable(const struct io_pagetable *iopt)
>>+{
>>+	bool immutable = false;
>>+
>>+	lockdep_assert_held(&iopt->domains_rwsem);
>>+
>>+#ifdef CONFIG_IOMMU_LIVEUPDATE
>>+	/* iopt becomes immutable once liveupdate preservation starts */
>>+	immutable = iopt->num_preserved_domains;
>>+#endif
>>+	return immutable;
>>+}
>
>Nit: drop the "inline" in a .c file.

Will update this.
>
>>+
>>  struct iopt_area *iopt_area_contig_init(struct iopt_area_contig_iter *iter,
>>  					struct io_pagetable *iopt,
>>  					unsigned long iova,
>>@@ -384,6 +397,11 @@ int iopt_map_pages(struct io_pagetable *iopt, struct list_head *pages_list,
>>  		return rc;
>>  	down_read(&iopt->domains_rwsem);
>>+	if (iopt_liveupdate_immutable(iopt)) {
>>+		rc = -EBUSY;
>>+		goto out_unlock_domains;
>>+	}
>>+
>>  	rc = iopt_fill_domains_pages(pages_list);
>>  	if (rc)
>>  		goto out_unlock_domains;
>>@@ -758,6 +776,12 @@ static int iopt_unmap_iova_range(struct io_pagetable *iopt, unsigned long start,
>>  again:
>>  	down_read(&iopt->domains_rwsem);
>>  	down_write(&iopt->iova_rwsem);
>>+
>>+	if (iopt_liveupdate_immutable(iopt)) {
>>+		rc = -EBUSY;
>>+		goto out_unlock_iova;
>>+	}
>>+
>>  	while ((area = iopt_area_iter_first(iopt, start, last))) {
>>  		unsigned long area_last = iopt_area_last_iova(area);
>>  		unsigned long area_first = iopt_area_iova(area);
>
>[...]
>
>>diff --git a/drivers/iommu/iommufd/liveupdate.c b/drivers/iommu/iommufd/liveupdate.c
>>index 9d73917157cd..21a6efafb960 100644
>>--- a/drivers/iommu/iommufd/liveupdate.c
>>+++ b/drivers/iommu/iommufd/liveupdate.c
>>@@ -9,9 +9,28 @@
>>  #include <linux/file.h>
>>  #include <linux/iommufd.h>
>>+#include <linux/kexec_handover.h>
>>+#include <linux/kho/abi/iommufd.h>
>>  #include <linux/liveupdate.h>
>>+#include <linux/iommu-liveupdate.h>
>>+#include <linux/mm.h>
>>+#include <linux/pci.h>
>
>Nit: keep the includes sorted. Also, nothing in this file seems to use
>linux/pci.h.

Agreed. Will update.
>
>>  #include "iommufd_private.h"
>>+#include "io_pagetable.h"
>>+
>>+static u32 iopt_inc_num_preserved_domains(struct io_pagetable *iopt)
>>+{
>>+	guard(rwsem_write)(&iopt->domains_rwsem);
>>+	return ++iopt->num_preserved_domains;
>>+}
>>+
>>+static void iopt_dec_num_preserved_domains(struct io_pagetable *iopt)
>>+{
>>+	guard(rwsem_write)(&iopt->domains_rwsem);
>>+	if (!WARN_ON(!iopt->num_preserved_domains))
>>+		iopt->num_preserved_domains--;
>>+}
>>  int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>>  {
>>@@ -40,6 +59,12 @@ int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>>  		goto out_unlock;
>>  	}
>>+	/* The token of a preserved HWPT can't change. */
>>+	if (hwpt->liveupdate_preserved) {
>>+		rc = -EBUSY;
>>+		goto out_unlock;
>>+	}
>>+
>>  	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
>>  		struct iommufd_hwpt_paging *hwpt_marked;
>>@@ -73,3 +98,322 @@ int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>>  	iommufd_put_object(ictx, &hwpt->common.obj);
>>  	return rc;
>>  }
>>+
>>+static int iopt_area_validate_file_pages(struct iopt_area *area)
>>+{
>>+	unsigned long last_index = iopt_area_last_index(area);
>>+	unsigned long index = iopt_area_index(area);
>>+	unsigned int page_offset = area->page_offset;
>>+	struct iopt_pages *pages = area->pages;
>>+	unsigned long iova = iopt_area_iova(area);
>>+
>>+	guard(mutex)(&pages->mutex);
>>+	if (WARN_ON(!area->storage_domain))
>>+		return -EINVAL;
>>+
>>+	/*
>>+	 * Walk the domain one page at a time instead of jumping ahead by the
>>+	 * folio size. When filling a domain, iommufd reuses pages that are
>>+	 * already pinned (by an access or another domain), so if the memfd
>>+	 * was punched in between, an old page from a different folio can sit
>>+	 * in the middle of a folio range. batch_from_domain() walks the domain
>>+	 * the same way.
>>+	 */
>>+	while (index <= last_index) {
>>+		phys_addr_t phys = iommu_iova_to_phys(area->storage_domain, iova);
>>+		struct folio *folio;
>>+
>>+		if (!phys)
>>+			return -EINVAL;
>>+
>>+		folio = page_folio(pfn_to_page(PHYS_PFN(phys - page_offset)));
>>+		if (folio->mapping != pages->file->f_mapping)
>>+			return -EINVAL;
>>+
>>+		iova += PAGE_SIZE - page_offset;
>>+		page_offset = 0;
>>+		index++;
>>+	}
>>+
>>+	return 0;
>>+}
>>+
>>+static int iopt_validate_preserved_memory(struct io_pagetable *iopt,
>>+					  struct liveupdate_session *s)
>>+{
>>+	struct iopt_area *area;
>>+	int ret = 0;
>>+
>>+	down_read(&iopt->iova_rwsem);
>>+	for (area = iopt_area_iter_first(iopt, 0, ULONG_MAX); area;
>>+	     area = iopt_area_iter_next(area, 0, ULONG_MAX)) {
>>+		struct iopt_pages *pages = area->pages;
>>+
>>+		if (!pages)
>>+			continue;
>>+
>>+		/* Only allow file based mapping */
>>+		if (pages->type != IOPT_ADDRESS_FILE) {
>>+			ret = -EINVAL;
>>+			break;
>>+		}
>>+
>>+		/* Make sure that the file was preserved. */
>>+		ret = liveupdate_get_token_outgoing(s, pages->file, NULL);
>>+		if (ret)
>>+			break;
>>+
>>+		/*
>>+		 * Make sure the mapped pages are still associated with the
>>+		 * preserved memfd.
>>+		 */
>>+		ret = iopt_area_validate_file_pages(area);
>>+		if (ret)
>>+			break;
>>+	}
>>+	up_read(&iopt->iova_rwsem);
>>+
>>+	return ret;
>>+}
>>+
>>+static int iommufd_preserve_hwpt(struct iommufd_hwpt_paging *hwpt,
>>+				 struct iommufd_hwpt_ser *hwpt_ser,
>>+				 struct liveupdate_session *session)
>>+{
>>+	struct iommu_domain_ser *domain_ser;
>>+	int rc;
>>+
>>+	/*
>>+	 * Make IOAS immutable so the DMA mappings do not change while
>>+	 * the HWPT is preserved. Since one IOAS can have multiple
>>+	 * HWPTs, if an error occurs this call needs to make the IOAS
>>+	 * mutable again if it was the one that made it immutable.
>>+	 */
>>+	if (iopt_inc_num_preserved_domains(&hwpt->ioas->iopt) == 1) {
>>+		rc = iopt_validate_preserved_memory(&hwpt->ioas->iopt, session);
>>+		if (rc)
>>+			goto err;
>>+	}
>>+
>>+	hwpt_ser->size = sizeof(*hwpt_ser);
>>+	hwpt_ser->token = hwpt->liveupdate_token;
>>+
>>+	rc = iommu_preserve_domain(hwpt->common.domain, &domain_ser);
>>+	if (rc < 0)
>>+		goto err;
>>+
>>+	hwpt_ser->domain_ser_phys = virt_to_phys(domain_ser);
>>+	return 0;
>>+
>>+err:
>>+	iopt_dec_num_preserved_domains(&hwpt->ioas->iopt);
>>+	return rc;
>>+}
>>+
>>+static void _iommufd_unpreserve(struct iommufd_ctx *ictx,
>>+				struct iommufd_ser *ser)
>>+{
>>+	struct iommufd_hwpt_paging *hwpt;
>>+	struct iommufd_object *obj;
>>+	unsigned long index;
>>+
>>+	xa_lock(&ictx->objects);
>>+	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
>>+		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
>>+			continue;
>>+
>>+		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
>>+		if (!hwpt->liveupdate_preserved)
>>+			continue;
>>+
>>+		xa_unlock(&ictx->objects);
>>+
>>+		iommu_unpreserve_domain(hwpt->common.domain);
>>+		iopt_dec_num_preserved_domains(&hwpt->ioas->iopt);
>>+
>>+		hwpt->liveupdate_preserved = false;
>>+		iommufd_put_object(ictx, obj);
>>+
>>+		xa_lock(&ictx->objects);
>>+	}
>>+	xa_unlock(&ictx->objects);
>>+
>>+	kho_unpreserve_free(ser);
>>+}
>>+
>>+static int iommufd_liveupdate_preserve(struct liveupdate_file_op_args *args)
>>+{
>>+	struct iommufd_ctx *ictx;
>>+	struct iommufd_hwpt_paging *hwpt;
>>+	struct iommufd_ser *iommufd_ser;
>>+	struct iommufd_object *obj;
>>+	unsigned int num_hwpts;
>>+	unsigned long index;
>>+	unsigned int i;
>>+	void *mem;
>>+	int rc;
>>+
>>+	ictx = iommufd_ctx_from_file(args->file);
>>+	if (IS_ERR(ictx))
>>+		return PTR_ERR(ictx);
>>+
>>+	mutex_lock(&ictx->liveupdate_mutex);
>>+
>>+	/* Count the number of HWPTs to preserve */
>>+	num_hwpts = 0;
>>+	xa_lock(&ictx->objects);
>>+	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
>>+		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
>>+			continue;
>>+
>>+		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
>>+		if (!hwpt->common.domain) {
>>+			rc = -EINVAL;
>>+			xa_unlock(&ictx->objects);
>>+			goto out_unlock;
>>+		}
>>+		num_hwpts++;
>>+	}
>>+	xa_unlock(&ictx->objects);
>>+
>>+	mem = kho_alloc_preserve(struct_size(iommufd_ser,
>>+					     hwpt_array, num_hwpts));
>>+	if (IS_ERR(mem)) {
>>+		rc = PTR_ERR(mem);
>>+		goto out_unlock;
>>+	}
>>+
>>+	iommufd_ser = mem;
>>+	iommufd_ser->size = sizeof(*iommufd_ser);
>>+
>>+	/* Preserve HWPTs */
>>+	i = 0;
>>+	xa_lock(&ictx->objects);
>>+	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
>>+		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
>>+			continue;
>>+
>>+		if (!iommufd_lock_obj(obj)) {
>>+			rc = -ENOENT;
>>+			xa_unlock(&ictx->objects);
>>+			goto out_unpreserve;
>>+		}
>
>iommufd_lock_obj() increments both users and wait_cnt, and this
>reference is held until unpreserve. Is the intent to keep the
>hwpt_paging object from being destroyed for as long as it stays
>preserved? If so, this conflicts with the comment in
>iommufd_object_remove():
>
>        /*
>         * The purpose of the wait_cnt is to ensure deterministic 
>destruction
>         * of objects used by external drivers and destroyed by this 
>function.
>         * Incrementing this wait_cnt should either be short lived, such as
>         * during ioctl execution, or be revoked and blocked during
>         * pre_destroy(), such as vdev holding the idev's refcount.
>         */
>        if (flags & REMOVE_WAIT) {
>                ret = iommufd_object_dec_wait(ictx, to_destroy);
>                if (ret) {
>                        /*
>                         * We have a bug. Put back the callers 
>reference and
>                         * defer cleaning this object until close.
>                         */
>                        refcount_dec(&to_destroy->users);
>                        return ret;
>                }
>                zerod_wait_cnt = true;
>        }
>
>Would holding a users reference alone be sufficient? Otherwise, need an
>update on the wait_cnt comment to describe this new usage.

Yes the hwpt_paging object needs to be kept alive until it stays
preserved. I will update this to inc/dec users directly instead of using
lock_obj() and put_object().
>
>>+
>>+		/*
>>+		 * HWPT is locked so it will not be destroyed. The xarray lock
>>+		 * can be released here before preserving the HWPT.
>>+		 */
>>+		xa_unlock(&ictx->objects);
>>+		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
>>+		rc = iommufd_preserve_hwpt(hwpt, &iommufd_ser->hwpt_array[i++], args->session);
>>+		if (rc) {
>>+			iommufd_put_object(ictx, obj);
>>+			goto out_unpreserve;
>>+		}
>>+
>>+		/*
>>+		 * Mark the HWPT as successfully preserved. This is distinct
>>+		 * from IOMMUFD_OBJ_LIVEUPDATE_MARK, which only indicates the
>>+		 * userspace intent to preserve.
>>+		 */
>>+		hwpt->liveupdate_preserved = true;
>>+		xa_lock(&ictx->objects);
>>+	}
>>+	xa_unlock(&ictx->objects);
>>+
>>+	/* Store the actual number of HWPTs that are preserved */
>>+	iommufd_ser->num_hwpts = i;
>>+
>>+	args->serialized_data = virt_to_phys(iommufd_ser);
>>+	mutex_unlock(&ictx->liveupdate_mutex);
>>+	iommufd_ctx_put(ictx);
>>+	return 0;
>>+
>>+out_unpreserve:
>>+	_iommufd_unpreserve(ictx, iommufd_ser);
>>+out_unlock:
>>+	mutex_unlock(&ictx->liveupdate_mutex);
>>+	iommufd_ctx_put(ictx);
>>+	return rc;
>>+}
>>+
>>+static void iommufd_liveupdate_unpreserve(struct liveupdate_file_op_args *args)
>>+{
>>+	struct iommufd_ctx *ictx;
>>+
>>+	ictx = iommufd_ctx_from_file(args->file);
>>+	if (WARN_ON(IS_ERR(ictx)))
>>+		return;
>>+
>>+	mutex_lock(&ictx->liveupdate_mutex);
>>+	_iommufd_unpreserve(ictx, phys_to_virt(args->serialized_data));
>>+	mutex_unlock(&ictx->liveupdate_mutex);
>>+
>>+	iommufd_ctx_put(ictx);
>>+}
>>+
>

[snip]

>Thanks,
>baolu

Thanks,
Sami
