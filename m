Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925147;
	b=Tp4UbrZnfWWng1/SSMZXxlctwMqGps0+iT5ALEbbODPXK7FYuq7L699NoZ93Eaf11j+S
	 HV8jVOVXYfjQmhbjdp8d5afNfG4C1Ex4PTNSRkRVEmgX9iEDxvnrQySBzl+byy7SaDjZb
	 vPZZPBu5ytZdcxNU66WYjbLNaaQMpzauKlzhtYKqHFk/NnhVs0i5q7dTOT4o31EZJFUkq
	 LzVr9i4A/EcwdH4fNRVc5W8nRA2LWiftfYThihQLWIjmkoBAyG7Wr8dukYeHTynovoI7P
	 O0M2pa3+GjzfFrcGjg7krJG+WZrhsrk2MgfPT7WopkPAdI00B5naAMxfKZmH6lYDA/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
	b=rqaBCoGIT2yLCVlIZtb7slDKvRs/e4Z3djDcGzQgeAqtqgQTHQsBh3SauGgORnRhI0UP
	 Wgtg/qiLwBBTbOq/KiiRsmp2Km+ctgpiQ/YhIJssE6muPXwq+772kQd6LEXd8spkv1jnp
	 YGioDSZKy3IwYYCmQBP4l0JrwFuoPeb/rNI32JSXiWsABJacnZS1RphJvCJsTqknEbH8x
	 YxfQsXJi7a8oPCOQ4Ga1rqsqikK6AC6zYygwdiygoPm8kMXuM49c1iSnxrjK8jDquas4d
	 iZB/PDNcZDrJ5IW+W0uDuWDQ8Uhi/hboeqjP9TRilLXnkA+sYXUfQYWj8AUvVUFrwGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXNydWE2;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359EF606A682
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 17:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359EF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXNydWE2
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so14893f8f.1
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 09:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925146; x=1797529946; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
        b=RXNydWE2sW+ZNkXJKmdlJrsBKk30pB9Iv/tshopYpAQTa4C0OIpEpGSrBkbAdVGA7t
         Z94RzXVAYVhdkLv9wQkgl99t4WVBnUnqXghW/1RTnUVcGbya5okeJaBYCuwuQ5pG10og
         Y2coC8ZUVA8MEr2RDzkpmQaMIS1q0uFKQ8hxV73JGGzDPG5y0qj8LQSrhIoLpy8zXDCy
         v9Wax+Y23tYcGVxKfRa+IKvkSzNm7Ci7xOqsjNBbwnf5/yqii7FFLMNJjfUF7iM9y8MI
         A2aNYBd7swlJkfdtLFD18ibbTmLqxtZZ8GCNxrUc8EnMOwX4N2M2VXJXusZkY1GL0Yre
         lLww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925146; x=1797529946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
        b=yid+QLkbgVBEOeRtoj/8XgoTGUaoeXE9iqENlKN1CaXAmSb5SaMi6MUzLsn6/ObRCG
         Vx6mbNaT0EPSPMS/H/7O4L8RLPWmgULKbsk9TdRL7MFdbFieybXTxgX3S2xuLEeIjWDw
         03r5NrKDS5GGENP+E668y0tpHQLpuT50T8C8IZjGKHnYTNxXviyb8XXwpR/qNv3tMJm9
         pu9hKtLTsv5cHnxLNiJ4m1EjkNlIasou5wO+AwtWezEouuvzkkaRfZU0iLFDSNJ1jqxo
         vs84yoTE7pPiNvkzC8bKZ7/UmG5gGSa8VBRFk+O5ocmlgOOFf9xIErZEvhRveeXvxhyf
         KX2g==
X-Forwarded-Encrypted: i=1; AL+hErGZfURCluCuW1WVjZ/vHfzKlo1ACF5Z2kVV3bzfmQzXcqR+FCoCUA3NUPoKP8h66n06dumoUA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHkUSGy4exjQwl2B+Ki8et2d3StXr1lJ+zg9B6BTADqCQgf/lsI
	uIwt+cLrN/dNirxNheKowTh0aSK9evjE1AkoroN5RnTWvQSCLkhMPB073nNFJ3FI4BjDt4D7SZ4
	skGgZvFpyjFXUi/YcTpY6fQ==
X-Received: from wrfa15.prod.google.com ([2002:a05:6000:50f:b0:4db:dde9:b914])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4504:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4e04879959dmr8821689f8f.11.1796925145356;
 Thu, 10 Dec 2026 09:52:25 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:02 +0000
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
Message-ID: <20261210175209.224169-3-vdonnefort@google.com>
Subject: [PATCH v4 2/9] arm64: Add support for MEMBLOCK_PTEMAP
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

Force a PTE-level mapping for memblock regions with the MEMBLOCK_PTEMAP
flag set. This also disables contiguous PTEs to make sure any page from
the memblock region can be safely unmapped from the linear map.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/mm/mmu.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 19459a4a870a..f90138dcfcc2 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1184,9 +1184,8 @@ static void __init map_mem(void)
 	phys_addr_t init_begin = __pa_symbol(__init_begin);
 	phys_addr_t init_end = __pa_symbol(__init_end);
 	phys_addr_t kernel_end = __pa_symbol(__bss_stop);
-	phys_addr_t start, end;
 	int flags = NO_EXEC_MAPPINGS;
-	u64 i;
+	struct memblock_region *r;
 
 	/*
 	 * Setting hierarchical PXNTable attributes on table entries covering
@@ -1226,9 +1225,14 @@ static void __init map_mem(void)
 		       flags);
 
 	/* map all the memory banks */
-	for_each_mem_range(i, &start, &end) {
+	for_each_mem_region(r) {
+		phys_addr_t start, end;
+		int rflags = flags;
+
+		if (memblock_is_nomap(r))
+			continue;
 		/*
-		 * for_each_mem_range may return sub-page-aligned boundaries
+		 * for_each_mem_region may return sub-page-aligned boundaries
 		 * after memblock_mark_nomap() splits regions at byte precision.
 		 * __create_pgd_mapping_locked aligns phys down to PAGE_MASK,
 		 * which could accidentally map no-map memory on the boundary.
@@ -1237,17 +1241,21 @@ static void __init map_mem(void)
 		 * regions. The cost is at most one page of unmapped gap at
 		 * each boundary.
 		 */
-		start = PAGE_ALIGN(start);
-		end = end & PAGE_MASK;
+		start = PAGE_ALIGN(r->base);
+		end = PAGE_ALIGN_DOWN(r->base + r->size);
 		if (start >= end)
 			continue;
+
+		if (memblock_is_ptemap(r))
+			rflags |= NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
+
 		/*
 		 * The linear map must allow allocation tags reading/writing
 		 * if MTE is present. Otherwise, it has the same attributes as
 		 * PAGE_KERNEL.
 		 */
 		__map_memblock(start, end, pgprot_tagged(PAGE_KERNEL),
-			       flags);
+			       rflags);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

