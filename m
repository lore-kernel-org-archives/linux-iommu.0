Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871043;
	b=XBtExA2KijZpVKbt+OMzGW3Eezo3sUTzZpzmhO4F1xkEHzgMb5X0fQLiWNWI7LhyvaFE
	 8nj991AmMsCWfzuP42Jn/CZHIkTKqNE5yV71iNNsJd+OXy4D0O3Uey3TLLX+ozZBbnIGS
	 rcEKO2US5t9dP8uWJWI92kNDj3kTzuwwA64okLrWQekN0Y05tcLgOylM+HufMeH3Ae2mW
	 o2wrvdw99sUEBuyrUhi7TdQ9pZBKYUEZFA66yQR53H1MaDmcxzhOImcwB/bsdY3jxnt35
	 lly20kt6QjrS9rzPF1UISJlY4i/4gfGo118u0qfn5RmM8VgIyyREDDZZVfh/mRiLSGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=glyGYlGbj5uvsd/gXbCT2Y73+bTBSakzTlipuiKuhTA=;
	b=mlssn9gJ5xts+oAMc4nOj/7GrLyvmFDNu6CE7ohbLDE8TeCKyLa1tAQE7tnFPHgK9osS
	 WCHrTg3AoStuLJqK633BIQiDyfvd5qzxug1jEh8PfNHVwmPbUycbY+GFeWJmFDgP8S/kW
	 OpQgUTsnYif2+5HNNlsb9SoHQn9ygX4WWs4yhsfCD92BIMz7i0bi0kd2n/iIYheg8paeL
	 ucNoyxV4jOx6hZlG2SNtzHUUlge5enTIF3OIxpV8Mgt4M0AKDt+2cGOh7IFtxOYomx5zn
	 JUGkHPvIsiSJ/n7DjMpsG/N8hFejW+QrcstCsnhqe4rN/qSVVPb/UgXXyKQxqtyAYcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p163gA1c;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BBA606A330
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 16:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37BBA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p163gA1c
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c91e29ebaso599942185a.0
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 08:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871041; x=1798475841; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glyGYlGbj5uvsd/gXbCT2Y73+bTBSakzTlipuiKuhTA=;
        b=p163gA1cP2bUbyg4gCoYBkZdp+UocsnDR8riFPj+hdGikp/J6yHVHWOBpEgjHN6KmQ
         3PXB6VFsY0wbWMlIcZR7zjZJ8JanCeSG8Ty1QpcNd5id6ZZk08WFAJPH4o1gWF1IPgfY
         MbAHxGkasFLmhestP8dfZvRtCcO8eF8YN9PS4gFnalC7Gq0sdjVcX/xTmz8O5CUvHFCd
         0mF3RCWqQEgASYA7HyMIVpmGy7TgH5x7rdfwzEsmrzCBVjx2dAgNKhBmru5CnSR5jw7D
         nQuoVbFU93M7/UsvlDnDh3p/zKwKc9Ib5qpo9lt+kIlZODHDfG1MoVjebBgLOH/QZvMK
         B62g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871041; x=1798475841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=glyGYlGbj5uvsd/gXbCT2Y73+bTBSakzTlipuiKuhTA=;
        b=suFrT511/EgV0zvgGHf4sI5rKbkOtmuum3T1TESgykcU6h0IaKti9/qyrD7RLQkls1
         PUMm85nCPD/ZQPKB3wJP+U1k+TJ2fU2gupcB2cPuir789cfDsql7oeuZGY1r4YjT/01n
         XUTGydUph0l9q2FddYWh68Fp2nEqOo0WjH409D93s2kxYlgZtLC3HkHJs7F9XhBHXSgq
         bykCbsjtHS5LVh0fRtIwFQyBmQTipwTSrthuU86doSC4+WaRuhDIgOXfkkdku4DA+mjz
         5yv5nkNaZSTKqY/GuBLJkNFiUyNF208F5m+G1ACtwyj0weqDMTQ3CSew3m5srHIk92pe
         gS9Q==
X-Forwarded-Encrypted: i=1; AL+hErFKmaYDmoXkJOqjZdCf+tUTmINGtJBwc4YsVHkWiMe/N5RkcQ90YIgilaGN7DQA/L8JnAXcdg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGUp2f7GnPTFZ1839gL1x4ZZWethktwHIOrJIFOnZyBQruAXVpL
	6XazHazzjsSjF2pmTq6hGYE4P5mu7Tzke+yU69L6JypYKiPEtv6f51a7yTBv1I/qHs1O3A==
X-Gm-Gg: AZFdTZccJKN33YFpsb3MkP+xZb37OO4/xppsBbgwHKmWhjP2m7oV8smQ0ldGnx5qESh
	lopgB65YHJF3+NOawpfA8a0LGVrdtX9MB0SeKB8+IIDMzGt8hGJCUj4aGUJYN78NlKC79uhbc1j
	XL3+XseFQBE9Oi3opL61CA9SXOuyIxybaRepMVtG4hY/vdtYFnQIQNWGGDJIhUi4aLBrjCjw0xC
	M2Jsh+dS/xzttdYli0gKTePuJPmb/UpF2yXmenZZ1YDaDEjKUqQiNnb/3jZlg8R3Xh9P/HcHOO6
	LxazWmlvCZhEigphyhH9ymqkW650LbWpTI2SgwoizzzvGZGUjVb1y//nX0w8rP5ZzE8TAU66Yb2
	Bp3JpJg/dM47fm7u+xM7XNqQVsYoxi2w2RSHDXaFxvDCDC3XJE1VCbb5JYObImW5/pnvrsV6pkG
	/5uHjaBJc9ELL+O0uvhwkl2t1YV/KlNsJ7YgwhE247U0fc7LC4IJBsKwwrb09hcBZ/7gipRU2+5
	k2JHJGFCIAFY+F1BmICDsRTG9zXYvBsBI2xcNYMXxx4UBhqy83BiRL2YNgHwfZ7tlsjlfZqgLDg
	tVQKcbHaGsFWsICar1aQ/FTv2Of6uOP5iZ2yXHCOSXxIcoiX85NhVyxVW+RqtGGbKwjZ2GzTRp9
	cui9AKfHogpht7Oi7TRPwqlnR8CM=
X-Received: by 2002:a05:620a:aa02:b0:949:710e:2ccc with SMTP id af79cd13be357-9520c32452emr955855885a.77.1797871041053;
        Mon, 21 Dec 2026 08:37:21 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm166569185a.0.2026.12.21.08.37.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:37:20 -0800 (PST)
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
Subject: [PATCH 1/2] iommufd: Skip DMABUF areas during dirty tracking
Date: Tue, 22 Dec 2026 00:37:01 +0800
Message-Id: <20261221163702.61407-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261221163702.61407-1-fanjingbo1@gmail.com>
References: <20261221163702.61407-1-fanjingbo1@gmail.com>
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

The concurrent walk can read a freed page-table page. Clearing a
dirty bit can also leave a revoked mapping installed. Once
iopt_dmabuf_revoked() returns true, later unmaps skip that mapping,
preventing reuse of the IOVA. Even without concurrency,
io-pgtable-arm can return -EINVAL when walking an empty range after
revocation.

Taking pages->mutex around the dirty walk would invert lock ordering:
iova_bitmap_set() can lazily pin user bitmap pages via
pin_user_pages_fast() and acquire mmap_lock, whereas the existing
order is mmap_lock -> dmabuf->resv -> pages->mutex.

Currently iommufd only imports revocable VFIO PCI MMIO BARs as
DMABUFs, which are outside the RAM set tracked for live migration.

Use iopt_is_dmabuf() to skip active and revoked DMABUF areas in
__iommu_read_and_clear_dirty() and iopt_clear_dirty_data(). This
keeps IOMMU_HWPT_GET_DIRTY_BITMAP from reporting or clearing DMABUF
dirty bits and keeps IOMMU_HWPT_SET_DIRTY_TRACKING from clearing them
on enable, while continuing to process non-DMABUF areas and reject
bitmap queries that cross unmapped holes.

I found this race during AI-assisted code review and used AI tools
including Codex to draft and review the fix and commit message. I
verified it with KASAN and the IOMMUFD mock driver under QEMU/KVM.

Fixes: fc7063abd98e ("iommufd: Allow a DMABUF to be revoked")
Fixes: 44ebaa1744fd ("iommufd: Accept a DMABUF through IOMMU_IOAS_MAP_FILE")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 drivers/iommu/iommufd/io_pagetable.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
index 6118f1d10..40c736904 100644
--- a/drivers/iommu/iommufd/io_pagetable.c
+++ b/drivers/iommu/iommufd/io_pagetable.c
@@ -560,8 +560,20 @@ static int __iommu_read_and_clear_dirty(struct iova_bitmap *bitmap,
 	int ret;
 
 	iopt_for_each_contig_area(&iter, area, arg->iopt, iova, last_iova) {
-		unsigned long last = min(last_iova, iopt_area_last_iova(area));
+		unsigned long last;
+
+		/*
+		 * DMABUF areas map revocable VFIO MMIO BARs and are unmapped
+		 * asynchronously from iopt_revoke_notify() under pages->mutex
+		 * without holding iova_rwsem. Skip them so dirty tracking
+		 * neither walks nor clears DMABUF IOPTEs (whether active or
+		 * revoked); pages->mutex cannot be taken around
+		 * iova_bitmap_set(), which may acquire mmap_lock.
+		 */
+		if (iopt_is_dmabuf(area->pages))
+			continue;
 
+		last = min(last_iova, iopt_area_last_iova(area));
 		ret = ops->read_and_clear_dirty(domain, iter.cur_iova,
 						last - iter.cur_iova + 1, flags,
 						dirty);
@@ -673,7 +685,7 @@ static int iopt_clear_dirty_data(struct io_pagetable *iopt,
 
 	for (area = iopt_area_iter_first(iopt, 0, ULONG_MAX); area;
 	     area = iopt_area_iter_next(area, 0, ULONG_MAX)) {
-		if (!area->pages)
+		if (!area->pages || iopt_is_dmabuf(area->pages))
 			continue;
 
 		ret = ops->read_and_clear_dirty(domain, iopt_area_iova(area),
-- 
2.53.0

