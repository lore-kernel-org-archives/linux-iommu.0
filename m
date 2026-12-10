Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925147;
	b=0fWALepWcWH2SIRiOShqkbLig21XCxUjbo7Ncck8dNvmwr0K9RC4uCZmg46gANtvnz64
	 0wZp8GSBhqrQJKpFwucFmSCX6upFVhB8RNtlB7+kaLgW2b1yTfHfHh5VkSCsqmAhcb4HM
	 8OrrKLeU0l6FmcYuGuVjuUZNvcMLCZzzTbTXUBqUn7MzpX3O6bbBnvPPwJFj4X64KMwAC
	 2ua1FwBwQkELFuxuBpjKHvPJewpa1VVE+ppnTrZsvo6N9fsJnHuvNXl+gGQjGYsHJ9TAl
	 3JlAtAulSkPlIUDGDgIpEyyfXxA9TuCpnxXbNQwMasbvb9EmawfBtsZ49udnydIqpcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=p4amX43z1dUCQhLRnump1iWCsyDboL22zDEuyCV9XAE=;
	b=0VTtnw2oEkhWHMQCh29yutXWZRIHMSXfpbTM/OxtXk2NCri3VpppAAt85Y/hhslSRqY4
	 C4A6e7lShHTsRR/c8xq6wZqWmdCPTW1bZclRz1e83S2S+cuVLkf0aC89EqRd3ze8rd8yd
	 m+HMS9GDkZkuQlEfhr/GrjLZ1VyIMs+B3OviRVRlap+M+AkccuyimQmasZEnaD/+m4ipO
	 /khFNd/nE2kdaHrZvLzHIRUIHP54tFHQfvblGMy9479Gk4d99i3t+ISCPknJgsc0lyLpd
	 YHIggNTaoc8SyfaAdNSFR4ZGBQXSTce4steIs9XrA/5ym/yBeuVfBezKzIp8/YNhAEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="kY/3ErKp";
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932C9606A334
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 17:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932C9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kY/3ErKp
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so27595f8f.0
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 09:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925145; x=1797529945; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p4amX43z1dUCQhLRnump1iWCsyDboL22zDEuyCV9XAE=;
        b=kY/3ErKpWXpKloa5MqHcC6GuQLAFCEP0gwlaT0A/OyvbLEm++Kwp/URbCWhnlVJkOI
         rMiOzrJeYy45Zpb0kbkVrvqnu864z8CBfutzVOCuq/dwLNuy0yC2KcrhFT3cK7O90bCo
         fLnDe9bXnrHP4dkHurWVuap5xyPJhf+1cf9kQjQDjuLiaeGxpG/1fjWoFJlrJT7Vf7Cu
         QFLSyRuvYJRbO9QD1hmb9vF2HdV8iBUZOhyU5rUi2i2iX5LSeiliNlQzv83RuuFhpYbs
         QG5dFq6ZzQeX4KVs49ZZMtFtgoxA/Mu2lAiw9B12m+6638MNGeXSxvQlfZ/UDP9sBEBt
         6JeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925145; x=1797529945;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p4amX43z1dUCQhLRnump1iWCsyDboL22zDEuyCV9XAE=;
        b=BMuE/9Jo3T0OSkdCx2Tnm0nxEK2e7N58egiDpzQfoRGtN7wBQbGTpPcwhwDyED0g5T
         yctsmGCtSMwlZYNc53Vps6XQM272AWscqYbS9sCIeWtQSBAjzkHmDyE8gE8YXlkYkKF9
         C0RgB8kaS9REMQhep6HpWTvgeyztBlxdse+Re92PIdEbHlp8KOq2A23LlosfCaQiwJ3T
         D9bVnRC2X5WVUhHTUEU9PlV8aL7js9nU2n0mPcOuH+MUlMv0+sezIHIwwn+xTl8vyrDB
         XgdNbxSUV0Rsfo1LMaHZSlBFKrIQpyP5bBRgqm1a+Z+dFCsiID46ukZ3gnBZjnoyPIw5
         AMaA==
X-Forwarded-Encrypted: i=1; AL+hErEC5tK2Jh5ts70AnQR+lw8NA/B/wliS47T4lokRbhVcALjOFYRtKGgvpdeuahNRAuMiS/bOeg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHx0mPyZNaU03WbaeN2Xlj3pBUUR13rKLTRmP9Cv7ui0vBlYAqE
	TDEVfea3VFxbmjPiUElSl8fvve26zBoJb4ONyhi1erTd5RFw4Y9MRP0SU2+zOh/mkWRHNQrsbQT
	T2dGuZVgYEyRJdhLcJYiHtg==
X-Received: from wrmo17.prod.google.com ([2002:adf:e811:0:b0:4b7:c1c5:a935])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:420d:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e048b6f5a1mr11716089f8f.12.1796925144381;
 Thu, 10 Dec 2026 09:52:24 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:01 +0000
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
Message-ID: <20261210175209.224169-2-vdonnefort@google.com>
Subject: [PATCH v4 1/9] memblock: Introduce MEMBLOCK_PTEMAP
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

Keeping PTE-level mappings is interesting for arm64 as it allows
mapping/unmapping pages from the kernel direct map without the risk of
splitting blocks which, under the break-before-make rule, may trigger
page-faults the kernel can't handle.

However, mapping the entire direct map at PTE-level is costly. So
instead, create a new memblock flag MEMBLOCK_PTEMAP to selectively apply
a PTE-level mapping.

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 include/linux/memblock.h |  9 +++++++++
 mm/memblock.c            | 39 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..67ef20a1c5e2 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -52,6 +52,7 @@ extern unsigned long long max_possible_pfn;
  * know is good to use. It is the only memory that allocations may happen from
  * in this phase.
  * @MEMBLOCK_RSRV_HUGETLB: memory is reserved for hugetlb pages
+ * @MEMBLOCK_PTEMAP: memory region to be mapped using PTE-level mapping
  */
 enum memblock_flags {
 	MEMBLOCK_NONE		= 0x0,	/* No special request */
@@ -63,6 +64,7 @@ enum memblock_flags {
 	MEMBLOCK_RSRV_KERN	= 0x20,	/* memory reserved for kernel use */
 	MEMBLOCK_KHO_NOPRSRV	= 0x40,	/* memory with no KHO preservations */
 	MEMBLOCK_RSRV_HUGETLB	= 0x80, /* memory reserved for hugetlb pages */
+	MEMBLOCK_PTEMAP		= 0x100,/* PTE-level mapping */
 };
 
 /**
@@ -160,6 +162,8 @@ int memblock_reserved_mark_noinit(phys_addr_t base, phys_addr_t size);
 int memblock_reserved_mark_kern(phys_addr_t base, phys_addr_t size);
 int memblock_mark_kho_noprsrv(phys_addr_t base, phys_addr_t size);
 int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size);
+int memblock_mark_ptemap(phys_addr_t base, phys_addr_t size);
+int memblock_clear_ptemap(phys_addr_t base, phys_addr_t size);
 
 void memblock_free(void *ptr, size_t size);
 
@@ -305,6 +309,11 @@ static inline bool memblock_is_kho_noprsrv(struct memblock_region *m)
 	return m->flags & MEMBLOCK_KHO_NOPRSRV;
 }
 
+static inline bool memblock_is_ptemap(struct memblock_region *m)
+{
+	return m->flags & MEMBLOCK_PTEMAP;
+}
+
 int memblock_search_pfn_nid(unsigned long pfn, unsigned long *start_pfn,
 			    unsigned long  *end_pfn);
 void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..b8b6e762917a 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1068,10 +1068,15 @@ static int __init_memblock memblock_setclr_flag(struct memblock_type *type,
 	for (i = start_rgn; i < end_rgn; i++) {
 		struct memblock_region *r = &type->regions[i];
 
-		if (set)
+		if (set) {
+			enum memblock_flags map_flags =
+				MEMBLOCK_NOMAP | MEMBLOCK_PTEMAP;
+
 			r->flags |= flag;
-		else
+			WARN_ON_ONCE((r->flags & map_flags) == map_flags);
+		} else {
 			r->flags &= ~flag;
+		}
 	}
 
 	memblock_merge_regions(type, start_rgn, end_rgn);
@@ -1221,6 +1226,35 @@ __init int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size)
 				    MEMBLOCK_KHO_NOPRSRV);
 }
 
+/**
+ * memblock_mark_ptemap - Mark a memory region with flag MEMBLOCK_PTEMAP.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * If supported by the architecture, such region is mapped using PTE-level
+ * mappings in the kernel direct map.
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_mark_ptemap(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 1,
+				    MEMBLOCK_PTEMAP);
+}
+
+/**
+ * memblock_clear_ptemap - Clear flag MEMBLOCK_PTEMAP for a specified region.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_clear_ptemap(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 0,
+				    MEMBLOCK_PTEMAP);
+}
+
 static bool should_skip_region(struct memblock_type *type,
 			       struct memblock_region *m,
 			       int nid, int flags)
@@ -2854,6 +2888,7 @@ static const char * const flagname[] = {
 	[ilog2(MEMBLOCK_RSRV_KERN)] = "RSV_KERN",
 	[ilog2(MEMBLOCK_KHO_NOPRSRV)] = "KHO_NOPRSRV",
 	[ilog2(MEMBLOCK_RSRV_HUGETLB)] = "RSV_HUGETLB",
+	[ilog2(MEMBLOCK_PTEMAP)] = "PTEMAP",
 };
 
 static int memblock_debug_show(struct seq_file *m, void *private)
-- 
2.56.1.987.g2ec0ab4260-goog

