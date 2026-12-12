Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074672;
	b=Sgr/VVBoA2lwDzGUW7S9EuG5G9JXEG3Knrp09dU2wrAF6c9nYhZOlMb13NkdnSo0Ntig
	 Tk2LZ7fHcHpv7/Cx3/JMesw+H7WXAU0dbZ1/L6LR8KYiaSIyUoEREzeUDZr/RtLi4YdxA
	 aGBZ/p15yUfFpCYAu/CewWRItuH6iSTbNfF1zQMIwTeQQXYHeCSU8MjUnNyT90zja2/4H
	 6WcYhHonWSRd8YiLFlLwiY+59ON4LMVkJcZApTqIr6fkN+pkQsSPQPDaUyJGRw35TJo9g
	 RXk4Kgwz9nIHhu8USUQNRpZf5WIbRuFvKur354H+mljYPyeaTelE2mjEKCJPDoXnilg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074672;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=o1FiMVH/yzWmKE4SUFmAA8OfYADn2hmdlCDWQV07m5M=;
	b=k3a6GfZzAARzibxL4gQAhqCCoBPuUWCTxNOqvwEvAaRiRIInCbldn4IRxeOmEIIsACnn
	 Hi12pmNLKYifqcLUEiEDJ6tU4zxwIz35H7j0veIxPBcDmNzYULDBOZUOMbaJZ1iC5VAZR
	 6qxouVOR78+OqRirWrjLPF4/HEVEiuZXqNMWxIGwd7l7Gm2JBCPX6wymyuLJz8jjWf04d
	 yIJIlN6dHFBr1wX8VfShabuP0iUJSUPUi5OHVqSD5cv1QdQwf/L4QRN5YqM1gE0wjdYZV
	 v3mQopb1UIVl3deW7LxxENhoLbb3ihAgr2MRDjaJQkg5nOl2w7kz1godGIEUhe5egkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=XrNaYBNf;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0E3606A31A;
	Sat, 12 Dec 2026 11:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=XrNaYBNf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074671; x=1828610671;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=o1FiMVH/yzWmKE4SUFmAA8OfYADn2hmdlCDWQV07m5M=;
  b=XrNaYBNfkuv5cXilF2QYHkXbShk89mSVa7Ka99rK5+FcFmkyI2i+sGwB
   mxowOcnbhGi+CZEOgGtBgvMTgTipU+h9+UH57EUgP1cftD6Hs31slQPdI
   FJULZADT7QXGB0/RweK5NYMlZV5Gxk9IfKLiC5Bacj9hudwecnZFvIVFt
   jLPYPSDeP7+fdCIMvk+RMrQP0/EDCzpyXR87Xb8FQ98e+y6IHXL/BMcjh
   sIP/1YUidRxSuHYsRF+HGo+wzosbyc4qXcwJdyPWfHqk+cBet8p1Tn2Dp
   ap3BR0Ml7jAQQ2FIXGXcA4RIQUI9MAb2JEQKUvBHEswuW5hx0Nfbl5HVQ
   g==;
X-CSE-ConnectionGUID: Le+Bb+mBSdymqBvqafNjxw==
X-CSE-MsgGUID: 9QnFn3dlQfSEI3sDQKs/Xg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36262776"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:24:31 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:18169]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id e7ac342f-0f0c-462d-add1-cbd41e6cc838; Sat, 12 Dec 2026 11:24:31 +0000 (UTC)
X-Farcaster-Flow-ID: e7ac342f-0f0c-462d-add1-cbd41e6cc838
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:24:30 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:24:27 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v3 17/23] nitro_enclaves: Free the CPU pool when driver registration fails
Date: Sat, 12 Dec 2026 11:14:07 +0000
Message-ID: <aca246456a921d46a5a467f8627b2b998faa5b93.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

When the module loads with a ne_cpus= parameter, the setter builds the
CPU pool and offlines its CPUs before ne_init() runs. A
pci_register_driver() failure then unloads the module with the pool
still allocated and its CPUs offline, and only onlining them by hand
brings them back.

Tear down the pool when the driver cannot register.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 79009c5b572b7..46d7e912bd7b8 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -2001,7 +2001,13 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 static int __init ne_init(void)
 {
-	return pci_register_driver(&ne_pci_driver);
+	int rc;
+
+	rc = pci_register_driver(&ne_pci_driver);
+	if (rc < 0)
+		ne_teardown_cpu_pool();
+
+	return rc;
 }
 
 static void __exit ne_exit(void)
-- 
2.47.1

