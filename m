Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047688;
	b=NQJo8iYdBERfC3ABDwDAJ6FTlMzgKiZ+p0Nrw4Emb/r92+yPoflEc5tteUZiA6ETOl21
	 MvM/EKucS6iJfpkPoaMUlRUUYy4JGFrNen+RFIiZpbsrkz8Ipntf/w3LabJE9xB6ERKtt
	 utRcbs6C0tR4TOug9tvTLrweIsnRcB0+hJk1yqC9A6vlivyiMWRwu8IF5wpYS5entJdQm
	 SrUM8PFSjpUPPHiIGa5TtT2gwLwixxwnhzjXdUVfqg8jzwBIGts5NQ5eRcXs3DEoCwYlu
	 MF4YqE51O0gEZuuOHxRH4bjoWVsBAttUA11uAzljB7L6t4OUcUXnOQRrwC5st32ybEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
	b=q8bMg8xDEQ4LwJRDeyzrVy1OT/ZILgNQegnHJWOyiXZZRkxzKIfXgHPGGyOnkCQ7iGqQ
	 jOJHOO3AHScn2Ry6I1zMolx0UBmiBncs9+2xJV8g3bO5UbN6pbCLh3+fFrPVSRom65ir7
	 VqSl1nZ3sXP/dFZVjBoL2IIPU+H76AthLsiyWxxHnry/YcrjPf6DQOTw2QNC0utOFrKUO
	 ZZILVddWsjdVSb8FOFcHULMhEPoxsxaGSO1TqxbTRbMMd4HIg4jjHBNHNHf+Ip6vSRp6g
	 HVcfi6i15bqM2Her89kwjXRVQcL6PS9rNAInOZgUnVj/DqG+ZS4/v/bfUmAOSqPRm5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdDaPF4L;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586EB606A31A
	for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 03:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdDaPF4L
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f052ae3c86so9500055ad.1
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 19:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047687; x=1797652487; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
        b=PdDaPF4LIyGO8IbNbaE/InZzhe2BSTX1ojlH0uekw/kWCwC9iY3vPM6yOIBxQZBhAr
         6v01SEm61hHepT8Ofy8EVqWyuTd0vOXEFQnON1woc2l6ueKEPxQ2D/Xyh/JrSaAQeLhJ
         HhCPrIrKOYZOicmBE9EQU+lO3XLkkcxTnu/2oyOFKrtFkKPxTtlEvpGznOf5MroVLP+6
         fV3hXZuRa4LqhP49dhDcHLFcUymOzsoEbLOnU/3zIoHEn0+yi7C6/SUf6gzAVjhy2Hh+
         nH3sxYrJCSPlZzpCsxUI+mUeYF9Akv+QoGBk1463EpigCcZzMJ0KGgbIVacKC7iKh/NR
         /H/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047687; x=1797652487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
        b=X+Q2mPBmEYdmTQxzDSdOq8VWbmcuhPJik5xYCH6bkyHdm88xzt69HEK6thfDct/5Xr
         YeGISd1CwNq3FETwtBYbGyLUAQ/PN8nERXPnMJp9KClXDO7U/e6r8GDhSwq5lLSwK38s
         TbxaXH8wfAlzheaihxu/UCPyDUIvmBsfzXtv8VRonYdD28aGzhsLyfcEGmiMPEXYqSq1
         FQy+9Pf0VLnMiT4TMIturI2kPP/JL+WDdsfuqgu8kZO3YyjsLK1+pfFpOTVe2RAYwpoI
         9KiAsoErqXkH6dG7lO0p8IPT4ttbDjvgaMI+iWZEmHRKojzyCQI29+ettssWzn1N3pdu
         kiAw==
X-Forwarded-Encrypted: i=1; AL+hErFeZHVds/axvqFBnjE+TqsgkztNUa61yvDdkURC/PV1fi285QHWp/MXd5OQtrs+IUNaeXjs+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uH2kdxJLoQC3bSnsXXfN8eWlUFcRhnH7ETRSb3rV/KLICS4I/ox
	KrapDZ7U1NjAmX8GlPpcyRn2WEcHqnQoCu+Cvv7po7XFXpfHb1N/193Y
X-Gm-Gg: AZFdTZcknmB1P4VouTU/Celc0R7RZYMnDVaGzGw3wDQL7Pcme7mCzfJK4uxyBXZnuwz
	waTVn5EXUxBCJ6m+yBU1OJk89KWMh2mRr3SCsENaj+JJOhIrXF/1rGXPRLxJq2tTr3Goj2Z4GQO
	voOQ2EH1wrXMXzjtwu4zlfWRUo/Ty2dRhMNT2a2WTHtv1gcd9uDhFCQ6qch3oOXOvqUVxM8vgsQ
	s8QdthsznPX9cZBkX9/G7tztPpfRa0mr7xXLty+wseOLsGbttwsYxo26SJ0KD2qB8LuZAFwfXTB
	Tcm7PrQPvYMCNkelrwxsWCSfQzUIr4dpUQDuS4ou6ygqwVS2IlgS1tE35pmRcreubmh9HnJNlVh
	S005YFbv9c8Psuyq16QAODR7un/QTtECiusNudiAUICZiH/+Ca0qklHowdF2NZk933LDx4kb0vH
	U3Ymh04BoFHqNcY/aEVoTwG/9KFYpZid/7wk8Kg0LbV4hc6P1teeV3BkFhANpjM9l8SW4hPQ7Nu
	P3LsFJ6NY+KR/z+lj3O7vlQoEJ8w4pGhH1/RJANh8iatvrd6zudRNiSMk9TJs9cL8ANC7E3Ym0c
	/PEAl8rbxlXbYEs7ZMCSsSS9tuZIA4zgU9mhtogN3OI=
X-Received: by 2002:a17:902:7890:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f47b7e94famr32008735ad.13.1797047686778;
        Fri, 11 Dec 2026 19:54:46 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm30209655ad.12.2026.12.11.19.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:54:46 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Joerg Roedel <jroedel@suse.de>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/exynos: Unmap freed LV2 tables in lv1set_section()
Date: Sat, 12 Dec 2026 12:54:35 +0900
Message-ID: <20261212035442.4048322-1-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

alloc_lv2entry() maps newly allocated LV2 tables with
dma_map_single(), and exynos_iommu_domain_free() unmaps them before
freeing the memory.

However, lv1set_section() can free an empty LV2 table when replacing it
with a 1 MiB section mapping, but does so without first calling
dma_unmap_single(). This leaves a stale DMA mapping behind.

The freed memory can later be reused for another LV2 table and mapped
again, resulting in duplicate DMA mapping state for the same address.
With CONFIG_DMA_API_DEBUG enabled, this shows up as warnings such as:

  device driver tries to sync DMA memory it has not allocated

On Exynos5422 this warning was repeatedly observed during GSC buffer
allocation tests. Tracing showed that the same LV2 table memory was
mapped, freed without unmapping in lv1set_section(), and then reused
for a different IOVA.

The current ARM dma-direct implementation does not perform cache
maintenance for DMA_TO_DEVICE unmaps, so no functional corruption was
observed. However, the missing dma_unmap_single() violates DMA API
lifetime rules and leaks DMA mapping state.

In GSC conversion tests, the warning count dropped from 240 to 0 after
adding the missing unmap. A debug kernel with DMA_API_DEBUG enabled
reported no DMA API errors, and the same test workload also completed
successfully on a production-configuration kernel.

Fix this by unmapping the LV2 table before freeing it.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5e3435eb7e1d ("iommu/exynos: Remove ARM-specific cache flush interface")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/iommu/exynos-iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 0bca3662fdc2..0d2e2a7986bb 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -1182,6 +1182,8 @@ static int lv1set_section(struct exynos_iommu_domain *domain,
 			return -EADDRINUSE;
 		}
 
+		dma_unmap_single(dma_dev, lv2table_base(sent), LV2TABLE_SIZE,
+				 DMA_TO_DEVICE);
 		kmem_cache_free(lv2table_kmem_cache, page_entry(sent, 0));
 		*pgcnt = 0;
 	}
-- 
2.47.3

