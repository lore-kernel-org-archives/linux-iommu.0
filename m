Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074637;
	b=uhu1nfqdBcNFlc+1m7NaGbiP1pZfNzB+i/IPvbNtKU+7vcjhTP7bQ8euxyD43V8vzUA9
	 rALbR+/DRY/xV4ahuBHHs+oU5LbSED2pfSNFsQG3e2rdPdsK7rxzsiBM9pMKH1XtSLZi9
	 FLaB+3h6m0o/dEcnqmBgEPXIw+Q00ueZXrXv56lcT6eU7z978hJCrUa3CQAmT0HLJ25bW
	 Din/usWa1NJZKOvs0N5FwF1UOvrFu4EW2tFHpuNNEJg8LYJFpqap5XeUC/9SnPZXkCTK6
	 7p4ZTJp0BU/EI71my/M+APTRMi+7EakG9cZIoM9+XW1Iwraj+x3skHG9kOZTDR6FQ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074637;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9CxKXKZc5u+OKvjp2H3URXuHGabiidMAd+FmtaEhNzQ=;
	b=AHlrKCmX49gC01X+Nqwlq8tZ1wcTgJHSbGBS2fqnHqSXmJ8yMYF41q7NCy/Vkfz36tDB
	 aHU9qr5oqTBNGEXMLcdB6P0TWkHOTw7NWNEMbn5BifQjtJbiEg1+sA/7PMSkNew70c7gO
	 E1o3taegZYWn/xhJW58grE/kx1lzvrVf3X4qFCENgkQk0WLfXurzd5Cj3170VROzt0SKs
	 aPvyzdKlbIyP+25+uZDYOLHDvOgiJfyYUAXJqvI9K1CX52NaIbWDvdWmFoNKKYFbE99lX
	 m9P9GRkkr9ySXtLnROFSPxKWoqh839uRkh/6o1MG5x0Em/RreDCzP8zyB8F5LiGSH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=IrEOkLXQ;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3531606A31D;
	Sat, 12 Dec 2026 11:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3531606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=IrEOkLXQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074636; x=1828610636;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9CxKXKZc5u+OKvjp2H3URXuHGabiidMAd+FmtaEhNzQ=;
  b=IrEOkLXQQFHGlXPw02cNzqJYVTdflvLtAhWTHnLEe8RlZDGCGZewDq7W
   Pu+RSJXbY/kGFR29yIow9OxWPBbCyNEcoNoJsqRTynzzefwvr9p8cMnup
   Qlq/BLGea0+ZwnuAQVEIiOhjgWSvSyNi3cmyQfBEJouORB8RhoDcosaJb
   eM1QpdVQX37zTcVLVoBwPMou5dK9cL1XOdiDxLiejQuFdumQGS/4cgVZQ
   kHP5OflF8Dx7WlblZJc297izWKoasbgjvugRuyK293SxXTcneWzOxQzMn
   IGFtQnJ01m3qvkEwQCm2sO7s9RX7QgCVlPq8oZSDDhhajQzm3ZGH4bxRn
   A==;
X-CSE-ConnectionGUID: BkmnHjPfRyCn424PGbK6wQ==
X-CSE-MsgGUID: zYX2OLZ0TjiSJ4GbsGYmDg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36726424"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:23:56 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:3392]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.42.165:2525] with esmtp (Farcaster)
 id e11b49e6-4a34-4241-bd7f-78f9169d694e; Sat, 12 Dec 2026 11:23:56 +0000 (UTC)
X-Farcaster-Flow-ID: e11b49e6-4a34-4241-bd7f-78f9169d694e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:23:55 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:23:52 +0000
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
Subject: [PATCH v3 16/23] nitro_enclaves: Initialise the CPU pool mutex statically
Date: Sat, 12 Dec 2026 11:14:06 +0000
Message-ID: <35fc61201bd3511cbb41e8d5ab0fe721d259b42c.1797067714.git.graf@amazon.com>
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

The ne_cpus setter can run before ne_init(), when the parameter is given
at boot or to modprobe, and then takes ne_cpu_pool.mutex before
mutex_init() ran on it. Initialise the mutex in its definition instead.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 6a5348eca9c60..79009c5b572b7 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -125,7 +125,9 @@ struct ne_cpu_pool {
 	int		numa_node;
 };
 
-static struct ne_cpu_pool ne_cpu_pool;
+static struct ne_cpu_pool ne_cpu_pool = {
+	.mutex = __MUTEX_INITIALIZER(ne_cpu_pool.mutex),
+};
 
 /**
  * struct ne_phys_contig_mem_regions - Contiguous physical memory regions.
@@ -1999,8 +2001,6 @@ static long ne_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 static int __init ne_init(void)
 {
-	mutex_init(&ne_cpu_pool.mutex);
-
 	return pci_register_driver(&ne_pci_driver);
 }
 
-- 
2.47.1

