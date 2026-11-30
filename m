Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057248;
	b=rYgL/4ae6EJek9dXXlwFn6cSHj+IpO4VzH2aNL9UmO1tuyomv1p2SzRgDcGo52dgSHOo
	 1PWigvAKOGvWoK+7JtC69TVINIZH4kyBYO2NmHamZWz/alvlg/FQucp40CapGSsobT1XH
	 s49Dn+LYKL7zc/Px2GwYTWTpyrXLZlj96ESWr6z2u8AyN+S2QaHmYs0E0/ddytxUFhxIk
	 qQssymVgiiZdiYtgwvKylaQN8M1mHXbFUALMsIXP7YwOcbzwVmg59mi6O+lB+PW5aHxWw
	 boPQHViJJ7s+ZKiypJCRKi0pMjuBEAgm159eqrPboZYHagfJfIlYqlNz9AMkB+LIIWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=WdPj+K1UsckR120qdiO7XklWg41uzunlz5rCIX6jKtc=;
	b=pLiArYnh3jZlRCMtNtf8yDyPP7lfhnMlwheOncInq/OWeUPEHvgvzuz8OLlHHabfQBXV
	 +tfwv4hpnGQO5LMrKRwaY5PFMBOx46CPVjnDD2ZZye5oqTRQ1OnZ9AFtwRxAeLbnOkqCf
	 TJPAeSsEJFPi7Q4CL8qvohPyGkIQlM/Nd24WjK4tY2VYcqk8lZqdnT+aTOOrVWSE8AbpH
	 +iwfIlibfayS4mZvRnAyPCRmHG+5c0odxKGJzkV8cv02o5D+1+ux3w+7lDdxqurpSh5jn
	 5ImXYzBvWXyV0oJPySpZbknC7hrZVv5rlb7FDYrV0CgxxwRgKJrHg7KqqiynkrIhXDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dGELKopr;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61319606A32F
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 16:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61319606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dGELKopr
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so88236015e9.2
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 08:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796057247; x=1796662047; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdPj+K1UsckR120qdiO7XklWg41uzunlz5rCIX6jKtc=;
        b=dGELKoprkCF69YQIx0K32ukPdSyn/Nxg3/h23x1z5lh4AiM7CvlYnN634ACKggBk7r
         LXFGbld8H4GnR8csx1Xg4/OG+KIyJnvAohRYW67UACX7cONNrOiPyHCICpr8np2v5dk/
         UQHOSRTbKC1PsI7fGHj3dja/uVabGLR3dDj03fDDKaXez+AWt0SWPyT9lMtB9FIPIn7j
         K+xKAF1fy3xfGRCSvaKS99CeWG2T7kZAU/mlNolvzCNEIZt22SD8saM2G47Gea0LSMBM
         loME4y3XdW+3Hm4sgk/pGcfwP+5FTG2YYzvSjrnVF3CaEw+g/RsmcfH1rVp1NGC543Ue
         U+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057247; x=1796662047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdPj+K1UsckR120qdiO7XklWg41uzunlz5rCIX6jKtc=;
        b=ojRBZFUDD19reDm6GZIZsJrSUb0FOHtPvNE2X78scya7ZFx5WEvgZP4qvKoO7CEuuk
         cV+nWX09GL2ilW2DvQumfvWVSPMY4ojz6w+fr8ZnOm+PF9DTYhFtvH3J1vmvGa5ddo55
         iHwMULhdru5B0Aayrb/lLzUT2Ky9K0/H+ycfPh5fpIn5ZCNKREIlHSnTstiLypQRQ0bF
         Fqrn+U3BdH3RhElAPqU2/jUU3Kiz4FwtZDDUsX4NzsdvbpefzKt6QjsuenmEsdjKSm2x
         rXEG7cANg5DMMD29QemQ3jAHS5t6vWUwalV5BMGjK9MpObbxPkW90GtAZHCEt4YAvWVw
         XzZQ==
X-Gm-Message-State: APuU4Z/dm9SQBNB86ePWt6WFbC2cLYf5TIdEz+0rM4+ATVk8jL5uDBnr
	rBidXiB6DQomFiuYZMcGy2MvdUvNmKSmGabBRt3td4ki4dMkpvtQ3GIIWrdI0adoirMfRfDZ8yi
	UOPiCc9rYozH1V5z1UIzqh4guysFCWLWHHt5PdAZ+e7rk3nrTdenljdmxcHeU3qqRZ02QhFRxLn
	HeUapYVf5UA8Anw26oe9nJy/7/nHxEOM9vL5yMDNb4MsFg+w==
X-Received: from wmfo3.prod.google.com ([2002:a05:600c:2e03:b0:4a2:8ef:a5af])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6748:b0:4ba:761:97a1 with SMTP id 5b1f17b1804b1-4bb888251bfmr652655435e9.14.1796057246552;
 Mon, 30 Nov 2026 08:47:26 -0800 (PST)
Date: Mon, 30 Nov 2026 16:46:27 +0000
In-Reply-To: <20261130164628.3170884-1-smostafa@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130164628.3170884-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130164628.3170884-2-smostafa@google.com>
Subject: [PATCH 1/2] iommu: debug-pagealloc: Check map overflow in a phys_addr_t
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

__iommu_debug_map() checks phys + size for overflow into a size_t.
On a 32-bit kernel with a 64-bit phys_addr_t (as ARM_LPAE) this would
reprot an overflow for every mapping that ends at or above 4 GiB.
The mapping warns and is not counted, and its unmap then underflows
the page refcounts.

Do the check in a phys_addr_t.

Reported by the Sashiko review of an unrelated series.

Fixes: 7e84593795b3 ("iommu: debug-pagealloc: Track IOMMU pages")
Link: https://sashiko.dev/#/patchset/20261111185931.94882-1-griffoul%40gmail.com
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/iommu/iommu-debug-pagealloc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/iommu-debug-pagealloc.c b/drivers/iommu/iommu-debug-pagealloc.c
index 80164df5bab1..fb6e06d42102 100644
--- a/drivers/iommu/iommu-debug-pagealloc.c
+++ b/drivers/iommu/iommu-debug-pagealloc.c
@@ -98,7 +98,8 @@ void __iommu_debug_check_unmapped(const struct page *page, int numpages)
 
 void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t size)
 {
-	size_t off, end;
+	size_t off;
+	phys_addr_t end;
 	size_t page_size = iommu_debug_page_size(domain);
 
 	if (WARN_ON(!phys || check_add_overflow(phys, size, &end)))
-- 
2.56.1.839.g22a8290db9-goog

