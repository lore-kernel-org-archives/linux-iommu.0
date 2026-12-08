Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751175;
	b=Be59qLYs+6+jov+gJnQuTxC2Xtte5LxB3FErpoUCL5iQmAO2q0Vjiwt4KczWd9C20VuI
	 sZ6SNUH++M19HNIaeWmvRppNFv1/+5L84Wky4F7RBS3zV5PCZT/fGN0YZRTs31bDt0lQc
	 qDxmrIhl4GLMHNrpOB/Ii8hXx90HDoT3uF1AGpUcw+P6YtisdLajmLO6sbZduxMPLXNeA
	 UNoB7a9xDQwgbpQdXiDtkJ8XythnroK4wf1AGh8FKdpRlaGXBp4ev7PWJ2P5PoS3UVp8t
	 7NrOOWglYLOR9bU29ENJ/xEpCJrq3TZsA9gwyfksDUgWAIPGBy3QyUYGL/HX5HVzQ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OHFTWnv8hUThTFF+i90wqoEzYOjTdnzxQ0CsZkWlHQQ=;
	b=xwssdGXYt7zH2aPWv7PMtW8XgFmJZvn/cnMChvRCyv6NS3hKSVYOCKxUbJxaD688V43v
	 C8uB1o7EX6J8mrMnyfoMpNNIb6i0VRZlSNJiWTOYW+bLsUoabkjBkR1UxVtEmJ39j+gGc
	 kFtxrIjDgVzQUSanmv0SIeSI8p+Iq+R7hd/eTGjuaHxo1GTPlV6mrEOFW68G0QSr1/4ju
	 yzM1DnHCqZFuhUB8BjgSUzkBY4rmDmkSylf9gxFvPtMfI/oTo1jpAcBIuIgGWXtEyNwIJ
	 GYQ/7SHdrlLlGp9NOsry0JexqveF6HmK7uQ9WmNluaVdpzjBUAtuLa1fQv3/91d9Qyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="L/GG/q4P";
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1959F606A33B
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 17:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1959F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L/GG/q4P
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c525afa7494so340036766b.1
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 09:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751173; x=1797355973; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OHFTWnv8hUThTFF+i90wqoEzYOjTdnzxQ0CsZkWlHQQ=;
        b=L/GG/q4PCRtr0S7VB1SIL/NmKYSILRAC2oYNKRi+SpyzQx+8wDlw5Umk/8z6UpkEh6
         IwJBIl05cu2FTn7d/vvfTaQQnaX1TSy3Wa6iYpECvazVPhP/utX6fj3pBOTZw+Jig+PB
         Ig1Ag52FP4IeTlxAQL0+WznXlzVCX1hQ57qCa3hQmeKNkOWIX0jj3DLeEBbz05b7z/Wk
         z9G2M6Tr49c/IHAE219p0GRTZKmEwhCQyH5QSTuP/DRILApt9ZaCZY92gZwGkyO7khTW
         Wm1uJDqaY090E1J80Rjvxbf5zdp9XXY0xJJPeED2Krt+9Fn3PwkQAETC8pmg8l5wZUPC
         +vIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751173; x=1797355973;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHFTWnv8hUThTFF+i90wqoEzYOjTdnzxQ0CsZkWlHQQ=;
        b=E9fD4rKSwUPP0JQUEbhm5pv0hp5VIVY4T56VJD26RfrBeGBiYHRQpwKh+pLeE3s94v
         PHrofzc8J+IKe/SKrOTD0Sr6GN2VZh9xuvHXpzfT5NqBwfczduh4Sqc4A2XWIMPb853I
         OwWkF+Grjq8gKk7TWn97EnhStI05J+2yHigOXzjkYsvYmAT/QyTYLRo4orAp0wMlOk0V
         h94Bl0abnOX8q3xmBAKr0wd4+JAMX9IffWF5zJrJ2Ra+tbSBJOQYxRzlXnvzBRL7zEhv
         G5W9eIe1jydnZo4ZEqRZZ4pRTghE8HLaU9/vE7RwY+kPk1RwSdxi0mcD9/IMt9p7EZqU
         Cycg==
X-Gm-Message-State: APuU4Z/p4/EE8eD92dkdR/Ii55UZxCD31QLuKD9mR53SdGJ9cIA4ycFW
	8O38i1PBEBoEJTI0DRTYCF4m4rLBCFs2OLd+KIOBF+RUh23YzQr/VoIz3McfIGS56PqF1Sx8lsP
	wFrQ4zrm5GdSTzxGNB3ZJv08H3hfjRlswnq8uEmCDfMWiSF6vJoczT2rXqbKh002kOAOMJbbw5n
	N85ZVtXpf1E6ufVYxCePZWWCKG/X2feFWx920hj4GH2qB7zQ==
X-Received: from ejcmy36.prod.google.com ([2002:a17:906:5a64:b0:c52:50f0:d7fe])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:c155:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c559642a75amr17003566b.12.1796751173257;
 Tue, 08 Dec 2026 09:32:53 -0800 (PST)
Date: Tue,  8 Dec 2026 17:32:44 +0000
In-Reply-To: <20261208173247.2014377-1-smostafa@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208173247.2014377-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208173247.2014377-2-smostafa@google.com>
Subject: [PATCH v3 1/3] iommu: debug-pagealloc: Fix overflow checks
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

There are few corner cases with the overflow checks:

- __iommu_debug_map() checks phys + size for overflow into a size_t.
  On a 32-bit kernel with a 64-bit phys_addr_t (as ARM_LPAE) this
  would report an overflow for every mapping that ends at or above
  4 GiB.
  The mapping warns and is not counted, and its unmap then underflows
  the page refcounts.

- check_add_overflow() uses size instead of "size - 1" which would
  fire if the top of the range was mapped.

And while at it, make the end in __iommu_debug_update_iova() an
unsigned long instead of size_t for consistency.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261111185931.94882-1-griffoul%40gmail.com
Fixes: 7e84593795b3 ("iommu: debug-pagealloc: Track IOMMU pages")
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/iommu/iommu-debug-pagealloc.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/iommu-debug-pagealloc.c b/drivers/iommu/iommu-debug-pagealloc.c
index 80164df5bab1..5faf53aa29f9 100644
--- a/drivers/iommu/iommu-debug-pagealloc.c
+++ b/drivers/iommu/iommu-debug-pagealloc.c
@@ -98,10 +98,11 @@ void __iommu_debug_check_unmapped(const struct page *page, int numpages)
 
 void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t size)
 {
-	size_t off, end;
+	size_t off;
+	phys_addr_t end;
 	size_t page_size = iommu_debug_page_size(domain);
 
-	if (WARN_ON(!phys || check_add_overflow(phys, size, &end)))
+	if (!size || WARN_ON(!phys || check_add_overflow(phys, size - 1, &end)))
 		return;
 
 	for (off = 0 ; off < size ; off += page_size)
@@ -111,10 +112,11 @@ void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t siz
 static void __iommu_debug_update_iova(struct iommu_domain *domain,
 				      unsigned long iova, size_t size, bool inc)
 {
-	size_t off, end;
+	size_t off;
+	unsigned long end;
 	size_t page_size = iommu_debug_page_size(domain);
 
-	if (WARN_ON(check_add_overflow(iova, size, &end)))
+	if (!size || WARN_ON(check_add_overflow(iova, size - 1, &end)))
 		return;
 
 	for (off = 0 ; off < size ; off += page_size) {
-- 
2.56.1.987.g2ec0ab4260-goog

