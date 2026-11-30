Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057249;
	b=QDUy46PK56X5EgT4FiA0NJrjWZKaalCYYn8L5ElD2jxPpNXlK71ZZ4mtwdrtbycAzq+u
	 poRcA8bnLlOalKcRvmHBFVjJ7/BD7+ovv/v8st7sBOX+yUlkuwvrM+s9sTj3YdsGpuX0A
	 c9gpVGdHviaYdrRuBoGCZFu0ccnqulrNBgGrZLUJvmeSfwxqzzCkGPyGszwHqUXjPI2So
	 Uylz0ccCa315+SF0nrqlLitzisxHEbpri6sbmP0Nx2OhyvOIxcICu2zlv4Vg+S3lhgWKG
	 v5T9h6OeSg/VtRntshv1IqS8jRksVmCXqf5CJLXIJlBz7AHKltootGjEyOm2Y2hp+OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aCO+bJmr8j0UEAL0LkY9dP5BwV3nX4wHMPiE/H5tDkM=;
	b=IjWIPav7J3CIdVpif67t+e3MI+02eYl2HiJ2PN140u12BcSrf55GrbopAGF4JxEGTJEx
	 cpfPSzEzfOFjZDH0UH/9EgV5TSPFv+1XFf9iIy6GMh5Mh+DwS78C2HUq8UBt2Lzce+gzJ
	 KO9blgsIc+R+blJhDTqwui/KvxU4wrBXy0C1HcTTkAk41PTVK3pj7vWtNlLAWES7c87DI
	 7L9pvjB3EMBTfJXiLA4QrqNmaPQIf/4u6ua+N/C3btIYbVkAelJsYH9yF7o0PQ1WF1/Dp
	 hHxV+vR5/j2YA2pDx438GoEP8CrXBUJh9/79LSipZD8eZVQ3TOg+wuGX+vxzoT60bqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E0j00oYq;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F629606A33F
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 16:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F629606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E0j00oYq
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c505ee61160so1000622466b.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 08:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796057248; x=1796662048; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCO+bJmr8j0UEAL0LkY9dP5BwV3nX4wHMPiE/H5tDkM=;
        b=E0j00oYqOtfEW4XCI+IAODopmkXc7aomJF9TRTLzQZZjK5Pui5IDYXjr21/8HpGIQU
         7XifeFYKhJ3r+AEdq1RbvdGUUUxA1RQG/r6ssGpc4nLtAcvph4ya+F/UWqEPMcyldIa8
         FGklT0py/bBddbMAVMbcXj877XUNd7Dsr49YoSrlmpO9ekvBU+SQ7nGaKd1VHoABTCgJ
         CSbEUL0pVQJmGN7m1Aq8gAeNZr9N41kiGc2wSo0CEVQ1Nd5I5mAB/ifffthZH4qp9YSs
         1LZoRqE5NGOAZG1vMUa/w8ugmyi4P8l75Nl7fDsMhtLlUpl4LiiXkvJRtac3XpDcuFrY
         eBnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057248; x=1796662048;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aCO+bJmr8j0UEAL0LkY9dP5BwV3nX4wHMPiE/H5tDkM=;
        b=N/G2lBEEc/C52l2owwPOkkwh5smVeE/l7iyzbHmDZ8U8WYiRO7grrA+xe0jSteHn9O
         xkRO3jKjLuxzfwevy3QaE0DXkQNgXhwHwFLpgmm8G2uBy7B0cFMCYnmylesXQkjjnpu5
         91V7xArOnGaelvkUQOSvyyoQzeOBxBWTUA98/Qu4VqoqmuxkCFc5feGyii86N7EvKWAm
         iarKFTUTgiVSi7tybZvQ/bXheGRZBMS/qzwSTfonXPpt0Mt8Y1NigjPKQfi4a9nHvMyb
         Hf5NGrVBZqphZ34BgqC0jIFIhMl5idycPlc3R4ccA3truWqOPUZ+VSkLob59YhGrV6Ak
         pF/g==
X-Gm-Message-State: APuU4Z+7+WirHbV5yzFEvE8bRZkRbSRib9OxF00ZbOnHCRHmtqrQps6y
	s9o9Sa2f/aXfuruIF5oO5n6GVVbXst1euMmpP7EHnIv7Lvc8djJNh/0pRIYqk6ZimlRTWfnYWZO
	bWA3NMQ+NJS+oA5j+QqcNG89BDNe6e1V94i7vtJO0PodQu0Mga/ysk6NkHUUpwH5DymACR+31fI
	nagFCcDuXcU2JkDC86uFGfVG/PMLlIKEfBj/mLGSWfiTTv5A==
X-Received: from ejry3.prod.google.com ([2002:a17:906:68c3:b0:c2e:6db9:ce02])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:9283:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c51b3bf1f93mr1381977366b.39.1796057247587;
 Mon, 30 Nov 2026 08:47:27 -0800 (PST)
Date: Mon, 30 Nov 2026 16:46:28 +0000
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
Message-ID: <20261130164628.3170884-3-smostafa@google.com>
Subject: [PATCH 2/2] iommu: debug-pagealloc: Fix mappings starting at phys 0
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

__iommu_debug_map() warns and counts nothing when phys is 0, but unmap
only skips the page that iommu_iova_to_phys() reports as 0 and
decrements the others,
Unmapping a multi-page mapping that starts at physical address 0
therefore underflows every other page.

Physical address 0 is a valid target. Drop the warning and skip only
that page, as unmap does.

Fixes: 7e84593795b3 ("iommu: debug-pagealloc: Track IOMMU pages")
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/iommu/iommu-debug-pagealloc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/iommu-debug-pagealloc.c b/drivers/iommu/iommu-debug-pagealloc.c
index fb6e06d42102..24397eecd6cc 100644
--- a/drivers/iommu/iommu-debug-pagealloc.c
+++ b/drivers/iommu/iommu-debug-pagealloc.c
@@ -102,11 +102,16 @@ void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t siz
 	phys_addr_t end;
 	size_t page_size = iommu_debug_page_size(domain);
 
-	if (WARN_ON(!phys || check_add_overflow(phys, size, &end)))
+	if (WARN_ON(check_add_overflow(phys, size, &end)))
 		return;
 
-	for (off = 0 ; off < size ; off += page_size)
+	for (off = 0 ; off < size ; off += page_size) {
+		/* Unmap cannot tell PA 0 from an unmapped IOVA */
+		if (!(phys + off))
+			continue;
+
 		iommu_debug_inc_page(phys + off);
+	}
 }
 
 static void __iommu_debug_update_iova(struct iommu_domain *domain,
-- 
2.56.1.839.g22a8290db9-goog

