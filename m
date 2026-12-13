Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174436;
	b=eNi1dF5garWccO/m8T+sSjDB1V21gFy6rR63ZtI6DccSvkyAVJZZBqCeQJhSmdvKFSRg
	 BiLfqFsghfc4rfkFwIbdBix6XL8g5NFJeD7AaHtIej0C7DRZz5kQUcCe8z3cNsLm5apun
	 igPjYwOPaebkUjzTF4C07zHRfcMk0cVeCwVdhgCmfT25NadLRPHnwnui9EJbNKp/aXO/s
	 7UN7X3BXhHicCizOVMlJizAq1s43eN4BL7e5H3bYUxgeuZ8K5YDtEbmnWTOqZMJCqlT6O
	 SngARrHD2GZCT9L8ZPioNtV6syETZ8RfDvLCjq0fD0GGuiwNd7/71XrmAe3dtHqtOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174436;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=MAPSUbQXQqjevGViQ6Djq/x5PG4sfbxqAZG8cg5Qe9I=;
	b=A2pqtFxhJaP8Nj3t7pVjU6YQ1nFWWhppZBDm/ObtaA+wliuvHpuqR7zpRQ65M3KxyIwW
	 za6deK+zckGVtFUg4rgg9Jre7xYBKMograsQtxOSorqyN8UtES0qLk4lUaYHo/HJvU+T7
	 byQhk/gHz+R0OJ6ULMivU9zeVHsNS5wzfMzgK02Xb0UtxHHxfxUYOGJi7hk54Vg2pWQuw
	 EBItX5jpXZn6igXynaNbHWYWIY4eAvJOxNgRaD7ANBoBZ7J76PpYMA3E6YQtyGkuSEa+j
	 VPhrhBPmHURGVzQJo7GE1yOJxhWlqdcPdefIcogb4v4EbeGLt7VEvHGDcerYFgKxpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.54.127.133
Received: from out-2z4y-a133.jellyfish.systems (out-2z4y-a133.jellyfish.systems [198.54.127.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3240B606A32D
	for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 15:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3240B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [64.118.140.61])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jnRVW4rt1z8sWQ;
	Sun, 13 Dec 2026 15:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1797174423;
	bh=MAPSUbQXQqjevGViQ6Djq/x5PG4sfbxqAZG8cg5Qe9I=;
	h=From:To:Cc:Subject:Date:From;
	b=jG0d/7JoXBZl5O+q2eDFSBWPZDVpWOKwy+h4DquZarwdMjWb7SS4zO438jodq06wD
	 NFcxBrajLZ07L/BjQb+tBZOg+ycUhnaKQCo+KPlqt5czWy9JcLxCE/RPKGzeYeVlkb
	 iwbdNdA3vCCrmbZ+ZEC049n2VftgUG5OrZTGET31XaLCEOiEQ+pNuHPN980DZpM0jr
	 sOl3Ff+zzlUugXuQbDhspxQCl84KBqxR/26hPQt0YtNHZK4JH06YrM1kKOgAwOmvYr
	 7GaIY+hhf65STtfyW0YhiTJ5/KORArvRxvOCo9mZyEKiAG8fNgcaVu5wB5GttovLhi
	 Mg7NgKdnLRO9A==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Yi Liu <yi.l.liu@intel.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iommufd: Validate per-area alignment in iopt_insert_area()
Date: Sun, 13 Dec 2026 23:06:56 +0800
Message-ID: <20261213150656.13514-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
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
X-Envelope-From: me@eltavine.com

Copying a contiguous range composed of multiple sub-page areas from an
IOAS with iova_alignment == 1 into an IOAS with disable_large_pages set
(iova_alignment == PAGE_SIZE) can pass a sub-PAGE_SIZE length to
batch_iommu_map_small():

  WARNING: drivers/iommu/iommufd/pages.c:487 at batch_to_domain+0x248/0x4c8
  Call trace:
   batch_to_domain+0x248/0x4c8
   iopt_area_fill_domains+0x2a8/0x728
   iopt_map_pages+0x3fc/0x7b8

When size < PAGE_SIZE, the size -= PAGE_SIZE subtraction in
batch_iommu_map_small() underflows and the loop continues calling
iommu_map() past the end of the area.

iopt_alloc_area_pages() validates the aggregate length and starting IOVA
against iopt->iova_alignment, but iopt_insert_area() only checks
area->page_offset and does not check each individual area's iova and
length. In addition, batch_iommu_map_small() only warns under
CONFIG_IOMMUFD_TEST and does not return an error on unaligned arguments.

Validate that length is non-zero and that iova, length, and
area->page_offset are aligned to iopt->iova_alignment in
iopt_insert_area(), matching iopt_check_iova_alignment(). Also return
-EINVAL on WARN_ON() in batch_iommu_map_small() so the mapping loop
cannot underflow size.

Fixes: 51fe6141f0f6 ("iommufd: Data structure to provide IOVA to PFN mapping")
Fixes: f394576eb11d ("iommufd: PFN handling for iopt_pages")
Cc: stable@vger.kernel.org
Signed-off-by: eltavine <me@eltavine.com>
---
 drivers/iommu/iommufd/io_pagetable.c | 3 ++-
 drivers/iommu/iommufd/pages.c        | 5 ++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
index 6118f1d100..c2435202a1 100644
--- a/drivers/iommu/iommufd/io_pagetable.c
+++ b/drivers/iommu/iommufd/io_pagetable.c
@@ -218,7 +218,8 @@ static int iopt_insert_area(struct io_pagetable *iopt, struct iopt_area *area,
 
 	area->iommu_prot = iommu_prot;
 	area->page_offset = start_byte % PAGE_SIZE;
-	if (area->page_offset & (iopt->iova_alignment - 1))
+	if (!length ||
+	    ((iova | length | area->page_offset) & (iopt->iova_alignment - 1)))
 		return -EINVAL;
 
 	area->node.start = iova;
diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index 7187a3fbf4..fcb0243fa5 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -483,9 +483,8 @@ static int batch_iommu_map_small(struct iommu_domain *domain,
 	unsigned long start_iova = iova;
 	int rc;
 
-	if (IS_ENABLED(CONFIG_IOMMUFD_TEST))
-		WARN_ON(paddr % PAGE_SIZE || iova % PAGE_SIZE ||
-			size % PAGE_SIZE);
+	if (WARN_ON(paddr % PAGE_SIZE || iova % PAGE_SIZE || size % PAGE_SIZE))
+		return -EINVAL;
 
 	while (size) {
 		rc = iommu_map(domain, iova, paddr, PAGE_SIZE, prot,
-- 
2.43.0

