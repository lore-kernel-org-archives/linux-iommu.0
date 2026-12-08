Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698242;
	b=LO2/bogWh9b8Ba7U83Nq1yKyVq8ne+dG0fRl0XpS5fpHvtPK6EtCvGpgRHqNsXYZ5jC+
	 1qdGLPDlgvyHa5aBEt5X3+cLWfZBkFYCUvZo4zQ4JTI+0etiewpSufsnYopBkRQAXDHNE
	 eK3mUJOnubyO8zAj5xCTpIKto8bU3L6SC/i76bxu9eSxms43fTlkHCeIyB/fLHqOn08Nd
	 Lx3ggajaFomM17bi5WLpHQtmynAy8xOmxYRSxdwhVGf8g0usAJNjJ3upJh50wgomalFqL
	 X7BB55aWV16gIlU4w1qHAIpYgrbBrW7wpvFlkCAJ5eO//eHaDn3qsuxnHTTIC1Dq14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
	b=aK/7uTwB6u86GfD0HoQbMpjsSe2kSlVRUGdxnfVSn1jRwkiRpCaPXiX0bRGoI7WkM5Mk
	 w5gMu7DKEAxT7qbnuhegb47VO1kTWjOYhAOd7Im9hcPHoJgxbmmr/dXUO+51Fg/tlf9Qy
	 eYf+2CkuwkqOa2Ic+sOUMsm6ZKKB4Ef80nC/hMCD77G9NQdbrzsUOiCv7fS8SYiVoDN2O
	 GKRyGGOAXBsNGpRtEJKaEn+knwr97Y5I/7sKmXdWkCT+T9rmfJdQA873qiEuaZpPt52FI
	 dmlwmdg/VxHmilavVsHRDOae/g9Cay7wnuaiPVlmODyOhcitM/9sRs+fIqa6sAoG0NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xt6D4Aj5;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819C6606A330
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 02:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819C6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xt6D4Aj5
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so647535a91.0
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 18:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698242; x=1797303042; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=xt6D4Aj5Bqz+zgk3S0B4q4h4dgs9EXzse+rUG5RSTS+8WfFz4/JA2nv5bBy3C+7xJl
         J3AlavWGZym7MugKDZ4aJ+Ay2SicREs2pZ/QSdEO8XG68OYURk9bavnMHfMSHyjD+FxX
         uBHXGGZQ4xd8m4ncAgqQAkRRKQJ0IPfMS9ICotV5hnqAjsIsDrLp3cDS//ErdZk9ZmCM
         4zs1OyiUc97gs55agShzyivG2oS9gXZF8wX2Fp9JMHWtq8we7uHm7YrCqGlIeiO7azVZ
         jGAlUR2aKaR45ZE0VRMh6qNxJbj6DGTmuyMS/o1DwecBcnmHLMHkeqlBdMMnwmcO+i5/
         xAUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698242; x=1797303042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=e6/s0FZokm7L/8j+umYS6nqRlAn8Z1yccqHIiB+MwQjN7s5lHZXYgdu+p6fVQm9JWu
         zlz1sTopFDbgThnj63wigOGmde0xLgg518az/YhpQJxxad/tdR5b41DpFi+DBVEkr8Um
         8k3/ln7Kz+R+k1ZuBoeO36dC6grOijY/RnZNXFdZbNKiK9PrNerdKlBiT/cO1pYFCzSd
         38ud0cZ2HIDSOEBtPy6OQ3CEBumUjJfSc6S5eGL/z6lTh5ERCTUQthJn8MePLH6SarbD
         2hxQoNLndHNhqXS03yja6AOXuFZWlTYze9OWXRQQAhF4RGOaxo7+/k7edu6AB+NDZXw+
         lung==
X-Forwarded-Encrypted: i=1; AL+hErGGukde2ihn6BIfJZ7U+3exOcu+qLHfu40VRuCLJtJcDetkc8t5ncnO32f/8hQjJC/MlJCSSQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKezX2KH79Y1OIzlIPu+NvfNJUWpzBuEWzn00NZlOS/XSr9GSo
	2sa5ULsk76sj0BlrRoZMG2czkYhbP+p3PSz3C64UwIwghBF6EAM8U7Fh
X-Gm-Gg: AZFdTZe/djai84Z65Glu+MM1BAaMgRfKO7bAESHGTwM63VRNyOQyxW8LV7hidu+GLHZ
	dm8bdn/wWYtF3oL46jjYz99zo6CGAcE8iPecxRZXlAsZ7qaMj4QLTXe7pjCMDqJQFCZuRYstvr1
	L0voB0DCPL9tSwIY6szKlg+XYRbvcGMsEd4o3eXx+YI7DlongfMrshlCqFxkPhhWjRnzSu9DVkS
	bdmI4SXrUyLle9CTK/T2dQgNb5fUzBvD3OL1iMr9gwQB8cdtMjpk680GrJwovbpIh3h+cOb/Mlk
	Ax9F6I3biw3G/o3lpdjirhCjteUo0Ll6uodwBmXqRi4g53+aB3c9ox6tRvhznrYqc4tVBXvgwJZ
	6DlBpTKcrwvoQdoNO8pZGHdnYaFJ1Fcg0mVuM6yYN8R47xrQBv/rVzOVBg2HVjqjiEkPuclnqO6
	YC5dodZjGi5eXAwX8fw8wa2XY+ny6pMBGPuKFk47BXmFWGFORjN1Vfq859Rt4M1Y5EY8exAq02/
	Fz6xgR1c/of5rUqXX4ZPNoQIZm7OBgp3tDZTqy0UB+M2H6RcZYkwGpTsHsfpXNKHMTkl6C7qAwh
	8+9EpspTdrc/oES+ridHck9o7haTT0UvZBZ0vlp/Fg==
X-Received: by 2002:a17:90b:4c86:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b5e066eeb5mr11000903a91.37.1796698241732;
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 4/8] crash_core: replace for_each_mem_range() with for_each_mem_region()
Date: Tue,  8 Dec 2026 10:49:28 +0800
Message-ID: <20261208024932.2843062-5-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

for_each_mem_range() skips MEMBLOCK_NOMAP regions implicitly. Switch the
weak defaults to for_each_mem_region(), which exposes struct
memblock_region and per-region flags, and filter NOMAP regions explicitly
via the new crash_should_skip_region() helper. This prepares for a
subsequent patch to extend the skip filter.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 kernel/crash_core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 43c0bb0ddc8f..394a0bbcd01e 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,25 +283,34 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+/* Exclude NOMAP regions from the vmcore. */
+static bool crash_should_skip_region(struct memblock_region *reg)
+{
+	return memblock_is_nomap(reg);
+}
+
 unsigned int __weak arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end)
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
 		nr_ranges++;
+	}
 	return nr_ranges;
 }
 
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
+		cmem->ranges[cmem->nr_ranges].start = reg->base;
+		cmem->ranges[cmem->nr_ranges].end = reg->base + reg->size - 1;
 		cmem->nr_ranges++;
 	}
 	return 0;
-- 
2.43.0

