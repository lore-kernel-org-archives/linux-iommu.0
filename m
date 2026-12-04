Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391143;
	b=CiksEbRFav7uAXRih2cBIKmfzvqoM/9JVzMJVALAZcQBUyNH2TMX3/sp0CwLCoNoVoin
	 PShir0hFL25DoXZRCMla6PAI57SVOmSY/JIQwQxB+rdGB17nJjSSHH//0XafpOqMVm0Q1
	 iMnWL6NMrMkC2PYNXkocNU5w6dAH9l8xfIygZNVU7ffFIa2cTnkbQdg8aSLJF4X40Xeg1
	 xCApZF9LGgB1Fu7VEHYuK7u+CUYdTxbFSne6H2IfU/88I89GmDnvXkb22Jm00tjCxOYqQ
	 mrmSbuEXc/cD8H2DOl6goA2ktyvSmsrr3kfGs8bu8DHp6Oz09/9Rwvzmk/IcgsDiLCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391143;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PaZ7iCs9yMSI4mfJw9kv2GqnRLiLow6rf1ja0UPcWgE=;
	b=EhNReRvxjibQ3ewe1s2dITsnQ8o8wsICr2F5r11PNMI9Xd4YN3gNuS6Q9fJ3MDOW6R/W
	 og3xlTLsopqvkq8n+Ci8ThR6Swhvw8i3BMSCDKX20IwA4DEe5fmmpScrOZiXMS/EEvVfd
	 4fUIGp/SC3Z7BhR8V/CbnDlcsUiMgeUPg3g75E3YyYNjcHFSJvUhNnbTn9rUBEzooBVdM
	 06lqOF/5Rgdp7qvuHOrlJDo/9yc+u8SHUhW6A/mDqpHBm9oPL20lXmjXW+lUBONpAPG1s
	 i5za3Mu4mUOr9J7+owG6RiYiLSAhOjMg3/hb0dgHuss87SGGNEFXSgKNfGO20HTMQOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CJZkHuNJ;
	arc=none smtp.remote-ip=95.215.58.156
Received: from mta1.migadu.com (out-156.mta1.migadu.com [95.215.58.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E2B606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 13:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E2B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CJZkHuNJ
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=qA5tP/l+sLxX7okpM7Sr1Tel7sg17e9Z1Q2SUy8tVV4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796391139; v=1; x=1796995939;
 b=CJZkHuNJ/AkEup5vuJZawxD33TLOGHMBbGE9mo4DBHrmyr0D8b0POrpWdYTnOLoTjD+TgD9h
 m+sicCp6lL80AeKSY+Qt09ajWT0Gwixdj0XPre4T8VUmdSZ4FMmuai0yAgdGVJ+G1M6vetucLBL
 7sM7DI5ShFrX8csgZBLEpz9I=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id dc4c3b1ee66dca85;
	Fri, 04 Dec 2026 13:32:18 +0000
X-Mizu-Trace-ID: dc4c3b1ee66dca85
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: linux-riscv@lists.infradead.org,
	iommu@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	tomasz.jeznach@linux.dev,
	jgg@ziepe.ca,
	jgg@nvidia.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	anup@brainfault.org,
	tglx@kernel.org,
	kevin.tian@intel.com,
	fangyu.yu@linux.alibaba.com,
	nutty.liu@hotmail.com
Subject: [PATCH v8 6/6] iommu/dma: Enable IOMMU_DMA for 64-bit RISC-V
Date: Fri,  4 Dec 2026 14:31:06 +0100
Message-ID: <20261204133106.664239-7-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204133106.664239-1-andrew.jones@linux.dev>
References: <20261204133106.664239-1-andrew.jones@linux.dev>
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

From: Tomasz Jeznach <tomasz.jeznach@linux.dev>

Enable IOMMU_DMA for 64-bit RISC-V now that the RISC-V
IOMMU driver supports MSI remapping.

32-bit is left out because the RISC-V IOMMU driver depends on 64BIT.

Signed-off-by: Tomasz Jeznach <tjeznach@rivosinc.com>
Signed-off-by: Andrew Jones <andrew.jones@oss.qualcomm.com>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
---
 drivers/iommu/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
index 85a8d7fdfa30..96b282ed38f9 100644
--- a/drivers/iommu/Kconfig
+++ b/drivers/iommu/Kconfig
@@ -151,7 +151,7 @@ config OF_IOMMU
 
 # IOMMU-agnostic DMA-mapping layer
 config IOMMU_DMA
-	def_bool ARM64 || X86 || S390
+	def_bool ARM64 || X86 || S390 || (RISCV && 64BIT)
 	select DMA_OPS_HELPERS
 	select IOMMU_API
 	select IOMMU_IOVA
-- 
2.56.1

