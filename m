Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217243;
	b=QHWvFh6DpHjQsCVlyBR6vjpRY4IUbl4LkI+O8vP1hK3qWeatutktnG7wSAscNn6Y57Xb
	 DkLdAfYzNVMCPQcWlT1c1JjjPvqQo8lhHUFInLQGZVZTQTTOR8ct9/mesFy8Mggj5mjWI
	 +W/k16AjnkkOlODqmkzFEEMIes4nG8303vodiKkBH9PJsm9hZ10wPV2usBRa+MIjzMWzW
	 rnaGPJERUz3oGJwx5lpSYRjUhhGvftAMz8W937ctRTwIVaPt6KaO91DK/PWCyyuILBnW6
	 A+XwTRhSYRjsuBSLP/6MXDeqTbT9JQleczyPngIqXrtw7R784ym6xKSd/ckEbGmDRAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LHSn70XKHzfoghlNo92jZP1E2+Qh1QaF1BAJinyVqp0=;
	b=Zz51zIMgauJUgTTNuBYdmRhm0ABZOY+tSJ+hOLT39K+SFHR8QwEuhH8EF8H5lOS92szG
	 imWQAd2+jGxRycdoMr9Xvw5PuFAb1qcwFOgdQoth34iLwaWWY0uK8MZcC5jPRM9EbbRIB
	 4se9sS+WriHQh/V+mh/BgKDuNDpszjXU3na7byID0bN4HRlASPQOfxxaxiwHeux7yD/h/
	 nzruFzhEC4a47OMVz105p3613bBsn6GQBw+KYHyruy+gw+4wFFVYGhINT5p+79Gse3Dky
	 om4qDqlSferOEvQhIRJSDmHGTm58WipQYa3DUDgyAfokwTkM6rmGSXJlWMlAD9UcfWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sON06WGz;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328DE606A31A
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 13:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sON06WGz
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67583c777abso13886677d50.1
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 05:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217242; x=1796822042; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHSn70XKHzfoghlNo92jZP1E2+Qh1QaF1BAJinyVqp0=;
        b=sON06WGzBdXXK2TkzPAXulUgAIEgdJH48/THxMUNIDxm++losQZhG985oW9nEaR3Cd
         U+irF8ClE9QL0bG2WZ9BITcJb02Zqnp9RKMlT7xyN66DjV19prgN5NWbsH48cHFnqAaF
         wNMjHG9vY8EvwLvzCRgN1+OHEP+HV3aDI18z74zr6zhWmaBB5TMJb8llL1jIntAr/AWn
         0dpopC/YaJ68wcq5yqnBYfPnMLQKo5ZpBKSawy+Ymnu0PFbDXIG23WB4HuE1jV10V0rZ
         B7U+x54OLrVYxaEZsBTD+DJ2KoGcCNMQfHBHn8hVjtyOZE9Rhk0FNA15iCFlJn0MLwpE
         ftLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217242; x=1796822042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LHSn70XKHzfoghlNo92jZP1E2+Qh1QaF1BAJinyVqp0=;
        b=uaEz5JmNc8y/DnIvoeLZTVnHj5XVEECjteqmv4t04qJW0xjdHIjmQ7te15Jqib8JVS
         VrBE9mz9YZYofNrmbyw2XqklBQ4SGaB6yVJcpVzWzlBiQdcdt7wgorm7WIHCzNDVdt+d
         Cgv6fUpBoBSCM8H3Ebk4Q0Fp/s+xZ8xY12cdfYmcs1/C/ZP37IinzwgJydi+4rWymkJG
         tNIFqkgYTHtfQC1djUvN0F7rQCgdJAPzz8ARyZ6pySZSyqLExmkWvjLNvjWyf62yistF
         qvJdgakyd36YnQk2nnrryYb408FDmPzjXg3jYnH78LRmebLC0i4zAHha8yiQLuKvQ8ZP
         YPSQ==
X-Forwarded-Encrypted: i=1; AL+hErE/RizZAt8/UhN9z+0kLldNcj1YliHjnMmhWUau91vJLoP4ZxuuyUdQdzlItB0zxjFiLc7mxQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9erxxg7fKHTwwOxkf0Q1jeoomNrXep34c2tU7POklbbKfEIYGr
	aWN1PzrkhuJnmqt8YMQjBzb/89fFRRTSC4vEI9Txa0/uO8evzWOjRhop
X-Gm-Gg: AZFdTZe7yMlHGeTWruRhGoLVMcJW6Eo12/EjH1b7LcYuEWgdqyvNhS3uRaEPGKJt17g
	VUBmm5gkVxv88PSkGwqbTb3lryHwUU5TqPTqhJfZtQFVa4QUgCIVZEwMn2/reRa5UNwPxxrhDlZ
	3Buw6gvWlO3zNT0BjlxmhVqfwwZaq8dA1Gx+B0zPXbhYKhWR6oG0VdwRsLiyXMBt5tCmil8jNvI
	t3mQ0/x4gBe7NPR2IUm/Khgs9/IF/hTA42u15a54CfO0lpb83ytQmXTCSVD/Hhv22lklet+A64L
	U9FTztyMF4LSbsL2hN83nvaqH0jfSZsU4Fg+Q9gl/k3xiCp3XI5osZyuezZXOXnRtpVUJBNwQlz
	xGMkEoiA5E7x8WK3wDs5vy//5atUFPUOSyUhnOfHAvR4Gfesegh7E4COK1QqUejUDRMBEgYHtJz
	HkCyFTvvvx80bwDv0Pc8b5sM2YtT4ucM3epEhuvg9bzh/Ajun8YMr2UhprLREbFaWMC7lIxwOG5
	fSvpmkGhZ50EZhg0Wq6mRyyxNBbTBXegJSXsKoxd4yxbcSNqKCiLweM4qP8Eu9nEvLQj4vL6R5D
	BpKXPjBC3/r99fp+nsxLrJ4oXsuGLynWw1s4vYwlBHuQ3iu4OMn6xE/sSLFFNWss4wWMJ5bZKZp
	VwNF1IgeGYd583sqRS/NgIHaZtQKb
X-Received: by 2002:a05:690e:108a:20b0:67d:f3eb:9e71 with SMTP id 956f58d0204a3-67df4407373mr11053312d50.13.1796217241944;
        Wed, 02 Dec 2026 05:14:01 -0800 (PST)
Received: from mm-saas.. (h37.29.184.173.dynamic.ip.windstream.net. [173.184.29.37])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e507c2e8asm9970723d50.19.2026.12.02.05.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:14:01 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: James Widner <jameswidner2@gmail.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] iommufd: avoid unsigned wrap at the top of the address space
Date: Wed,  2 Dec 2026 13:14:00 +0000
Message-ID: <20261202131400.2295591-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw-G094ik8fz3XSO@google.com>
References: <aw-G094ik8fz3XSO@google.com>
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

batch_to_domain() computes a PFN run's exclusive IOVA end using
last_iova + 1 even though last_iova is the inclusive area end. When an
area ends at ULONG_MAX this wraps to zero. The first PFN run can then be
extended over the remaining area while later runs are submitted with a
zero length. On paths that accept the zero-length continuation, the map
succeeds with translations that do not match the pinned PFN runs.

Teardown reads PFNs back from the domain. It may consequently put the
unintended page installed by the extended first run while retaining the
pin on the intended later page.

Compute each run size from the remaining inclusive distance instead. Stop
after mapping the terminal byte so the IOVA cursor is never advanced past
ULONG_MAX.

The final change passed an instrumented current-source mock-domain A/B. A
semantically equivalent Linux 6.12 backport passed a separate emulated
device-DMA A/B. One million randomized arithmetic-model cases also passed.

This finding, its tests, this fix, and this changelog were prepared with
substantial assistance from language-model-based coding tools.

Fixes: f394576eb11d ("iommufd: PFN handling for iopt_pages")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
 drivers/iommu/iommufd/pages.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index fcdbde007a9a..e867cb824164 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -512,7 +512,7 @@ static int batch_to_domain(struct pfn_batch *batch, struct iommu_domain *domain,
 	int iommu_prot = area->iommu_prot;
 	unsigned int page_offset = 0;
 	unsigned long start_iova;
-	unsigned long next_iova;
+	unsigned long size;
 	unsigned int cur = 0;
 	unsigned long iova;
 	int rc;
@@ -525,25 +525,27 @@ static int batch_to_domain(struct pfn_batch *batch, struct iommu_domain *domain,
 	/* The first index might be a partial page */
 	if (start_index == iopt_area_index(area))
 		page_offset = area->page_offset;
-	next_iova = iova = start_iova =
-		iopt_area_index_to_iova(area, start_index);
+	start_iova = iopt_area_index_to_iova(area, start_index);
+	iova = start_iova;
 	while (cur < batch->end) {
-		next_iova = min(last_iova + 1,
-				next_iova + batch->npfns[cur] * PAGE_SIZE -
-					page_offset);
+		size = batch->npfns[cur] * PAGE_SIZE - page_offset;
+		/* Avoid representing ULONG_MAX + 1 as an exclusive end. */
+		size = min(size - 1, last_iova - iova) + 1;
 		if (disable_large_pages)
 			rc = batch_iommu_map_small(
 				domain, iova,
 				PFN_PHYS(batch->pfns[cur]) + page_offset,
-				next_iova - iova, iommu_prot);
+				size, iommu_prot);
 		else
 			rc = iommu_map(domain, iova,
 				       PFN_PHYS(batch->pfns[cur]) + page_offset,
-				       next_iova - iova, iommu_prot,
+				       size, iommu_prot,
 				       GFP_KERNEL_ACCOUNT);
 		if (rc)
 			goto err_unmap;
-		iova = next_iova;
+		if (size - 1 == last_iova - iova)
+			return 0;
+		iova += size;
 		page_offset = 0;
 		cur++;
 	}
-- 
2.43.0

