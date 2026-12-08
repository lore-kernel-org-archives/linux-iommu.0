Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698282;
	b=eTMlYCRaUoRL8fst/55PTLR+qhPRmx4Q4QTFFdBFwrXp/y/00eGa5w0RLY+t+jNuwrYX
	 hEV2+zuprta8TPdXjnauvnrt1FJiOrPsLSpcRA2DDVwUvl85F9XXZeSEuaETuTUhwx+0K
	 vRTI1ItfZPdlvPeFdhnld69tYME+xXyIauqrAyJfZWr99Zw8no/RdvkYqjtRUs7JGVK6T
	 Y7tBDaie86gHDQVl7GFKZkwPMnVn40tmHKzKMH6Gh4ZgBRq9JHGweUPfIrtlMCbToneND
	 +w+UJJtiVRDQdheFSHgQt/4WnqDaTzfY6dQ2TgJ+ArjWUuXAPuGAl/xrBB4236Iklkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
	b=kODiiHZinvYEQtaoyuaEoWVOadZv5jEBqd31exaNw5rFSlvj3TaVHyxvf7TuX7aN6+sZ
	 38rCRWYyqxAIQver9wIjjEAIp99HlZqONG8obiflER872aKBTx40mNBlHpPNAhDJxbVRj
	 RZ0ZkKoZmgfMEiE7JDQZEEXrZsRI640F5mlqm/KuvLJ+RPQ5YC9bQF+S/jjssLCbm+CU/
	 rYLRa0/0h6FCkYeamSxrfff/M+CMtN7CRhiOv+IfKJcbbBXVqK44jHIDBJlYlz0mEuNM8
	 ua6zSjN20Bp59MGwye2yY9V6q4V598n0aEksyVkNEtfKkLHbS/NHAJuBTFSVB7hvUSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+paGVXH;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694CA606A32D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 02:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 694CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+paGVXH
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so647614a91.0
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 18:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698281; x=1797303081; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
        b=h+paGVXH1edj+KpCV4x5gnSJiqTUmCE8023ZRX2vsZB/4iQnYDMzItqWemKrkaSDzc
         pX7b7qTe810Z8ZgnjVBXufaHkk23mLe7RlTpjEjOQoQuItNqPMcpBpFEkduK4ikHDQqD
         1P0q/EG7+FrpxTdB4CWb5gwTihk0Nvtt0aRao545E2vNw4434Kt+vCvfH6oCfiEWSdDf
         w+GYuzUo1HDWx5j1brL6mDLkDBCwz2dfvY4kmXrWk6VPRJ2Wqkqlh5YnycoeB5BrYkIA
         MVaqWBhyYxvbnRHKtw3smgDcp8Zork7/O+nROVHcGycwOxD9QusJFBhKaR1ICkS4XLFk
         OIPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698281; x=1797303081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
        b=Pj5vH4Hj424FVH92G1cJu/gGzJn0+pFZXiOWqsEtxF3bnhR4/mN31HZiwDPYfALZAU
         c7x/eYjZDiInpqNtzArToQzTOa6y0hViyru9pVQ16whGFF77kPELKVX3/+zD9Zg62gtJ
         3yYQjkWBnF1YTDLJ6mUXN6HuX9/yvn8GbAvizJkfcnxrgGtClCWZYe8WEx+ugEbXrd0/
         W/zuHua8p7icIlDN1mpT3NiI9FkGhcOoG6h9ZDChwZ9BGWAKsKyt2q5P8k4oejN8qT0t
         ksRE2rdT2r2Mvwg3pTa5wtW6+qFTtAOY0yJ0RnDqpq0nn0+jCmRSbDuF+eyr5QjW08o9
         KIYA==
X-Forwarded-Encrypted: i=1; AL+hErGheEQanm+7uEt7S8UcJpqUKC4RdB/YCG9WbnAL1PdjB7mhDrUMM+8WLgqy58fG6tyPOwK+8g==@lists.linux.dev
X-Gm-Message-State: AB4q+uG0QlxQpS9210yof+u51FqLuzG11PMzPQXcyM5+RN7torJBYugS
	1wR0fx1yQkcciHze9s104sOZWSHpeQhBXgsyQISegf466/7iPMtKnbIY
X-Gm-Gg: AZFdTZfOYgvtiNui5g/j0ONNgyIZL9eddL/zfUvYkcPXXdzafVUfyI0l6r2crIm7aKu
	6NpZpO33CcmCA8fVEycUpK4bZjy2rffy/ouNxN+/qC3tccWBbYiHqEC2ZFzYqKDHFo6gCLcOLfK
	iprzg940BxtIWUANGBHg8FdzWHMOh2/ZSdCkM8f1nxz3od1MKltsF5sgmV2ptNe+RfzM4M7Nzk1
	cyJ4ngtzRz9Yys+6Hj2IEceTDCI1b/hv73YbgdXkOkdzB6Veu0LDidMu87xS7ow7kxiSYFRUpiJ
	VbEzgJ25mj2h0syTDnFNFvc3qdzHYpX+TBNT+WslBa/UmI+NmCx/PpO1eA7jCJNcIshHgnO019p
	kgTuir/LJKnuFWm4pS6WXrshwZYwtrQilWSY9hh//af9W4Kaqs8r0DRGNk7AFabJmfhxZE34mFj
	13JXrqPcsmY/fNQbUzKZ2X/ZumkCggxGB/ijGVjKyiS4B0luMLzYg04jvOPLD4PNHCQMmETHU95
	ufZLv80NZzRA0N23Jy+Wn+WdUVTHoT5f0uqtvgsyKunD5AS00Z48+funVPAbuqwz0iJVxk7FNe0
	Si/rWyCmvTDsKuNlxv3C8BSu3+jFl3hvOIYCe9A+4Q==
X-Received: by 2002:a17:90b:578e:b0:3a0:516d:9f88 with SMTP id 98e67ed59e1d1-3b5e064cb37mr10708366a91.26.1796698280785;
        Mon, 07 Dec 2026 18:51:20 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:20 -0800 (PST)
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
Subject: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP
Date: Tue,  8 Dec 2026 10:49:31 +0800
Message-ID: <20261208024932.2843062-8-chenwandun1@gmail.com>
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

Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
kdump can omit them from the vmcore.

The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
ELF headers do not pay the cost of splitting memblock.memory entries
at NODUMP boundaries.

Mark the regions from an early initcall, after iomem resource
registration, KASAN initialization, and arm64 pKVM setup have
completed. This addresses the boot-time issues reported in [1].

The main reason to use early_initcall() instead of any other initcalls
is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
as early as possible in the initcall sequence.

Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
index a5cd8c2fffc3..4c1ae270814e 100644
--- a/drivers/of/of_reserved_mem.c
+++ b/drivers/of/of_reserved_mem.c
@@ -610,6 +610,35 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
 	reserved_mem_count++;
 }
 
+static int __init fdt_mark_reserve_mem_nodump(void)
+{
+	struct reserved_mem *rmem;
+	int i;
+
+	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
+		return 0;
+
+	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
+		return 0;
+
+	if (reserved_mem_reserve_failed)
+		return 0;
+
+	for (i = 0; i < reserved_mem_count; i++) {
+		rmem = &reserved_mem[i];
+		if (!rmem->size || rmem->dumpable)
+			continue;
+
+		if (PFN_UP(rmem->base) >= PFN_DOWN(rmem->base + rmem->size))
+			continue;
+
+		memblock_mark_nodump(rmem->base, rmem->size);
+	}
+
+	return 0;
+}
+early_initcall(fdt_mark_reserve_mem_nodump);
+
 struct rmem_assigned_device {
 	struct device *dev;
 	struct reserved_mem *rmem;
-- 
2.43.0

