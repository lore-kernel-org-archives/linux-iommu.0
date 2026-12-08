Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698257;
	b=ydBMNDcCuTBnWbI00OEPh4l3XOIGAIOOfGXod7BFtbeg/NBMlDyR1d0gvqk9FkFBOvQM
	 JyIEhHUS3c4pL+Rw8LvWENpB0Ho3OH48ziQ8ti8+NS8aqUpjtTY4eTs5AJ7ZVFwlwSPnj
	 tTH6+tJiYrt/7ORMZHWySp4+RI0KpBTVA3o49kwmWNTMNsb3Kau/V3qs206RYkslxOLVo
	 r1SxVJCqjozv1JTLLQWxYLYAseX+riYGfOfi6UwU9SJSpnYGmjedG6ZVJo0Jz4aluqAHa
	 2ktG7ncawI6np5H2YZJ3wfHJSDBJxNNy9Useq+7KE0n0jJ4qnrDwzlrqx+QI1NoLeQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
	b=4AlAPYDbAeTUwZ8QkEgo12XZmznO8wb4eZTdzcFGsmLls75tC+VlHBB/eAe8TtYZ2IvY
	 Cdbt3woEZUIJVw2zFiPCnNy5BH/pqPe40NSfFiWP1RjrgTQDpUvhkEbvjZy7R22CHix/V
	 OU4M10TO6P4EtmigKLb9zEivYhaAXbmmY6NgpTc0jcDuq/7eKiIexqghhV2y9H8z0CzD0
	 Rhs1jzsmM4SLBxuaMYx7zXqgBlSX3jRjUtjBC8S2Z0i0XUqJdLjZFM9FDYjQd5NbKQ0zn
	 liQyXyZ7fve1A2TXTAK6GnCpKg3NmEk+11aEmvZnh4y671aDoGNet1VZmR9zsWyLGug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQMP3ig9;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29557606A330
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 02:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29557606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQMP3ig9
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso875789a91.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 18:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698256; x=1797303056; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
        b=tQMP3ig9ksRXaPVOp7GrBloWdo/Cep42BfadJ6mFYRbvTmKri3I5qdAq4SQJMHFJ9Y
         J38DSORJI+00iUpwwHvyZZfM7Uu5o3rdjoWFxd87DH6572XixYMKo4Da2KqEaY0aHpW1
         JE44r66YNdtq/sYcUHmt+tpbaQnvG0OVbkcumDYisTu3nFsRJ9eefPruFWMymscuh1km
         m5j/Lux+BUPfWRRgsP7WtxZyco47SRAMD7CiKWIVIn+C7Pidg264FOyfO9YICPY5rYFH
         5sAY+nF9g9ZLYGpPEgnxO+BebbXHE0X7sGQtgTlKl9my3jXQYn0yIP0ZMJRfwAnZK+Wg
         o7dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698256; x=1797303056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
        b=zisMgfgy1ShHwn878W0+eWylGa1OlFrsOC2wT6dXchj5AmUp667DB7GjPWo3Cz/XVe
         6AldSjwIAWNiwVjFiyxN9d1Sdbf4fYYN1D8ULriLHnEP/rzd+wm9fFBFd3AJW6Axhyaq
         39Q+IEwrBM01/Eni/SgVu3VXQW7lxIcjo8j/9A/FgXmJ9wpLtcnxweDaCF6FBv9+eWfl
         ckcB8WIyh3GlPLTEI4JqdnXHu8BptJhSPF09AUeyWDfTNF/Br25F/R+U3ZGfo05EOw31
         yG25oTRc4dJ9Dw9p8SQy8LpUHLac1DHz49CkILtHwBqaVcalweR0IWADRpjuyX9ssMXv
         D8jA==
X-Forwarded-Encrypted: i=1; AL+hErGLEqfwiQGnxRTmCmBhO+amhnVmMazyKTT65OWstkkU7YC1jT6B4g2Y2Tu2LyFZx8rZMZMNLQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH3Na3DJ9uQS83Ek5k3XZOxN77Z5lB5xt8Xh33FvvadYS4n3zRu
	tKUm2qC3hDi9bZPAG++XrwUjALCt7pS0nC8N3ERMFMUwetyfh/DvrtkO
X-Gm-Gg: AZFdTZeASBGN4gIl81Tb7R3p81bE7/mNdSupvKQRQX8J7/QTk6vgGN18cvV/IpY9ZFY
	CoZYjjXzpYJeHBP7I6x7YCB2GeUFTmOgy1hyLLokccKaEMm3Pv7zNNmIsvzQrTpi0kcahG/gQFE
	E4mT6vUBFIvXkCgbipmsvJOmqK872pR9jnkEEc7GkkmmwKkxQGHSVcPLu8jHaVSHsB+wIrDvgqw
	BnfU3Ud1iccGHZBzLaovOwLcK7h+4NBvQouLMX8IZRy80NhhwGrRJrS7X3S7u3fm9lff6BD2gM1
	S409b4BIM9FRWVljtfw6eFyYOukqK+RPo+1EDT4asOw75L4lR5Xt3P7kNMSnMBDZqCo4pj23Akm
	JNmNB0hvG+AeGXUO2WXTcn8D0+PfXkrmN787TFH+QuOvA4gU/cxABaYCV/cJ9a1K3aVrxB7NCHD
	5Hcjad1bfs+Nm7SNKcT+tv/DXdsXnBG4UxP+8PDxfQGXFW9BrHjvvd3AkhRGlVZiQmt2QzO7dcz
	uWiv7FA0UZzuX4MoJUF9uwo8CuQTYDCIWr1pJBFVnz+cp2AOuN1jk1xhYaE4Hujzzz1MQozV5ah
	yxKz9fkcs8lJtH6o4RY1IJgmIY1Bbl3NtRiphgd8vOoDap+qYUwQNCJE2wtz3v3d
X-Received: by 2002:a17:90b:384e:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b5e054f0c4mr11985361a91.7.1796698255541;
        Mon, 07 Dec 2026 18:50:55 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:53 -0800 (PST)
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
Subject: [PATCH v11 5/8] memblock: introduce MEMBLOCK_NODUMP flag
Date: Tue,  8 Dec 2026 10:49:29 +0800
Message-ID: <20261208024932.2843062-6-chenwandun1@gmail.com>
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

Add MEMBLOCK_NODUMP to mark regions that should be excluded from
kdump vmcores.

The flag is meant for reserved memory that carries no data useful for
crash analysis. Reusable reserved regions such as CMA may hold useful
data, so these regions must not be marked MEMBLOCK_NODUMP. Subsequent
patches wire this up for /reserved-memory entries.

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/memblock.h |  9 +++++++++
 mm/memblock.c            | 16 ++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..67dbcfda6f49 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -52,6 +52,8 @@ extern unsigned long long max_possible_pfn;
  * know is good to use. It is the only memory that allocations may happen from
  * in this phase.
  * @MEMBLOCK_RSRV_HUGETLB: memory is reserved for hugetlb pages
+ * @MEMBLOCK_NODUMP: exclude from kdump vmcore. It carries no data useful
+ * for crash analysis (e.g. firmware carveouts).
  */
 enum memblock_flags {
 	MEMBLOCK_NONE		= 0x0,	/* No special request */
@@ -63,6 +65,7 @@ enum memblock_flags {
 	MEMBLOCK_RSRV_KERN	= 0x20,	/* memory reserved for kernel use */
 	MEMBLOCK_KHO_NOPRSRV	= 0x40,	/* memory with no KHO preservations */
 	MEMBLOCK_RSRV_HUGETLB	= 0x80, /* memory reserved for hugetlb pages */
+	MEMBLOCK_NODUMP		= 0x100,/* exclude from kdump vmcore */
 };
 
 /**
@@ -160,6 +163,7 @@ int memblock_reserved_mark_noinit(phys_addr_t base, phys_addr_t size);
 int memblock_reserved_mark_kern(phys_addr_t base, phys_addr_t size);
 int memblock_mark_kho_noprsrv(phys_addr_t base, phys_addr_t size);
 int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size);
+int memblock_mark_nodump(phys_addr_t base, phys_addr_t size);
 
 void memblock_free(void *ptr, size_t size);
 
@@ -305,6 +309,11 @@ static inline bool memblock_is_kho_noprsrv(struct memblock_region *m)
 	return m->flags & MEMBLOCK_KHO_NOPRSRV;
 }
 
+static inline bool memblock_is_nodump(struct memblock_region *m)
+{
+	return m->flags & MEMBLOCK_NODUMP;
+}
+
 int memblock_search_pfn_nid(unsigned long pfn, unsigned long *start_pfn,
 			    unsigned long  *end_pfn);
 void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
diff --git a/mm/memblock.c b/mm/memblock.c
index 0f466fcfc719..e3ee7f60ec97 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1221,6 +1221,21 @@ __init int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size)
 				    MEMBLOCK_KHO_NOPRSRV);
 }
 
+/**
+ * memblock_mark_nodump - Mark a memory region with flag MEMBLOCK_NODUMP.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * Mark the region as not to be included in crash dumps.
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_mark_nodump(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 1,
+				    MEMBLOCK_NODUMP);
+}
+
 static bool should_skip_region(struct memblock_type *type,
 			       struct memblock_region *m,
 			       int nid, int flags)
@@ -2864,6 +2879,7 @@ static const char * const flagname[] = {
 	[ilog2(MEMBLOCK_RSRV_KERN)] = "RSV_KERN",
 	[ilog2(MEMBLOCK_KHO_NOPRSRV)] = "KHO_NOPRSRV",
 	[ilog2(MEMBLOCK_RSRV_HUGETLB)] = "RSV_HUGETLB",
+	[ilog2(MEMBLOCK_NODUMP)] = "NODUMP",
 };
 
 static int memblock_debug_show(struct seq_file *m, void *private)
-- 
2.43.0

