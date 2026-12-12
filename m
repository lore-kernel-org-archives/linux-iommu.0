Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074180;
	b=2wk+LVKQdvdneMHds6G0AN2/PGZS55bW2Y+q4V6eBt1Wy/hhsmWyHAnoQK5wz6tpuTE9
	 AFUlGieIcLNO3LlJbwdoSASV5RHtvB6YexfKHSG4tgUye4Vgj4LlYNZ8+Fyf+4ZXFMsvj
	 G3io0JQ1oqLOwwQ/6Hm/balnTB5xeernAO6XW3pJWgrygUYJ0QUu5XM+QXzNhXzb8eMV5
	 ZNj0mjvNwLQhoMBEl1iBBIjUeZlou0uzOgxOrKVoln64CsVSlWUQuaR6z7YbOnO8velJF
	 nbAH1u3snp+iVNw8ZepZcU6CfMzHBKKGoSCeB4IiSJaA8tBY+DqQ0OZQdl6EOOR3ruA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074180;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=s/f15TlOSe7ye3TxZrNREh6cCcaBH4jfENlzsISvsIA=;
	b=t4YegIYrKkoi0pJ4G9pYyibAXJ8PhQeGGsOC1HgPQ8oLcPU/kr8RuqHYRivtjLYpz55O
	 BrBELpsRqaynyWhYVrz6xpaEGD0ieFW+5nuocGHKxeUOL3ciwaQASKgBxJrngsh4oKWYl
	 9VUjo6AYF/PVI2xMMqBOUWhPIdbK6Dac1Cx2vuortB87Mqr3AIvnQvf3R/ekKLUrmULsR
	 VX2RxzS/Ohzf5qjvx9PJlHRLyD2kKZTky2PUcIeJQthspL/Eo5M741nWmPMHLxiVm/ufC
	 J+4iw89tVcfzHe0+wvTwnV9ZQtw2Ymj7GhnWl6HR9XlqC3D5CE4t7TXQ/pgOf/zQxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nPJkAE3O;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4684C606A31A;
	Sat, 12 Dec 2026 11:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4684C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nPJkAE3O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074180; x=1828610180;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=s/f15TlOSe7ye3TxZrNREh6cCcaBH4jfENlzsISvsIA=;
  b=nPJkAE3O0U/mDN8yKQ+X0xzIwK9W42J+DMbyxa270GvdmruTwjCOjPJb
   kDq7GP3frtKHuRD7DqAL/EW+rhP+yyNuy0sFapg2PIr/Y07BgO6ugJGXz
   ZKM9/2L5PZwy8upb1r00cJbFD0+1D/sEGIxAZojVmmKYGE8NCMkLlNCli
   10yrDMS6Z6yj8DnHsxZw2v0upF5ro8heekove2c+AekfV7AC2LOH0McQX
   7bHhSQmvGX0/PlO+vwvzVuKWkIvMVfSEeEOHGE5bnYeQp729r2LMtcxjD
   C3H9hQVETy5b0YxsoNVJjF1cKO3zIWbUT5W7v2DBYflSVFM1BHcS8DA9r
   w==;
X-CSE-ConnectionGUID: u226aeRGQcmdOdWxfBoVlA==
X-CSE-MsgGUID: agySffA1SrO6YInA5XN8ng==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36774800"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:16:20 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:9165]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.243:2525] with esmtp (Farcaster)
 id 56fb06a2-b6be-44e8-b4a4-01206e6ce688; Sat, 12 Dec 2026 11:16:19 +0000 (UTC)
X-Farcaster-Flow-ID: 56fb06a2-b6be-44e8-b4a4-01206e6ce688
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:16:18 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:16:15 +0000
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
Subject: [PATCH v3 03/23] nitro_enclaves: Request write access to enclave memory regions
Date: Sat, 12 Dec 2026 11:13:53 +0000
Message-ID: <f7cca4463cb1f0bcbdb59e4c9928b262497b8cda.1797067714.git.graf@amazon.com>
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

NE_SET_USER_MEMORY_REGION takes its page references with
get_user_pages_unlocked() and plain FOLL_GET, which only asks for read
access. The Nitro Enclaves device then writes to those pages for as long
as the enclave owns them. So we accept regions that the calling process
cannot write itself, for example a PROT_READ mapping.

Enclave memory has to be writable by the process that owns it, because
the device writes it. Pass FOLL_WRITE as well, so that
get_user_pages_unlocked() faults the pages in for writing and fails with
-EFAULT when the mapping does not allow writes.

User space can see this change: a region without write permission used
to be accepted and now fails with -EFAULT. Callers that map enclave
memory PROT_READ | PROT_WRITE, like
samples/nitro_enclaves/ne_ioctl_sample.c, are not affected.

Fixes: 7dc9d4309fdb ("nitro_enclaves: Add logic for setting an enclave memory region")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index a50dc4f737b55..bb16a35f82fc0 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -961,7 +961,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 		}
 
 		gup_rc = get_user_pages_unlocked(mem_region.userspace_addr + memory_size, 1,
-						 ne_mem_region->pages + i, FOLL_GET);
+						 ne_mem_region->pages + i, FOLL_GET | FOLL_WRITE);
 
 		if (gup_rc != 1) {
 			rc = gup_rc < 0 ? gup_rc : -EFAULT;
-- 
2.47.1

