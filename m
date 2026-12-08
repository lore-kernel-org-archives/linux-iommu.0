Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698269;
	b=dFQJUporZjNtKu/KO2sqWmo7rMK2+x+6DzMYvQByapiCsdAExH/vUhJ+uWYZ/ABDPQB4
	 P2zWGc7/uxI1ujTInFT8wSldUymdJaaqh6k/czccNtIe81htREe2w301ri6UWth3X7G3c
	 7aaIe9vSHiue6ks7xooltisRgrkO520OJM7igvS0J7mSN76tCdTVpuihAyRoGhp286kE9
	 5RXJg+ATzo9KWWVW2RXsEaGHT4nbqE/WyqD4X0e3Cv4bpWmqcMxeLBzOD93AAD5kbmkw1
	 3Jr2CxSoRJ6Pk6doe6kAEfZZ4cD7bEH35wyLBfUyGW6RNt7q5hUwB1WJh04w89hXYrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
	b=Gt6JD/xYG/EuyyCS67M/tENxZR4pzS2A7k2aGvvmYebM9OofOSH60NM+Mqr+1Tlre66t
	 yVXM/cQvxUKMng1yLxVcIaqQm4ThbyS5/xZqqpGpJWm4gu5jMQU0iHRZm17DCQvcfLu3F
	 PgJjvQMctemwWlnbu+ubj4+RKDmmDbHWhRegCSETHZXZSIJogZ87Rk9EMgrBzS8S7VEpg
	 FGamsKY22CIshby9L9Nng9lFzBzm0gehVyB/L1gKW54kkg1pcW0f3C54yE7kSWSpTRsIf
	 yS1pznBcgpaxACe0Z7kXFOkaBhsVMzaCqh2KQMTthsLWqzC6JW2k0apY0hsT+LpVo1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SliA11LS;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4367606A32F
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 02:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4367606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SliA11LS
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so689329a91.0
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 18:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698268; x=1797303068; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=SliA11LSZUnoj/5rgKie0iBp7ZkI8RsxCjjJXU5LrCeG+/GUnEgl7OhYJgUULmn9/9
         ulFpHc6AUryRvRnilgfFJqdjY3AYY7zldOJiHk/HtUbfpL1qV7iQbm6fMrHqXHv6a1xe
         rPKyHKkxhCit4I6ZUIwpvuDy2ap3NWP8MSzwXTHAjEAs2QSm4fKNQ8jrqbRsGVd/q215
         kEmhkIdU3AhTq/SdQptUrpJqvL+4R5ujUaxi1QhiHBk72fz9+53GSsB/oM5U2rLtfrdw
         paZITxlb7Y3l2cktcfNwPiKufXglTBWjuQFtcaobLgVIIHr9Io2sm0opBrJIgGM7Tpq8
         oPug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698268; x=1797303068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=f1AMYN5eZAFoaUeZtc54x8lwoke5ptlzMcJXYu6/Lam/3inlytVRu2xw1fRlOs50Zl
         maRa0Gh82B/axPxfYNNk4XJ4V8h0vHKiq0FQPWYKgKMToPHcdtnkZWu3tvTQU/923SJp
         MVVrL+vg0X9xY1s7ETPx0wSUey6Ec12iuQR4KHBqZ5aN4u0NmEHUdATqmEoK4EeRDhjy
         zTtlg1WzIe7eQjkcINJuFh/ShXEYBNSPNVsLtRp6kHsRiN6j45nPHn8yEC7jtumBljyj
         5joKeTNXqJmqyLhMc09pcV4qPwWbsUpbbGYzDW6J2FS2nXbCX08HAXHPxno2pJ+hoLM4
         n1Ig==
X-Forwarded-Encrypted: i=1; AL+hErEvEywNMgLYqQGVf+fEbKn3eECMZ+xDIZ9oWA6AZabUQDq70/DQf7aOxaobnklFCbkKHmn1Fw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlB9/zfa9GEDZXnS/yEr5lsUky7xVxrPvoL8/TpTQgfXUUbWQc
	sG6BGW/L61WRylg9ugtMOykAFSPUWjRCJ0w6G3ZwtxWs6bNzRMpaR2Cc
X-Gm-Gg: AZFdTZdxnqBJ5bzx7yIptxn11WyOKdaoHwi9UAl9I5SECOPShmIPu/1qNHUxA34W5Jk
	RJoU1wAWIzcpovrtYHQ3qc+OmoGWAIAOyryzKSnLC+RW+MyGoxoTILrE1BEdXonXkEaca6p/t26
	Lq8NOaHlegfkoTylO3nloHV9xv8hXL9FTBUE1PLetgOBz0u/+HzgFYVMmIoop98rhNSKJJu4zGf
	D4TET2zmYv2lFXyCW/o3MS5GuM1dQ0LoPJHLBlBq1oSYdQdwbIf+IwJ9RteLuYIFBBFUSq+wI3p
	6jFiGKTabE8bQDMV9EgwFxNzB3RBgxEVLAYas9NN1dDCB9+Q1xlie5SHLTqJktLflo5D9fEF3ov
	jAO62Bp7ZQ30JSnGsLgDFIv4SE9FZu9Jo7IEBLbIyGNNFZNhe3RjSSMQDwW1EOxWpPqY6VywoZe
	uiGxEF8phFz0fISQw/OCiwC21mkZgYY0cjkMqKzrUZU7/2klaI7PgZLAUeUUwgA0BWXuAmtYKTM
	k9lbkbL/klT8g6gjpE4uQKZtyi/op9zEgOm1bCjxFaankt7pwr/y1xQlcRQ9/cvE0gVeZm5fMka
	B/Us/Se9npNL64MpGYnqwydGb18wl9o5pgUlAal/Ow==
X-Received: by 2002:a17:90a:da83:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b5e054c1d3mr10564285a91.7.1796698268356;
        Mon, 07 Dec 2026 18:51:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:07 -0800 (PST)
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
Subject: [PATCH v11 6/8] of: reserved_mem: add dumpable flag to opt-in vmcore
Date: Tue,  8 Dec 2026 10:49:30 +0800
Message-ID: <20261208024932.2843062-7-chenwandun1@gmail.com>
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

Add a 'dumpable' flag to struct reserved_mem to decide whether a
reserved area should be included in the kdump vmcore. Non-dumpable
regions are later marked MEMBLOCK_NODUMP; the filtering itself happens
in memblock, keeping the arch kdump code independent of the DT API.

Most reserved regions are owned by devices and do not contain data
useful for kernel crash analysis, so dumpable default to false.
Reusable CMA regions are different: their pages are handed back to the
buddy allocator and may contain key data for crash analysis, so set
dumpable to true in rmem_cma_setup().

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 include/linux/of_reserved_mem.h | 1 +
 kernel/dma/contiguous.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/include/linux/of_reserved_mem.h b/include/linux/of_reserved_mem.h
index 7a940d1815b6..caac366bcb66 100644
--- a/include/linux/of_reserved_mem.h
+++ b/include/linux/of_reserved_mem.h
@@ -15,6 +15,7 @@ struct reserved_mem {
 	phys_addr_t			base;
 	phys_addr_t			size;
 	void				*priv;
+	bool				dumpable;
 };
 
 struct reserved_mem_ops {
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 865d7cd2f0e1..ff92dfb09649 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -555,6 +555,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 		dma_contiguous_default_area = cma;
 
 	rmem->priv = cma;
+	rmem->dumpable = true;
 
 	pr_info("Reserved memory: created CMA memory pool at %pa, size %ld MiB\n",
 		&rmem->base, (unsigned long)rmem->size / SZ_1M);
-- 
2.43.0

