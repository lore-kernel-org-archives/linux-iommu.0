Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925152;
	b=WXnH5cuhc6VANhF/FjaAAOVuxiDoHFaH3UDwV5j6zsaYMQ/soA6TjhBHecsrzdEAsp6d
	 OjrJU+4kEIMJdynV17qP1spLd52e6cDBkcIg56RJJonRzW/zfOK5IILpQisRApm/dFmlC
	 ZQH7ehZcYXBAHgbJbLnSCpLLyvZ1d0a3UTiiuQQlUeUqk4IQQHBdznNu7MS/W500zXpvv
	 cPWsjHztjean4rdAuwnNEOq0kjzoF7y4b77fdwNZW5znnZggerRkQ2y+j86W+EtQR+mSU
	 0a1Yk1GBTV59+pwXtOzGqN/JFohGKqgJ9Zh66OSvfINXSiCohuG6gkpZ+x/rXHlZimA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
	b=DRchh8Ue2GUHhEobSTF4GDcNFqB8vKvwLXPQ9fL37YXCnB7CiF6IA/xd7hw1HMxwOX1I
	 1CygBYdVR1XYr3ds1ICOP7H1WDWx8fFVl5IFPqLg/Hd0psC2FwC9bZ6STNBzTelMCUtfR
	 wwlm+U8o6eg29OOyHnpURI4U8Bu7fUymBQKzqscRoxZ3fhVXqgb/dzQ94d/p9ZGMoSjqL
	 3Gua7IpH7Cq0SGRexlFMqTmbZesqFmZY/n5VaHOjcAHKWrek2IxXPxv9kHMhf4mpc2t+5
	 iPUFnsLCPzloz9sgM7Yqioag5twuTOHrv/JTtlKL1z0NYxznBc2QoajFVwhr2YrkPvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=japH0eqC;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56B7606A335
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 17:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56B7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=japH0eqC
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc2637e715so389585e9.3
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 09:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925150; x=1797529950; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
        b=japH0eqCCPG1JfEhAPGxdVIdBUOJUXeI2+r3QWn4IKhHBmeA0VB/1aqSXV6+CDw3Fk
         9WGZmQOK/He7mghSJp7FhvYltj2EpeR7n57X+onhGWmB/MOpVnd+43sX9vGzb2aFaOBX
         H/oaOxDok6IsMrhpJtJT1JLS2OX4UhjtwtSx/+yP5xmu+S5Mo+aYVJj/M3PFrS0ZUE+0
         y2X3HLvVXm3oj0lqAxS9zbPiiED4rxlhihJBz4yTUNGzmww56uGLpNWNRrBTW66jpq03
         Uzq5MR/P3oLQLKvRWPdfe0i2gaxAn9gbk/9ewvFmT7fjte4xTByQ/Cp1PifdGBQG8Wm3
         9IMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925150; x=1797529950;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
        b=dRrxS+SZ4cP6AeLxhaVgQliBoIA8gX9DG469ds0q1SG6exdGZN5EP7pjkVlArqJeu6
         /uB2TK26yGyhpPWJ0dmX0pgu0mkki8Avzt3JDC1gAiG8kyRob/g5OKzRL3rd2Z4seEzK
         WGJQCvDDiqvRhgGzfvcJ5gW8fu7pMvZXU0WzF/O1BeZizWvjrIPgHJ6zJOPYBPX4A2ON
         iKGtVawpWJW5fDLSWu3T3Dy1ktsXmgAkEqayXlEN6kxQLC7QNaBkoNVi9xfhbPxRO4Ma
         IObc8Z2Nd0bSdjMBQ2LhK5Bn7CpRF5tpuV3wlhu2XjOGp8w6dwmbE+gDutx/jbph+QyJ
         iacA==
X-Forwarded-Encrypted: i=1; AL+hErH0pUkuEZ6QQ5mWF8bIZSAJ8v7vN5TR1SAXrVLZHOv9g9V+HVat8N8Dpe2lm70nBZHq0Hybwg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9QJBO1JC9nv+kjGq41S7wVAu+9nUec5ONULUHmnp2GqYZ4Ieof
	MK1ZZHsUkCwuirjJNvIF8d1T3gOniaJtBGlgmhaaZ8iAstKWjTna8h0ctCuOY+/SyzwShsOZuqL
	5ClZW2hUm7FcOGfit/ce3vw==
X-Received: from wmbz15.prod.google.com ([2002:a05:600c:c08f:b0:4ae:362d:4d6c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e47:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc27a0d510mr1891225e9.12.1796925149957;
 Thu, 10 Dec 2026 09:52:29 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:07 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-8-vdonnefort@google.com>
Subject: [PATCH v4 7/9] arm64: Extract non-splitting direct map helpers
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

The direct map API set_direct_map_invalid_noflush() and
set_direct_map_default_noflush() are gated with can_set_direct_map().
While can_set_direct_map() is globally false, it is still possible to
set the direct map without the need to split any block mapping for
specific regions marked with MEMBLOCK_PTEMAP.

Add the unchecked __set_direct_map_default_noflush() and
__set_direct_map_invalid_noflush() helpers so it is possible to set the
direct map on MEMBLOCK_PTEMAP regions.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/mm/pageattr.c | 58 +++++++++++++++++++++++++++++++---------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index 7e476caafd5e..07d3dd932459 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -167,8 +167,8 @@ bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages)
 						      NULL, NULL);
 }
 
-static int update_range_prot(unsigned long start, unsigned long size,
-			     pgprot_t set_mask, pgprot_t clear_mask)
+static int __update_range_prot(unsigned long start, unsigned long size,
+			       pgprot_t set_mask, pgprot_t clear_mask)
 {
 	struct page_change_data data;
 	int ret;
@@ -176,10 +176,6 @@ static int update_range_prot(unsigned long start, unsigned long size,
 	data.set_mask = set_mask;
 	data.clear_mask = clear_mask;
 
-	ret = split_kernel_leaf_mapping(start, start + size);
-	if (WARN_ON_ONCE(ret))
-		return ret;
-
 	lazy_mmu_mode_enable();
 
 	/*
@@ -194,6 +190,18 @@ static int update_range_prot(unsigned long start, unsigned long size,
 	return ret;
 }
 
+static int update_range_prot(unsigned long start, unsigned long size,
+			     pgprot_t set_mask, pgprot_t clear_mask)
+{
+	int ret;
+
+	ret = split_kernel_leaf_mapping(start, start + size);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __update_range_prot(start, size, set_mask, clear_mask);
+}
+
 static int __change_memory_common(unsigned long start, unsigned long size,
 				  pgprot_t set_mask, pgprot_t clear_mask)
 {
@@ -316,28 +324,54 @@ int set_memory_valid(unsigned long addr, int numpages, int enable)
 					__pgprot(PTE_PRESENT_VALID_KERNEL));
 }
 
-int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages)
+static int __set_direct_map_invalid_noflush(struct page *page,
+					    unsigned int numpages)
 {
 	pgprot_t clear_mask = __pgprot(PTE_PRESENT_VALID_KERNEL);
 	pgprot_t set_mask = __pgprot(PTE_PRESENT_INVALID);
 
+	return __update_range_prot((unsigned long)page_address(page),
+				   PAGE_SIZE * numpages, set_mask, clear_mask);
+}
+
+int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages)
+{
+	unsigned long start = (unsigned long)page_address(page);
+	int ret;
+
 	if (!can_set_direct_map())
 		return 0;
 
-	return update_range_prot((unsigned long)page_address(page),
-				 PAGE_SIZE * numpages, set_mask, clear_mask);
+	ret = split_kernel_leaf_mapping(start, start + PAGE_SIZE * numpages);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __set_direct_map_invalid_noflush(page, numpages);
 }
 
-int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
+static int __set_direct_map_default_noflush(struct page *page,
+					    unsigned int numpages)
 {
 	pgprot_t set_mask = __pgprot(PTE_PRESENT_VALID_KERNEL | PTE_WRITE);
 	pgprot_t clear_mask = __pgprot(PTE_PRESENT_INVALID | PTE_RDONLY);
 
+	return __update_range_prot((unsigned long)page_address(page),
+				   PAGE_SIZE * numpages, set_mask, clear_mask);
+}
+
+int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
+{
+	unsigned long start = (unsigned long)page_address(page);
+	int ret;
+
 	if (!can_set_direct_map())
 		return 0;
 
-	return update_range_prot((unsigned long)page_address(page),
-				 PAGE_SIZE * numpages, set_mask, clear_mask);
+	ret = split_kernel_leaf_mapping(start, start + PAGE_SIZE * numpages);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __set_direct_map_default_noflush(page, numpages);
 }
 
 int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
-- 
2.56.1.987.g2ec0ab4260-goog

