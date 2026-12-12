Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074112;
	b=H6tJKt1V0E/Y+sEwA23jgLgGC4+ZYshXxuA89MR0QM8tRrWmr0Ii03gjcBDIevSIkxbZ
	 qA/2AIKu35Iy70COpoIPODmwKjkkLk8G3k0Gx3gvs1hW/DRZEZZjFL/FMW4C5oElNq8wc
	 czb0+dR1ET2ZIklMXZPKSZN4RMgbvwJ8u1u9RFPqaxrONoEeTAaJ9tN5gk591W8r2bCLs
	 BR68RuEhr6GKv1kDA4v9QdwIpDhbwx+1YzmOHqESKlegMZMUfGw0u2teho469+Hw8kE4O
	 f/H+iWUDgQ/M/NyqMuO8hTeQ3rHTgibloAd2MLbQvzVKe3Xge7gHDhVmgiat0uFFgVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074112;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=hiCmEa+hGVbJPKKUhrzyvuNlRVwMcJvVRtZ9CWokAWc=;
	b=J6AYtWF/u9GXUlLglV2SH0mnJ2+/SVB8ALiWFmbTitswFMKQoq0fUlRvUmHVdJ/BDeKo
	 kxjOAdiFiQi2ei0sCEn7Zsq4ZVBmDB9HBkpV0MiUeBFt5IeNf8dXrTHs6uO6lYk8xTOUS
	 Syw9LzJT1OMgv/gaK3MwVXOxBWNV5AzmWY5fsySj5dhhJvb8OtqexN83/M6Y3dwKrRfmE
	 5NQgoEoAAgPXV3UwBVJayXMKif4SsEtqu1XjTTvFwDseljC0jjM+oW5FnLIyMPyPrgL5I
	 ndI+vW/dIqYRz91prcvinnTfaiHunT6a5c2TLneoMuAa021I0ge7/v+r3QUcQqODMtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=KVIQtj5m;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB0A606A32D;
	Sat, 12 Dec 2026 11:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB0A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=KVIQtj5m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074111; x=1828610111;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hiCmEa+hGVbJPKKUhrzyvuNlRVwMcJvVRtZ9CWokAWc=;
  b=KVIQtj5mfhGQxhlDauFAcmWkL/YsPRnzyTyoZtso3zXUdCnj97tU9aa5
   wxSbXhqc4Q72I/R4xZ//aCOyQiMcNHct1eCt8jVHldtieyJZmZIvLpxS8
   d66DMHlBsnHnqURLLBMT6pTF9HiM1A5Y5mq4H9MPKZC+ZZ4tU2LK5ZzlQ
   iOOBZE7A/BUuYG8pcVCOx51+XmLsyg8SOs2jcU6awPphluRSfyvj/j0qY
   DTK4QCfGfYhrIr2kZX14ItRNlq/xfdpMYhG/4ZVuFJbtoTDILxXXOtO8y
   6bFQlPC+s0RQ/D+iKlk6kLuOMp3nZcGLb4fPDi9L5VXnDK5TZXr+RJQv9
   w==;
X-CSE-ConnectionGUID: XSCU7nERTuGaqmV3v43AoA==
X-CSE-MsgGUID: L0OWQ9O5TY+ZkRe6lvGbYw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36774779"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:15:09 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:9708]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 1aebc645-a2c8-4cfc-8230-1d8edca84736; Sat, 12 Dec 2026 11:15:09 +0000 (UTC)
X-Farcaster-Flow-ID: 1aebc645-a2c8-4cfc-8230-1d8edca84736
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:15:08 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:15:05 +0000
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
Subject: [PATCH v3 01/23] MAINTAINERS: Take over the Nitro Enclaves driver
Date: Sat, 12 Dec 2026 11:13:51 +0000
Message-ID: <70166a725ce22e4a744467bd669d4a12f266d308.1797067714.git.graf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Alexandru Ciobotaru has moved on from Nitro Enclaves, so the driver needs
a new maintainer. I take it over.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..6362229368c09 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19908,7 +19908,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git
 F:	arch/nios2/
 
 NITRO ENCLAVES (NE)
-M:	Alexandru Ciobotaru <alcioa@amazon.com>
+M:	Alexander Graf <graf@amazon.com>
 R:	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>
 L:	linux-kernel@vger.kernel.org
 S:	Supported
-- 
2.47.1

