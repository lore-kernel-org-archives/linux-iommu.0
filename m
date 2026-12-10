Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925151;
	b=npfhce5eTXPJ9555cLnatY8d24lUWmH9DfzbP6EP97NYHDTOHEI/WCXNLMMB6sN6MSbk
	 nCP19KdFEZSVTskdLnkm3i7CFZE+NA9ARMDMUYqqCLCXtIoepyj5lJWkTKGXIy4ARjodM
	 8usgkztwaut5uJnu9w2/wPRn+6ZD7tdj71o+nzLVHYum72qyl7BxFw2gXq5Ch1JlyOG3W
	 u4vdqE1+AWwTg2B5rqsiACAXM+/cW8FxVsFwNsKqS4pwIjgePYhpAihv8Gb7rINzIGDjQ
	 393Zx14U6wR4tDEpY2RHD890gKgWkULchbI9ynR7BVtFZWa5gPlsUqP+WzT3i8IC1HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
	b=Z+/yX3Xfkc6jqHWhXwBQNiDICHD+AWLjtyPQqNUBih1U7DbvmZpR5hn6T4viUMJ8tyat
	 nagALRWH9SdFseTxjiKvkuGnybH4WsgZnyBcYZ17McERBbFERuuIxjqxqCRCqZjEpZiAi
	 VQzcRY4/ohLlR4nIEsmpM5lJm08XI2flae+Rlc3LpKqW19WBcsSG70oP9pI5KLNtOm4uh
	 jSYIdYUjhRfywTw4DpospuihmyTLEDVCySdfyYwlptQ8RtAn29cTxOnJonxDRi2yG3tKl
	 etkONh9CP2NYwo4vmam44NMGlAxXKX/mGkYL9NecjnGBEYcsmsjOEkgvluS3lx41nXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ojcq7LKP;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E3760A2605
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 17:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E3760A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ojcq7LKP
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc1e8d04b0so359765e9.3
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 09:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925149; x=1797529949; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
        b=ojcq7LKPNHtbU64IbNOkKF/NfCXIGWUAhsDJGMZ/TLh88Ludh18LuvWOL8gAg2DqG+
         TAJFxgVeageuqmGg/6XrXk2Mg1z4pDRteJCm7+w0l+PsZtySCjwObiiNy8Ycl0zHOI9s
         WiwlKoIlx1nSLybw4HpsRdUk60eHv91HYAVaQcRPqR+E/lHgUaNNFjw+CSl3HwhdzrEb
         OyYJjdAiLeS3GH2inXbo1TrUu1A3euOeB+d4o1kqWfo6hHUQlD7fHnPspyh44Y/k+TTI
         lF9FRWCJ2OfNq2iL0nWCN0/+w4qoN5rYq6HG4GDQV9iskBhp+SlhO+OVaSnyFSWaGbFI
         tshQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925149; x=1797529949;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
        b=gw4Nhuqe1aact/15Z4Zjl2KN+Dzs/E7GU1G968MIINNmMGO5fevP2ZbfwhyjBW3U/B
         k+OB/zmQ35GBuhf7e2sykYb0wSn/+AUiWmzKo4tLyshBjN69FlAXk6s9IOikav0jkNlX
         fSJsZYC0BA/rz8NJn+hgRoAXv6ykUERpzg0A06ycBMLHpF50QrMscJ+ZVdjJvHXESrAr
         cgEyFWzH1KswRjPLZRjNvg1hl+MbQoNnU/uPIP12sO3h1OC1YlxQ6GbMm8YnZvAR+8jt
         +MOnCdzvOhGKkYM//x6kY/bZbW0yFnqIsEH2nqXKoR0UYRZxEnzaJoMCnrfvhQGt8EpY
         xikQ==
X-Forwarded-Encrypted: i=1; AL+hErG1lNnqMeUHfEEiKrtKQNcPOZWRc754pf0qjv1xnyFh8YXXKSW9R6PZSxZmXPN8kgzdjbFgzw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/4JHmNnEc0GbayfIsRjn+vs/Sh20ScJEIE9w5DZpCZRD8UfdXZ
	PpnWi0WEGC20HqGkO44VpkJZduRlkAxwakfXTuFnmROGew4vSo6r3WjlMcbnuilv4032YQajwkf
	eS+I9sNsASz7xVDRctosweQ==
X-Received: from wmbh14.prod.google.com ([2002:a05:600c:a10e:b0:4bc:20fd:176e])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a210:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bc27a54411mr933745e9.35.1796925149066;
 Thu, 10 Dec 2026 09:52:29 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:06 +0000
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
Message-ID: <20261210175209.224169-7-vdonnefort@google.com>
Subject: [PATCH v4 6/9] arm64: Introduce direct_map_is_ptemap()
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

Regions marked with MEMBLOCK_PTEMAP are mapped at page granularity so
their direct mapping can be modified without splitting blocks at
runtime. Introduce direct_map_is_ptemap(), which walks the kernel page
tables during init to verify that every page in a range is backed by a
present non-contiguous PTE.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/include/asm/set_memory.h |  4 ++
 arch/arm64/mm/pageattr.c            | 65 +++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/arch/arm64/include/asm/set_memory.h b/arch/arm64/include/asm/set_memory.h
index 0091ba12200e..a8200f9d05c3 100644
--- a/arch/arm64/include/asm/set_memory.h
+++ b/arch/arm64/include/asm/set_memory.h
@@ -3,12 +3,16 @@
 #ifndef _ASM_ARM64_SET_MEMORY_H
 #define _ASM_ARM64_SET_MEMORY_H
 
+#include <linux/init.h>
+
 #include <asm/mem_encrypt.h>
 #include <asm-generic/set_memory.h>
 
 bool can_set_direct_map(void);
 #define can_set_direct_map can_set_direct_map
 
+bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages);
+
 int set_memory_valid(unsigned long addr, int numpages, int enable);
 
 int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages);
diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index de7bf95003ea..7e476caafd5e 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -102,6 +102,71 @@ bool can_set_direct_map(void)
 		arm64_kfence_can_set_direct_map() || is_realm_world();
 }
 
+static int __init direct_map_is_ptemap_pud_entry(pud_t *pud, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	if (pud_leaf(pudp_get(pud)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pmd_entry(pmd_t *pmd, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	if (pmd_leaf(pmdp_get(pmd)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pte_entry(pte_t *pte, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	pte_t val = __ptep_get(pte);
+
+	if (!pte_present(val) || pte_cont(val))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pte_hole(unsigned long addr,
+						unsigned long next, int depth,
+						struct mm_walk *walk)
+{
+	return -EINVAL;
+}
+
+static const struct mm_walk_ops direct_map_is_ptemap_ops __initconst = {
+	.pud_entry	= direct_map_is_ptemap_pud_entry,
+	.pmd_entry	= direct_map_is_ptemap_pmd_entry,
+	.pte_entry	= direct_map_is_ptemap_pte_entry,
+	.pte_hole	= direct_map_is_ptemap_pte_hole,
+};
+
+bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages)
+{
+	unsigned long addr, end;
+
+	if (!pfn_valid(page_to_pfn(page)) || !numpages)
+		return false;
+
+	addr = (unsigned long)page_address(page);
+	end = addr + PAGE_SIZE * numpages;
+
+	/*
+	 * Called during boot before runtime linear-map splitting, so it is
+	 * safe to walk the page-table lockless.
+	 */
+	return !walk_kernel_page_table_range_lockless(addr, end,
+						      &direct_map_is_ptemap_ops,
+						      NULL, NULL);
+}
+
 static int update_range_prot(unsigned long start, unsigned long size,
 			     pgprot_t set_mask, pgprot_t clear_mask)
 {
-- 
2.56.1.987.g2ec0ab4260-goog

