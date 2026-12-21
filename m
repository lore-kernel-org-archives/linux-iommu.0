Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894899;
	b=jSwGxTPt91Qd3XsyMxriYndScYn/tMVPniB0k1hfdtar8U2wZrqVWogup8d7Qf2uV++r
	 c5aWJ/s1H6TAPIMPIuAuMiL6ZZvpdolML/8hEzIl6xf71VCRWYh1YZun8Ke4pKhrdBXrq
	 OcEAWl064N6fISg9Uxwj+qp/9wbC6fO+g/crlkGcilszLpg3WZp89oJxtGjZkI7sB+W+q
	 sLSj7bas98cfmW+I4Uojld5A8VohZMOavISKM5k5D2EvWfTZe6KhtFUEpEcx3L8kHWMQ3
	 i4yrSULv4/l6Z8gmjhzSWbZR3RC0QBT6XrK3Vi58hE4+EXSvitsqbKIdp/iz/ur+BAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HmI6Qc8sv6Pa47Q7JOZxHnohGiIkiHjdy2JCOR5WBS0=;
	b=tTzJ3q3JmX7hyPzoQPlLvLsadsRz5nNiVhNkS/AVnlWdZ+TFDV/pi6NysEKiRPGpK1YP
	 4oLkrgNfbw+s3YaQt30sP36xpTRE6t70gc8jNjos5T6Wg8eH9OOAw4MUcXem5uc+YrlPf
	 KQK32NcM03C2FfdbX3gIwHQdfsfRpb0yYoCXikc2z3qCMSB+/Dz3RZItx4qV3c/iYf9nC
	 7k3PlTPdGaoWA2j4q2UWpxhnLXacwr52VkOQFE4Qtsg2RV/sKrOQHWj/I7B7OnwE7qLxg
	 wr/5Zl9RPNuZXjDuLZr1PxWiZb6ASy5Hu+7gR0hW+bSWduPG0xf8C9YgU60NyYjzLHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8DHArZu;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C54606A31A
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 23:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8DHArZu
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso485432eec.0
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 15:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894898; x=1798499698; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmI6Qc8sv6Pa47Q7JOZxHnohGiIkiHjdy2JCOR5WBS0=;
        b=m8DHArZupMlo46fswTgkJC7N9Cva64mER5AEmG/Nf+erFvF3IyYJa6BfmAs7GqhGkS
         hGEDcM/Qddj6MwkHfnTUql5y78kaPsHjh6ceg4/Q5VFZ2CJG0Z73h8uHkwUWBI29jgIK
         lTSkaM5sTBN373SVt41+uGMuNW7H2umHJXiTeqpA2cmsnHLFiArBOOaxj/ZfrL6KAFdV
         z8mxToLV58nS42uZORacSi2UxuSmyKJbjtLtYqlKNoeYtd235hRNF/p18B4B1uUczhyb
         aqyh9XlSVzl72gwRQLE0YQQFVPl4TSA0rx36wE+KHtsVZ0uhxMlRlriWssHLET4FRMNK
         edWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894898; x=1798499698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmI6Qc8sv6Pa47Q7JOZxHnohGiIkiHjdy2JCOR5WBS0=;
        b=n2jYLsyPIaIBZBjoqK3ZKd117ZLZLV3U4taiYwsjJEwIuZfe4QFQ9eSZcD5ZAVH1iF
         Rf82g4dFOp7dkkHYNUPAyhj5UzA4y6pJPbyqrFk4/V4kpeaDMxwAEceDzqmlmSO2zHpd
         9CKEuX4XyDgymcWz2I7YrQP6+Cd/bFnOfrRnxMr6W4hr/qZeC6VS7YMD3TRp8SlnsQSL
         PG6fxxUKNYx3L145IGX1AohIgOe3MI6zYG4pU0cCUaWjrN2DQHEd0T4UWFI08u3gEyqw
         0I26INDaQfn2czAO7dk2hCteu7BEoodOwUvMkZ1LSeBcRn8gdQP8nnOkzp+hBxd68DB/
         k6sg==
X-Forwarded-Encrypted: i=1; AL+hErFtH5ZLxeMOzqTBv0TVCHpx2uaDg/ccdjzSdPna6tM937NaCCRXJlsoJg1jhk87bsTroaE/Fg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGfiAfOFTkIRSEb1xAUl2M1mKsWKKCdiySCaYbLg9PUlUf0JtA/
	KGpnBxjVN+r/m6hHu/SS8cSPeS6h8Meez2XQnfdd8mZeawhJ4cjRyA+g72hM2zrmfDhU8Q==
X-Gm-Gg: AZFdTZc4p9NthsMlN7alQTEd85LW4JnCJGGm83H+fK7PznmVK98UCZSNOfT2b5WedyV
	/HJVkn+oz2PSzzNbSSRE05cs9wDz/91NC1PDqaj/4TjgcSeNbreJNBqnNkqYgWiQsIz+CgrxgZ0
	/+IxDKsIGU1B4V4Wl7dtMNvE3ncAXY8SihscywgYWnp8O2qu2kym/mdq0eBvBzuX2UmcPdjXMty
	AfKugaUO+s8tPB8+ZZj5nFi4Hmog0GHvZREkTteo+aoDve56IU6bknWiYBhMMzruKEjqtIqpicn
	6XmYBeR9qVL69g4nwSagsSjol5FrSzojPE17l/AOLaUk2YXcTphvCC7p6GEn9ibeKxpr/smRJTv
	0JiP0e+z/PZPqHjYS/Nhs+GE2c9QcQHgaZJh1BHeFZm79w9E/dOVv+KxBd2UdEZ/OI3ss3QaOQ4
	5TQC1wQM31tA2yeUuAE+eSdIBNPCJMFVKFMOMZuLd2AFKaNdg7Im4gOrlsJJcWGKCtq1scfuQ/J
	QgfPdcX9M3ulJMv80Pfh1zKAicpEwTz2J/GgRdJtxJouhBBfNch7A41JNM8aAH34jtmgtUbl1ej
	rhriGxVDJ9Ziyv+DHGKGtir76dZMcP7BF6Ed9TjV859xeUhpTgAdjqytYQDi/kwyLSKkh8+VIjg
	uJfjKg2tMGxBAq9ZlzfaYMs0rYBM=
X-Received: by 2002:a05:701b:220f:b0:1b5:481:ff0f with SMTP id a92af1059eb24-1c9baceb084mr107275c88.32.1797894897787;
        Mon, 21 Dec 2026 15:14:57 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm26716024c88.12.2026.12.21.15.14.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:14:57 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 1/2] iommufd: Do not dirty-track DMABUF areas
Date: Tue, 22 Dec 2026 07:14:42 +0800
Message-Id: <20261221231443.24389-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261221231443.24389-1-fanjingbo1@gmail.com>
References: <20261221231443.24389-1-fanjingbo1@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

iopt_read_and_clear_dirty_data() and iopt_clear_dirty_data() hold
iopt->iova_rwsem for read while walking areas. For regular user and
file mappings, iopt_unmap_iova_range() clears area->pages under the
write lock before unmapping the range, and domain removal also holds
the write lock while calling iopt_unfill_domain().

iopt_revoke_notify() unmaps a DMABUF from each tracked domain under
dmabuf->resv and pages->mutex without taking iopt->iova_rwsem.
Because area->pages can remain non-NULL, the dirty walk can call
ops->read_and_clear_dirty() while the range is being unmapped,
violating the IOMMU page-table range-locking contract.

The concurrent walk can read a freed page-table page, and clearing a
dirty bit can leave a revoked mapping installed. Once
iopt_dmabuf_revoked() returns true, later unmaps skip that mapping,
which can prevent remapping that IOVA in the affected domain. Even
without concurrency, io-pgtable-arm can return -EINVAL when walking
an empty range after revocation.

Taking pages->mutex around the dirty walk would invert lock ordering:
iova_bitmap_set() can lazily pin user bitmap pages via
pin_user_pages_fast() and acquire mmap_lock, whereas the existing
order is mmap_lock -> dmabuf->resv -> pages->mutex.

The production path currently only imports revocable VFIO PCI MMIO
BARs as DMABUFs, which do not support dirty tracking.

Reject DMABUF areas with -EINVAL in __iommu_read_and_clear_dirty(),
matching iopt_pages_rw_access(), iopt_area_add_access(), and the
unmapped-hole check in the same function. Skip DMABUF areas in
iopt_clear_dirty_data() so IOMMU_HWPT_SET_DIRTY_TRACKING can still be
enabled on an IOAS that contains both RAM and DMABUF mappings.

I found this race during AI-assisted code review and used AI tools to
draft and review the fix and commit message. I verified it with KASAN
and the IOMMUFD mock driver under QEMU/KVM.

Fixes: fc7063abd98e ("iommufd: Allow a DMABUF to be revoked")
Fixes: 44ebaa1744fd ("iommufd: Accept a DMABUF through IOMMU_IOAS_MAP_FILE")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Changes in v2:
- Return -EINVAL from __iommu_read_and_clear_dirty() on DMABUF areas
  per Jason Gunthorpe's review instead of silently skipping them.
- Keep skipping DMABUF areas in iopt_clear_dirty_data() for whole-HWPT
  enable on mixed RAM/DMABUF IOASes.
- v1: https://lore.kernel.org/r/20261221163702.61407-2-fanjingbo1@gmail.com

 drivers/iommu/iommufd/io_pagetable.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
index 6118f1d10..c16a04b23 100644
--- a/drivers/iommu/iommufd/io_pagetable.c
+++ b/drivers/iommu/iommufd/io_pagetable.c
@@ -562,6 +562,13 @@ static int __iommu_read_and_clear_dirty(struct iova_bitmap *bitmap,
 	iopt_for_each_contig_area(&iter, area, arg->iopt, iova, last_iova) {
 		unsigned long last = min(last_iova, iopt_area_last_iova(area));
 
+		/*
+		 * DMABUF areas are revoked outside iova_rwsem and do not
+		 * support dirty tracking.
+		 */
+		if (iopt_is_dmabuf(area->pages))
+			return -EINVAL;
+
 		ret = ops->read_and_clear_dirty(domain, iter.cur_iova,
 						last - iter.cur_iova + 1, flags,
 						dirty);
@@ -673,7 +680,7 @@ static int iopt_clear_dirty_data(struct io_pagetable *iopt,
 
 	for (area = iopt_area_iter_first(iopt, 0, ULONG_MAX); area;
 	     area = iopt_area_iter_next(area, 0, ULONG_MAX)) {
-		if (!area->pages)
+		if (!area->pages || iopt_is_dmabuf(area->pages))
 			continue;
 
 		ret = ops->read_and_clear_dirty(domain, iopt_area_iova(area),
-- 
2.53.0

