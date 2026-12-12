Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074356;
	b=cGhzWCqtUCNPq5J3gTpxJd6IKxPf+2ihkrBXsQQg8HTDPqVvhgYXxLPeCyUZ6bIGX2B1
	 YBIkIjsR0Du+ZvMnpq/Lg1EWkIZp035dceeCrYrD/lie6BuVEwfAsznGDRdO7TXEGmovB
	 9H/YwzmV/Dwlb86tgU6QTHF7NI2O/ns7GS7rRv4HrrBPrWbKd5WJ4E3FU9XAtqCG17HJP
	 5dWGcu/8pjbiO98oLUZbtPZQbglpTQnEsvJxN/behXeMcih/7bqeLi0Cv/UDWKls4c+fQ
	 AhZswDJs4PXq3F6zD+cr6KJr57JpREWW8DifLqTnH8nqB1mvYLlLLtb9q/FgEq7c62g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074356;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=MLiQeMtNGglvuGuskyJF9mShMCi5PpJ7TxJFUncLwQs=;
	b=driwLkx/54twRRKqnUwsviEfm3G7UvYB5SX6INGZp7VoZnqiEZLY0in/AVsdsG2XaPbC
	 n0luYKB/Fu7Boo5BzTTHqsgxBZGJRUQrXwJTeSFv4MmRL/mKpz8xTm+hew8yxJK/5fQdq
	 KANHFE4Hv8Pu5E7g4eXdQdy0jo6Q7rK4MLbDdQ4AIjan6usdlRUizpSMkggCVhBwuATlE
	 m46ruDP03qvVgKR1v9He9HNaX6FEJJ1YUfDjsKK5i5pRsTtX2l4pyDbJSge78FNCBM8A2
	 MJGkqyfWmx+W0gS0QY2CKthjBwnGoHLebjMFEaMSC81YSh3QXRmd/gWGgdp3ikRyzlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=e8Yua2Fm;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B07F606A31D;
	Sat, 12 Dec 2026 11:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B07F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=e8Yua2Fm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074356; x=1828610356;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MLiQeMtNGglvuGuskyJF9mShMCi5PpJ7TxJFUncLwQs=;
  b=e8Yua2FmNeqx+GrHFOXgzBCJuy6+dW5v01rYGg2SBmCcXHJKsFUZyTzq
   6Qe64TAzzoFUFfGYVJ0I4PKIr+LJK+U/EMiazIMqT7rHD7lkNK8OXpN7f
   cFZVqYXgtpcYsO70DZByjnG/CF/zkIn1a60UMqw/TdWvuVeP/OqB6YRFu
   Te8UE6+IznhUdJDjt9/2A9K09U2HX2ZnFLIGtA/Zcac+zFAVl8b2cCgY1
   JyMssTtxdzkwInM6+faQzB1T68uNhMPWAB8OwaotuHGeZ1N5Eb4ZSxRlq
   rGsUFnNlzcGhQZB+G9VXafjhWv6iZhUqzduxB/1FC5HxeKhmw34I6JKNA
   Q==;
X-CSE-ConnectionGUID: xG0dnMVMTDKPvgB39e1wrA==
X-CSE-MsgGUID: +gG0/7OSTbeB2ZRz4m0v3g==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36465447"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:19:15 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:15166]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.61.172:2525] with esmtp (Farcaster)
 id 0454bf43-27ef-469f-b0a8-aee0a3166105; Sat, 12 Dec 2026 11:19:15 +0000 (UTC)
X-Farcaster-Flow-ID: 0454bf43-27ef-469f-b0a8-aee0a3166105
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:19:15 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:19:11 +0000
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
Subject: [PATCH v3 08/23] nitro_enclaves: Set up the device state before requesting its interrupts
Date: Sat, 12 Dec 2026 11:13:58 +0000
Message-ID: <a71f61bb8d40e987a0938fb42219a477993cebb8.1797067714.git.graf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A nitro_enclaves device left enabled by a previous kernel, for example
before a kdump capture kernel binds it, may raise an interrupt as soon
as the driver requests its MSI-X vectors. ne_pci_probe() requests them
before it initialises the reply wait queue, the enclave list and the
mutexes the handlers use, so such an interrupt oopses the kernel while
it binds the device.

Initialise those fields ahead of ne_setup_msix(). ne_devs.ne_pci_dev
stays beside misc_register(), because setting it publishes the device to
the ioctl paths.

Fixes: ad2b6980d0d3 ("nitro_enclaves: Handle PCI device command requests")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Add the Fixes: tag and Cc: stable (Sashiko)

 drivers/virt/nitro_enclaves/ne_pci_dev.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index af70c9140dfe6..b1ae8a4fdd83c 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -620,6 +620,13 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	pci_set_drvdata(pdev, ne_pci_dev);
 
+	atomic_set(&ne_pci_dev->cmd_reply_avail, 0);
+	init_waitqueue_head(&ne_pci_dev->cmd_reply_wait_q);
+	INIT_LIST_HEAD(&ne_pci_dev->enclaves_list);
+	mutex_init(&ne_pci_dev->enclaves_list_mutex);
+	mutex_init(&ne_pci_dev->pci_dev_mutex);
+	ne_pci_dev->pdev = pdev;
+
 	rc = ne_setup_msix(pdev);
 	if (rc < 0) {
 		dev_err(&pdev->dev, "Error in pci dev msix setup [rc=%d]\n", rc);
@@ -636,13 +643,6 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto teardown_msix;
 	}
 
-	atomic_set(&ne_pci_dev->cmd_reply_avail, 0);
-	init_waitqueue_head(&ne_pci_dev->cmd_reply_wait_q);
-	INIT_LIST_HEAD(&ne_pci_dev->enclaves_list);
-	mutex_init(&ne_pci_dev->enclaves_list_mutex);
-	mutex_init(&ne_pci_dev->pci_dev_mutex);
-	ne_pci_dev->pdev = pdev;
-
 	ne_devs.ne_pci_dev = ne_pci_dev;
 
 	rc = misc_register(ne_devs.ne_misc_dev);
-- 
2.47.1

