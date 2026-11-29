Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976800;
	b=a+wKpUhh0IHdOnlDUHSHwbt+l2h7S4QCLnxehKXz1RSzTR89cyFtxbNPL4K6rWat+F6X
	 8nigwnGVmQ/fh120vVl/0Aafk+Yt0O6cG6mY34syTdfv1e83hBAIB4DE68eI23rwYaed4
	 +ro9BqXpu8y9/V3x7eLxj3bbJh8hCxLxrxv9A/+dn19d2lLta02Lf6bWB+HKR1tINKNaF
	 oIOIDvSxZegz81hXIdzMWwsdq2fFanAFg4zFoy+dC1xBC218/ykbVwWj9rrKbWE326iR2
	 wEJyCy1DeBjFGg2pTftdK0RmE6GtTMHtaBBxBSAW06RNNNvwgt120fkKJTUv3gHhAVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976800;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=7o+or8w+7dGdRlf2BK3Xkfbb0vwtYl/vdJSVwVE8snw=;
	b=MKXVCOwbeeihNFczf+xOX1i81rHbsJTf5GPyfC/hz3+Ql/05uxPjgcfJJhLNjtNTuyYH
	 nG2SQxKREZ66RigNvpqWKhUy0qyJLWxVZKnTzHQWXFWiC8xQRWsOo+cmCwx4BnzYgRnA3
	 x5pOIhnPe8bQRTf53KOkg716M8MjJQ+iwAia3Veh8RXR2+u9xq6a2beakvA4TaqC4HCQR
	 HqBXYNN7Qx1K39fcxE9xqK4w4npM7FV0H+WcCs0npolOSFyKYEcZ8qNoVofkOkiSISP+P
	 +oF6XMI9lg0JIt/1Roq2QHtCS8KzkgPYrFx7n5kC0L8VUyymwM3Tda9WcLrWziMFhdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=fetCzOAu;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70722606A323;
	Sun, 29 Nov 2026 18:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70722606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=fetCzOAu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976799; x=1827512799;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7o+or8w+7dGdRlf2BK3Xkfbb0vwtYl/vdJSVwVE8snw=;
  b=fetCzOAui5g5t2dIoDeFAS2PNA05bgq4KexRqJTzYzu/We8xP3JBHLa6
   Nuf9bklMwXF5EKMk3dVv/4mDoVeewpLCyc5yLrKWBkmnd7flnq00HsVKG
   P0uKgwSrI6SDw11a8NYpDh0K+NAIQCKg/99GG87aGedJww+lA8ppoSTJm
   LWts/RAA+8AAC8dFobeADwqpGs/y5aSFbJNmbUADvhUa+jtIhwIPorz6x
   7enOHyTDlEmEF6k899hIgjAKqW9TM8AXneZggO58XXSRJG/41LovBffj6
   FyzchBgWWdzdw1yTiWY+4WKRt6xptE+1BtLlrUGJsCBPSLaDoi3+zPmB7
   g==;
X-CSE-ConnectionGUID: HkD/Hy77QgeDZ50MsnsWpw==
X-CSE-MsgGUID: g3DVQ4A1SW2DZGlMWKVtaw==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35472699"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:26:39 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:17042]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.42.230:2525] with esmtp (Farcaster)
 id 5ddf7b3e-c9fb-42a2-8c77-8015bf86282e; Sun, 29 Nov 2026 18:26:38 +0000 (UTC)
X-Farcaster-Flow-ID: 5ddf7b3e-c9fb-42a2-8c77-8015bf86282e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:26:38 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:26:35 +0000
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
Subject: [PATCH v2 08/23] nitro_enclaves: Set up the device state before requesting its interrupts
Date: Sun, 29 Nov 2026 18:21:37 +0000
Message-ID: <6996fdeee2f5acda5c1a07f1d97cc83af9b6f0a3.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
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
index 70fda4d29891f..d2c430d10758f 100644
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

