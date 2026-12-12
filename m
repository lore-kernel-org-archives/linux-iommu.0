Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074464;
	b=Vw3PRkDETBkmPRiHE0ge9XsGV28eeHgq2E8nNwgplfFs/1gYQksEToIdIFppds1kHT8P
	 PQilQFtL/dEUYe4iRCY4lGEEovdRWNuYvBUVLEzeqi34BHeyF86nDblj8/Ko20X8FVNzQ
	 fxbVLprrB1FZsgG2cm0egMP5REq06GI8N9HGXfposjYfrEomG1dHkqXvTAH1Kc5Ck6nY0
	 xb+ou53wWIYgQJDs4VjyVk/Hvv/DmVduyLyLVCk01s/Kc1qTpWIEwRD/LZLKNqAqaLmT9
	 H5EVd8X9S5iu/2gSx6RKM5zcVqsfqTDwzTC92pKIEOuH+8b0V2Eb7hr82VAeX9BEkTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074464;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=o09kp951dSge5sSv0dAxMsZqtfHlwmAY4UklaWLW7Vc=;
	b=oqgupTeoL1srKCV8xX2U0curKqCWV+DNrwdGD3Rk4Xa2D9oyUMuabyGM/Ef4oqiMEB7U
	 xd5ol29lIjcAj1JtEcH801+Liqaxq3AbUqCgG2nMgaXUl218ORvUWBIKWEbD/dOkKdlwQ
	 OBGqpsVUppC5ZgIASK7PTlwItq0xTlbqF0pyO2Q6/XjYVY5ENl8wQtGl2wztv21WE1xTT
	 Q2Oeh58FDa5NzhAw61eIRS4WnHuN6pBO5z6LrbJOhbYEIZ07jyKAfxvDNEihZ0RMcO59p
	 X5lM+izg1LyrUmNy1JLhRVGfw7dnboviRzT1PAOwnpxhJgae7UYsWv7xY0vWxYloFXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=D62zTRpA;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8DA606A330;
	Sat, 12 Dec 2026 11:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8DA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=D62zTRpA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074463; x=1828610463;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=o09kp951dSge5sSv0dAxMsZqtfHlwmAY4UklaWLW7Vc=;
  b=D62zTRpAADSd55VxtarA9ZMHSolqviEBLmN7dGy+vzTKyfNmLAnaz3BT
   ZyS6AIP1iTDLW+gD4ElATRG4Enu0LBNJCPWFDtYaqBwNYJmpyCRnboIWj
   spiJRqunTuYGWXynx2gwP70jquuUOSvTQwcFapnHVsF7mm9xzwuEJ73UF
   t1j4BwOUkRnpceWOTrwJqRopfYNrRsDw4azVb33xTnA2eSi1FdjVs9wl1
   gmRbX9TX5gnY/MU17UBYR6WQUmAdPviw4/6NN8SzEoJTnkWIHhu/Gnk2O
   h/9wOVRqPRBbPWHZ2wkzOiE1A64+rXNy0UMi+xfj6WVmo7PlJd3OOfsgR
   A==;
X-CSE-ConnectionGUID: HObwWNcOQZi0evNpwQZEOQ==
X-CSE-MsgGUID: 8wnHg2XoSte0OfyCwZc6nw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36262610"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:21:01 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:4531]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id e3a10a8c-31cb-4a33-a6c4-e21f7a6635d6; Sat, 12 Dec 2026 11:21:00 +0000 (UTC)
X-Farcaster-Flow-ID: e3a10a8c-31cb-4a33-a6c4-e21f7a6635d6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:21:01 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:20:56 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v3 11/23] nitro_enclaves: Let the region tracking arrays fall back to vmalloc
Date: Sat, 12 Dec 2026 11:14:01 +0000
Message-ID: <86b14972b8a0b70a47d3c899d9d01aa41a4ecd8f.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

NE_SET_USER_MEMORY_REGION allocates two tracking arrays that grow with
the region, and for a large region kzalloc_objs() fails with a WARN.
Neither needs physically contiguous memory, so allocate both with
kvzalloc_objs(), with __GFP_NOWARN since a region can push even
kvmalloc() past its limit.

kzalloc_objs() also capped both arrays at KMALLOC_MAX_SIZE. Without that
cap, the region size alone decides how much the kernel allocates before
it pins the first page. So charge both arrays to the caller's memory
cgroup, and size the array of physical regions by the number of regions
the slot can still take. The check against that number moves into the
loop that fills the array, so the array cannot overflow.

Fixes: 7dc9d4309fdb ("nitro_enclaves: Add logic for setting an enclave memory region")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v2 -> v3:

  - Charge both arrays to the caller's memory cgroup
  - Size the region array by the regions the slot can still take

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 47 ++++++++++++++---------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index e170c0a523e6e..9582ebdd1e351 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -978,6 +978,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 	long gup_rc = 0;
 	unsigned long i = 0;
 	unsigned long max_nr_pages = 0;
+	unsigned long max_nr_regions = 0;
 	unsigned long memory_size = 0;
 	struct ne_mem_region *ne_mem_region = NULL;
 	struct pci_dev *pdev = ne_devs.ne_pci_dev->pdev;
@@ -994,15 +995,25 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 
 	max_nr_pages = mem_region.memory_size / NE_MIN_MEM_REGION_SIZE;
 
-	ne_mem_region->pages = kzalloc_objs(*ne_mem_region->pages, max_nr_pages);
+	/*
+	 * The slot takes at most max_mem_regions regions, so one entry more
+	 * than it can still take is enough to see that the region does not fit.
+	 */
+	max_nr_regions = max_nr_pages;
+	if (ne_enclave->max_mem_regions - ne_enclave->nr_mem_regions < max_nr_pages)
+		max_nr_regions = ne_enclave->max_mem_regions - ne_enclave->nr_mem_regions + 1;
+
+	ne_mem_region->pages = kvzalloc_objs(*ne_mem_region->pages, max_nr_pages,
+					     GFP_KERNEL_ACCOUNT | __GFP_NOWARN);
 	if (!ne_mem_region->pages) {
 		rc = -ENOMEM;
 
 		goto free_mem_region;
 	}
 
-	phys_contig_mem_regions.regions = kzalloc_objs(*phys_contig_mem_regions.regions,
-						       max_nr_pages);
+	phys_contig_mem_regions.regions = kvzalloc_objs(*phys_contig_mem_regions.regions,
+							max_nr_regions,
+							GFP_KERNEL_ACCOUNT | __GFP_NOWARN);
 	if (!phys_contig_mem_regions.regions) {
 		rc = -ENOMEM;
 
@@ -1049,19 +1060,19 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 		if (rc < 0)
 			goto put_pages;
 
-		memory_size += page_size(ne_mem_region->pages[i]);
-	} while (memory_size < mem_region.memory_size);
+		if ((ne_enclave->nr_mem_regions + phys_contig_mem_regions.num) >
+		    ne_enclave->max_mem_regions) {
+			dev_err_ratelimited(ne_misc_dev.this_device,
+					    "Reached max memory regions %lld\n",
+					    ne_enclave->max_mem_regions);
 
-	if ((ne_enclave->nr_mem_regions + phys_contig_mem_regions.num) >
-	    ne_enclave->max_mem_regions) {
-		dev_err_ratelimited(ne_misc_dev.this_device,
-				    "Reached max memory regions %lld\n",
-				    ne_enclave->max_mem_regions);
+			rc = -NE_ERR_MEM_MAX_REGIONS;
 
-		rc = -NE_ERR_MEM_MAX_REGIONS;
+			goto put_pages;
+		}
 
-		goto put_pages;
-	}
+		memory_size += page_size(ne_mem_region->pages[i]);
+	} while (memory_size < mem_region.memory_size);
 
 	for (i = 0; i < phys_contig_mem_regions.num; i++) {
 		u64 phys_region_addr = phys_contig_mem_regions.regions[i].start;
@@ -1092,7 +1103,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 			dev_err_ratelimited(ne_misc_dev.this_device,
 					    "Error in slot add mem [rc=%d]\n", rc);
 
-			kfree(phys_contig_mem_regions.regions);
+			kvfree(phys_contig_mem_regions.regions);
 
 			/*
 			 * Exit here without put pages as memory regions may
@@ -1105,7 +1116,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 		ne_enclave->nr_mem_regions++;
 	}
 
-	kfree(phys_contig_mem_regions.regions);
+	kvfree(phys_contig_mem_regions.regions);
 
 	return 0;
 
@@ -1113,8 +1124,8 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 	for (i = 0; i < ne_mem_region->nr_pages; i++)
 		put_page(ne_mem_region->pages[i]);
 free_mem_region:
-	kfree(phys_contig_mem_regions.regions);
-	kfree(ne_mem_region->pages);
+	kvfree(phys_contig_mem_regions.regions);
+	kvfree(ne_mem_region->pages);
 	kfree(ne_mem_region);
 
 	return rc;
@@ -1504,7 +1515,7 @@ static void ne_enclave_remove_all_mem_region_entries(struct ne_enclave *ne_encla
 		for (i = 0; i < ne_mem_region->nr_pages; i++)
 			put_page(ne_mem_region->pages[i]);
 
-		kfree(ne_mem_region->pages);
+		kvfree(ne_mem_region->pages);
 
 		kfree(ne_mem_region);
 	}
-- 
2.47.1

