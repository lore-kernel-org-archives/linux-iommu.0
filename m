Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631628;
	b=DLUu2EkBAbZtpJvXCr8jExJZ/mrn7QpDpXW2e45S9woez/T2OyhrNwGOv8qTk3N7P2e1
	 OrzluovNFA+v9qfs8zRHoiyIhxuHsXUcou58WWoShW8L0BO67Ldu59647QiaiTuX1rbb4
	 J2e9A+KzFuOxsXBZRQ1Bs2Itk4E7L21EyVLBqa6H8InEn/WKhJ6zBEagBHqS68y9qNGHn
	 qaJW39xqNu2Z1T+LBJAvONvqgAWOOIJlv2fu6o5se4UfZ1bi+7j4v3sTKkxnT0iYnyQe6
	 jl5ZWNLgYSIDl/SMTowQLJpQct+yNG3OZ6aUVelbSmO3n8tETiyX+hI+IGVWEv+MB9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631628;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=6JQYLUaF+pUe1Db4nm6A+mNb0AKY4cE0zYHp6HRp4Xw=;
	b=iaWbdp5kRHu+msgju1CIouyG5oufXOZumhMdKcNnbjEJlLV0bHkn+13KyvMtEFb41u3S
	 gvg5T71ktIqdXXWwVc3r0GnJnRTE5+6qs2cH/lc3lbIVvnYmDKH2VbtM4jRQPHeUEiDxK
	 kz719n2/9Dw0ugkiKlbFDVnWXPrjphasj38GLGIBhTSo4UBlnkY3pQUeBxb1tXqV2XBOd
	 RCdhTu+r25uvlBHQA0sIBO7zJEUlh9XVzAT2eH6eB2qM1p5ClzXUnVJY+AtZiZ8bXdwoQ
	 wj01L631QjArrSP2+4D8pZvjEOPF3d/sSyGxFao8tUbnk6w0donu1Sc/Jn+2T+gdLwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XxcS0Q9S;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8AB606A31D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 08:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A8AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XxcS0Q9S
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261207082018euoutp029d5951547f832880f284f43c931e4d0e~u6vA8JqR81572115721euoutp02F
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 08:20:18 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261207082018euoutp029d5951547f832880f284f43c931e4d0e~u6vA8JqR81572115721euoutp02F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796631618;
	bh=6JQYLUaF+pUe1Db4nm6A+mNb0AKY4cE0zYHp6HRp4Xw=;
	h=From:To:Cc:Subject:Date:References:From;
	b=XxcS0Q9Sk/RzASmqZ+pfeJhfU83a6Jv5EqtCG1L5Mk01eDWOVL1LfQkyuZ4PRcpwt
	 UdBFpOZVdrgPDxZs2E0jb4vOxpA+5UHn1fhJSW7HyoR8/NTke2zFUBp36fNsWDYzGG
	 s378qMeS6EIBu+nTsemEmKMNdFeCSOaCsFjFshqM=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261207082018eucas1p1c13bd45fc817a2e67cd56979be01d921~u6vAt_VI12669826698eucas1p12;
	Mon,  7 Dec 2026 08:20:18 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261207082018eusmtip10e042fff41966771b860fbe1074804d2~u6vAft_rV3055430554eusmtip1a;
	Mon,  7 Dec 2026 08:20:18 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: iommu@lists.linux.dev (open list:DMA MAPPING HELPERS)
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Yajun Deng <yajun.deng@linux.dev>
Subject: [PATCH] dma-contiguous: reject missing and empty CMA cmdline
 parameter values
Date: Mon,  7 Dec 2026 09:20:04 +0100
Message-ID: <20261207082006.2889138-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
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
X-CMS-MailID: 20261207082018eucas1p1c13bd45fc817a2e67cd56979be01d921
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261207082018eucas1p1c13bd45fc817a2e67cd56979be01d921
X-EPHeader: CA
X-CMS-RootMailID: 20261207082018eucas1p1c13bd45fc817a2e67cd56979be01d921
References: <CGME20261207082018eucas1p1c13bd45fc817a2e67cd56979be01d921@eucas1p1.samsung.com>

The early parameter parser passes NULL to callbacks when a command-line
parameter has no equals sign. Passing numa_cma or cma_pernuma without a
value therefore causes a NULL pointer dereference during early boot.

Reject both missing and empty values for all three CMA related
parameters before parsing them. Also rely on the early parameter
parser's malformed option warning instead of printing a second message
for the 'cma' parameter.

Fixes: bf29bfaa5490 ("dma-contiguous: support numa CMA for specified node")
Closes: https://sashiko.dev/#/bug/linux-0f8b196f-a479-4d59-99de-d062d235cff0
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 kernel/dma/contiguous.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 90937dc7c627..e44869407ff4 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -102,10 +102,8 @@ static phys_addr_t limit_cmdline __initdata;
 
 static int __init early_cma(char *p)
 {
-	if (!p) {
-		pr_err("Config string not provided\n");
+	if (!p || !*p)
 		return -EINVAL;
-	}
 
 	size_cmdline = memparse(p, &p);
 	if (*p != '@')
@@ -144,6 +142,9 @@ static int __init early_numa_cma(char *p)
 	phys_addr_t size;
 	char *s = p;
 
+	if (!p || !*p)
+		return -EINVAL;
+
 	while (*s) {
 		if (sscanf(s, "%lu%n", &node, &count) != 1)
 			break;
@@ -172,6 +173,9 @@ early_param("numa_cma", early_numa_cma);
 
 static int __init early_cma_pernuma(char *p)
 {
+	if (!p || !*p)
+		return -EINVAL;
+
 	pernuma_size_bytes = memparse(p, &p);
 	numa_cma_configured = true;
 	return 0;
-- 
2.43.0

