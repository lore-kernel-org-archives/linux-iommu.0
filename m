Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751176;
	b=APILUKgLBaNOT6i02+q3T/T+fSlqiNpvM4Wpfqgs+ZDpaImBQtvICQwgaoQZNDu8SJi8
	 wSgM878epWd0zA60QTNSEOENsBpzHZ2U8Zcrg+u/ZKGhbIzGcZv4git4i337uDiJ9p2Nw
	 rJujTITbrdlFwgD0z+GXncdSG/E5yfunbAwVha9pcN7aKrLBgC0ysjOXWQ20R4zvW9oer
	 T9J52CdEvKMCVqSGQniKtHmrSXdza6lMgMGHjT4A/gLDV72ljBnhdRCBlnRJlb/sp+SUD
	 2bGm65+Bq0uX0YVFUZ2ez35+j4Z2EjV1x3R/eNXhXH7pwUj+K0Cq6QuE25nFBbuqyXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GQdg0aX+9MNimsshYQnD/3Ajlmx0AhJhziz6sEz/fQg=;
	b=N0XlF0W9+m+De8IyP9cEzlM+6DkaQmKxPG516WnskMF/5UjuBR8uiZtUccaJxuL8WiEB
	 3wTnMb0qzHntjXaYe19BegxS0mkro6LBcyz9NmeZe6m8naoQwRBqoeJlxh/osR0CzQWTu
	 /oTWcUxuPjrgCkhJxVP81OTQxo6/cdcNbpJcyQ1Tgr7IyAhI3cQjZRv3ANlDqKMzwBGK5
	 wg8kQONSZJS10eULtX3pEKNMnVfnrmLheJsoxU+SEnm5RxdafVsOZRUZ6IWuvaLtWsCYP
	 iICPeRN9crV2aX2Rctmp9hwyGlbAYc6AkazFuqJX8F9RBc9vRFwAUe1zn4ckgBPidDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jus0u+xf;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1728606A33B
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 17:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1728606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jus0u+xf
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso9056505e9.3
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 09:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751174; x=1797355974; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQdg0aX+9MNimsshYQnD/3Ajlmx0AhJhziz6sEz/fQg=;
        b=jus0u+xf/1vDhOJPjJUz0ARXVsEXATZAivZJRMeHsu0A3J5OZXrzPnkO+NNfOA1isY
         uZPkVF6FE4YCmTsiNptj4sq4SYyTAxGfSBhRtkHs0A3x+GXK/ltlgQzoqt+8g0la2pyb
         OV+56D+HxoXUo4t4fwhCkYq9dDay6Kqvahb8iI1KV2cUqM+LSDGYN/4Tx+DHQ03BDrZY
         0ic8FlejVBaMKymHQGWXnr6yN2pCu+82a2syVqqm+8ZMMNSYHRQnz1jHDTG+FlGfvxiz
         wecMs/OjVJkPNcTV780baLUgsZ0T1NeBc1fir+PjqWuJYfRZzt6c96TbZQi8UwTBGB2d
         4kZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751174; x=1797355974;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQdg0aX+9MNimsshYQnD/3Ajlmx0AhJhziz6sEz/fQg=;
        b=GCl2p/R3CyBU5+oDCDR2fwxMmKXBGUge1hlZrU/wu5q58gU6hclmnmoH3C/oG+DUM+
         1stScf7ZzHnAztkbXpnFpw72rQmqribUEAC/w7hJDK2tpjOSvLKjOpXjug4tJ/ZBeXSq
         B/Xq7EjXqrChpsIKtGy1Q1ZnMC3Rgzhx0TZ+g2ZzHqp8cYcuslGV1dOeSMl2/CwRTToI
         +7U06ZzN5X0tbMiMS67WkmeK1kollSONAACgY9muuzsh+f2wkNIhbPKZWpOQhPCyDzS8
         hX4HWtT7TO+5uc51bdMvp6dhgGIxen5eRvWP8Fce+IHQvmvM0yqOTztBosUPkduHdhsJ
         IkLw==
X-Gm-Message-State: APuU4Z+DapabDKsaZ6VyLiZzXQBcbkEy25Dxhm0pBL0Nm6l1tv3q6C2j
	0O+ElrfDi7qTXGeQbBFQRCrlW21zYrF3jVdK5fYN/xLCuNVPUnB0goDqJ9m7BYZSCdwWDGDoI5m
	ahwn3ybYznspVkOCR4Vps8mHUVILSMskqNfB35AQaDuTs9LnMLHQnfJmMZC1hsEftFo9Z2iReCn
	5qPx14uahiz5LecmTp4/ptBXpkCyYml7hzUg63U543t6n00Q==
X-Received: from wmgi21.prod.google.com ([2002:a05:600c:2d95:b0:4bb:7ad9:3047])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr379975e9.22.1796751174244;
 Tue, 08 Dec 2026 09:32:54 -0800 (PST)
Date: Tue,  8 Dec 2026 17:32:45 +0000
In-Reply-To: <20261208173247.2014377-1-smostafa@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208173247.2014377-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208173247.2014377-3-smostafa@google.com>
Subject: [PATCH v3 2/3] iommu: debug-pagealloc: Fix mappings starting at phys 0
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

Drop the warning and skip only that page, as unmap does.

Fixes: 7e84593795b3 ("iommu: debug-pagealloc: Track IOMMU pages")
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/iommu/iommu-debug-pagealloc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/iommu-debug-pagealloc.c b/drivers/iommu/iommu-debug-pagealloc.c
index 5faf53aa29f9..348fc4c57ed2 100644
--- a/drivers/iommu/iommu-debug-pagealloc.c
+++ b/drivers/iommu/iommu-debug-pagealloc.c
@@ -102,11 +102,16 @@ void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t siz
 	phys_addr_t end;
 	size_t page_size = iommu_debug_page_size(domain);
 
-	if (!size || WARN_ON(!phys || check_add_overflow(phys, size - 1, &end)))
+	if (!size || WARN_ON(check_add_overflow(phys, size - 1, &end)))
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
2.56.1.987.g2ec0ab4260-goog

