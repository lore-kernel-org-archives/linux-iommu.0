Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074534;
	b=rNpt9UDrOejd/gQPa4GG9EbEZ9d6tats3v00dUHDCpxcQS1qRu5MVVloK4kwUJPD/vw7
	 IURGsPgb7EdunPlMstK3fZ7kgenmTty1fxIVFtBYTSom7+d3TinkcBIVDQuoOwCSD74Ib
	 bwxM9LLjPBR98NwyNDyeXChaJTBirIa9esC+0P/tKptAeP7RhO8PnhVeyVzrPz3Dsxa3N
	 j7ke11tc3usXI49QgH9vD7tML8HwGwAPseDPn6sPHjLkFEB6lLCUdnI1kPBkV0Fckg2S4
	 mBDGMpCXJV2umr/crqMMsYtDkD8DlIAvlEfvfjIvvbpS6PO5U1tsDIB6pmxZUEJHz7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074534;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=eyw2ErE96bjfO6loMFoZtboUVFT1irBszwYKzrQH7CY=;
	b=nX4sCRRmpll8oJE4Lrbx0VpAAVofBalUwZH5XJsi2ZvJhkd5uapnit1HYduP7AeU8S0f
	 dNkt0WJK9BqfDXZnDERllLQXcpVu/CitDgSGBUBE33pWJj7Xd2Ydbe+APFCgI9MapxmSz
	 BCfXAIdxO3RE6eBazRnaJoF48zKN6yJ62DJY1ismfgKd4LL6Rlv/JYJhLyML89GoLGuwy
	 829tL+JnH6wyQN9fddtQb7/QkDfbPMV2kjDxCo9yFN5C1r6QAxrpOl25dSQE7/wwEg8nJ
	 JWe1I3wWqOH7Wi3AjdE1ZR9zpQx0dIG9rjhQUAJ580DobpHB+Ih9GEZQtmfZgy7mdrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=aCC8vzFl;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F5A606A31D;
	Sat, 12 Dec 2026 11:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=aCC8vzFl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074533; x=1828610533;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eyw2ErE96bjfO6loMFoZtboUVFT1irBszwYKzrQH7CY=;
  b=aCC8vzFlecp5Zqq230biXbmAcJsicsvREibn/y9qCn2q+dGsnFzWg44M
   mSgFtg1sO8nhVGOnTeQqM8pmv+BrZfE4EgREu3Jn30zVGCbK7TBJCiuo7
   WvQLTKhE4T5SE6m18n4O7n0oSVFPft56FjKloyzVpoD4kbEL2uMelm0hG
   so/JOYoSp8mFH3Prp7BQqs8F1hrarjf82GuKwjv/hUf47SNpIQZp4ArIW
   vMHAc6zQ3HxTqfvYVQr4kKFrDPzLo7bBxRArnbAvR0mW9d3Ly//+ScrTU
   vjK/5EegQkNyyZJtfevGHinfPton6OBEiCrIKvW+vIFlA2VqsWz7HhYfY
   A==;
X-CSE-ConnectionGUID: GuJosv2YTv+i0EZhQHkESg==
X-CSE-MsgGUID: fBZSaoi5QsKwYcIw50Brnw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36581526"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:22:11 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:2838]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id c1d7214e-fa51-43d3-83fa-0119a1053c80; Sat, 12 Dec 2026 11:22:11 +0000 (UTC)
X-Farcaster-Flow-ID: c1d7214e-fa51-43d3-83fa-0119a1053c80
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:22:10 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:22:07 +0000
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
Subject: [PATCH v3 13/23] nitro_enclaves: Do not report a torn down CPU pool as set
Date: Sat, 12 Dec 2026 11:14:03 +0000
Message-ID: <610f20d7de36d2b9c5aa5502c597e3cfcc7bb612.1797067714.git.graf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

An admin who writes a CPU list to ne_cpus can be told that the write
succeeded while the driver is left with no CPU pool: remove_cpu()
returns 1 for a CPU that went offline after the list was checked, and
ne_set_kernel_param() only tests for a negative value. Return -EINVAL,
as for a list that names an offline CPU.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index f25e69ef3479f..03a1d066e366f 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -388,6 +388,9 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 			pr_err("%s: CPU %d is not offlined [rc=%d]\n",
 			       ne_misc_dev.name, cpu, rc);
 
+			if (rc > 0)
+				rc = -EINVAL;
+
 			goto online_cpus;
 		}
 	}
-- 
2.47.1

