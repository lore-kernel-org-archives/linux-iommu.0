Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925148;
	b=Q8WZi7cI4bE69xIIXcK/RMkSgEniHKWbRz236gPE+xIdH/ZeJW0atD67XLL8K7MFHFYo
	 AC07ULJcsR5liA/O0F03J/tK04AMY5HNXpg4g5bIZLZAncFS2ytcbhuZFQvKxCfYrvE3S
	 0ChRDp2I5pBdb0WJWF43LvTmTJh/ByOJ7GzH5g55Ln9dZzrHFTjbuebHdhPlpBmNt1TL+
	 BOehso4Fuy1r5lfr5+g8nJ2o4V+IclTurFagM/lc/90V5RHwWXTBeB4DE8UzpTR0rrwXu
	 6iI9xJ9zVV8W2RczS7dBVJiaxaOUrBgQtJedfi0EQdy6QIK6WkiyAcFUKPYvqhpT/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
	b=U4svj4Fx4yvrCbW+YyyPEmzlhh/LEfe5Uw44P3/B6t46Ee5E11sbcFxIGDMsaYtPbnGH
	 bLLSjWeFgPNrAmXgG7lVVQCLNR1EFhlRwSm2KXGLg46cZI6bsWqdHTU5+C1c7BQcz3KI6
	 7hBi2AvjWBPKcg8D+E19adRNxrhgwJuinVWsHiEgjGV3J5l/bU+8Yxkg4Gkuhfn0MOBcI
	 aRjQKNwomI2CNdgJb/irIlaGHQe8mb+ttSnZ8olCW6A8Ds595lDcW6Qo5OnkfnoTllYlk
	 F5hGWjzuEDwxK8eYG9yXPy74sU+lb4zB0/qhBr82OCELHjVKeOuuncKJZ074WZQPf8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q9fa521o;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59684606A32E
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 17:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59684606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q9fa521o
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so464015e9.1
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 09:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925147; x=1797529947; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=Q9fa521oJvpVtpYW1f3DtSNOnhZXwHPHhhqDd7R1ke458hulrBJsyBkCActjro/MIW
         QCOP33cUbftAwj5cphUZIE33AdcuijMEZAJVZLMse7HSoOdOy/1+zcK3G0GJNP06Hb60
         M1IiYp01LoOsNdhJgkzYaLeFioPRUwyx4vzI/MN9bY5iLDQFfx3KCzj4I5BGMFYrX84B
         jMhv5SQICoVNvJSopZlDtuQ36mGryYHoF7rpDJ0UXR9r7Xc2PRDENw8jBGdM957elODU
         h07UDbCsjjmPtByINuk/XpvcQBvp4xvnxXosgE2ZJ5nPrEWVjsuvEUkxTCyKV3zQ+cM6
         /WTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925147; x=1797529947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=hiutkKJQgNuaax3pQJh9LeP9BuU7Z+zxhspUKml57YoxXWygBtPxLWVDsYROQzxUCL
         aIw79npFoJO4yXZaX55v1f+s9NykMs4AllzmuWm2Bx0sojc6lAcpUYBv7BiUhecMsk6l
         AmoJ/04IpXcy0kTv78cz2UtIfe+zOD57po8cRc/gVUvUJJahmcSIi5UwBrT76ODX55g8
         mX64W0tdxfVAk273hu3v9Pi+ELFs8Qxary1/U5Hdd8GvwRinZxUREhKB8MEfG/yzsc2g
         30RcTEFdjptnhrAcMhD/yLMT73/1m/pIcfIVy4IkKDReDQHgQ7c5Ffr19STSmxJhNu8K
         HX+g==
X-Forwarded-Encrypted: i=1; AL+hErHCsKu4/90ML2qbYpXqtgsP/g7ccUj7dhrH+mupdus4D3cRPzF1x3mQIRnGSEcNyk69IxtFLA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9LB3TkSWIZfy+z9dbCuJbxT0ghEJSSQOzsC/ap4FuyqoG8Duhc
	M34/UkGKZruq6JuUTJska44RBVBos+xFvJo8Wq3z0PzQH+qufXaYqKc8KtwXlxOyv5+IFrgpqwn
	Zu7ca7PJYF+i31W/Mix/c/w==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6c8f:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc27a2e318mr1394465e9.14.1796925146457;
 Thu, 10 Dec 2026 09:52:26 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:03 +0000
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
Message-ID: <20261210175209.224169-4-vdonnefort@google.com>
Subject: [PATCH v4 3/9] dma-contiguous: Expose rmem_cma_ops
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

Expose rmem_cma_ops via a kernel/dma-private header so the upcoming
lendable-dma-pool reserved-memory handler can wrap the CMA callbacks
instead of duplicating them.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/contiguous.c |  4 +++-
 kernel/dma/contiguous.h | 10 ++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 kernel/dma/contiguous.h

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 90937dc7c627..22d6e54aea35 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -46,6 +46,8 @@
 #include <linux/cma.h>
 #include <linux/nospec.h>
 
+#include "contiguous.h"
+
 #ifdef CONFIG_CMA_SIZE_MBYTES
 #define CMA_SIZE_MBYTES CONFIG_CMA_SIZE_MBYTES
 #else
@@ -578,7 +580,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 	return 0;
 }
 
-static const struct reserved_mem_ops rmem_cma_ops = {
+const struct reserved_mem_ops rmem_cma_ops = {
 	.node_validate  = rmem_cma_validate,
 	.node_fixup	= rmem_cma_fixup,
 	.node_init	= rmem_cma_setup,
diff --git a/kernel/dma/contiguous.h b/kernel/dma/contiguous.h
new file mode 100644
index 000000000000..9b1fdbfc794f
--- /dev/null
+++ b/kernel/dma/contiguous.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _KERNEL_DMA_CONTIGUOUS_H
+#define _KERNEL_DMA_CONTIGUOUS_H
+
+#ifdef CONFIG_OF_RESERVED_MEM
+struct reserved_mem_ops;
+extern const struct reserved_mem_ops rmem_cma_ops;
+#endif
+
+#endif /* _KERNEL_DMA_CONTIGUOUS_H */
-- 
2.56.1.987.g2ec0ab4260-goog

