Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074076;
	b=y9mF81Gt4s9qDt17ABoHWCo6E3GGWVBO+bI8kkGH3UbQajUbI29eSKfS/vIN1ZlXn0rM
	 xsAV8ULqb0KLLRPunauUkqAJFoFqqoBgsKIitnx1uT8YLBgU/TIQfa9YGzJnMtQ447f9l
	 Ct7kqT38M1v9lq4pUmjOzStPVVWNrtnspkzLXKt5Iij034sLKF7t/IdVI3UWeb5GKN2oD
	 VYLd0kyt7+yibU7zh9YjKx973duIaziI9gshvPamxYoNaATKbJcy3zoS4E2jzaQ8nml8K
	 o87gLMkg40N8OfMngYL9YRv5gsGOKzodrWx3tildZYC+Vp0KJqu4HKrxs0acB1zyXlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074076;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=xSIF7v3Q6U31guIzgDFo6KQVZWXKkt7twleLyEgyezk=;
	b=kNnpK2ZSVom/igHx/ulrU6jOyvaIiZxGkjHAWzoT7Iuo9xjKpNEM9xDwOl2g9qO2gYwQ
	 /SWh3pOpkdkSp6VE8IpcG35vmdd83joWsz9pcoZTkcfr6IgHq6TXd+VYWn0tU6WTPRfey
	 H0amBsnYDkrB4nzeUwIRCUi7uvlyTLvr2fV+/5gKpSrV+EdIDwANXFRWBb0HoJWYyo+rq
	 PLatx44qL/HSBe7ueJq7bI+BPiRAZK3uCOOP7c8y8zn9GMQloKQ0pYMNOsTBL+zVzJSC3
	 xGUtNaq37ykyxyxg1H4k2UqKsag4+KwBLWvLoPl+ctcm6CwrrYZ7bAqUO26N6YrZofg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=V83rBKzy;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFAA606A327;
	Sat, 12 Dec 2026 11:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFAA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=V83rBKzy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074076; x=1828610076;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xSIF7v3Q6U31guIzgDFo6KQVZWXKkt7twleLyEgyezk=;
  b=V83rBKzyVEWfkXohO/5XvX90HIHrQTKL+epFarIvaLTKZoJqmuN2HzPr
   XQKtHRg6HO2imRheLicL3vG3QEjjUtkx0aVriu/jp5NqOJMEkcP3+do7/
   D4OP604pa3lkHuM7916GqV7H/F8NY64j6fFBgLH1+22U28LD6onvOiAO5
   OBcbckjbhWWMH66MRCEJBp6/I4VI2KszXInkamWFxAeVYxpCDtKTgzPBX
   zZZWT6y7SKlbFbmhk5PnOFQ3NiRwKv5/C5ykFnY4y3NQBqhBU8od9uMf6
   Ujrugj1EpJE3moK7hqtBDWxwHJ575mCA7IQFHAWoJf61+bsJW2BEj+zLa
   Q==;
X-CSE-ConnectionGUID: djIfbudpR2e9kyKVeBZMog==
X-CSE-MsgGUID: ZNwdyoRBQR2C2/seBl4bHQ==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36726033"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:14:34 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:11890]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 634b656b-1103-44db-ba31-9d4c321d0f02; Sat, 12 Dec 2026 11:14:33 +0000 (UTC)
X-Farcaster-Flow-ID: 634b656b-1103-44db-ba31-9d4c321d0f02
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:14:33 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:14:29 +0000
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
Subject: [PATCH v3 00/23] nitro_enclaves: Fix enclave release, command retries and the CPU pool
Date: Sat, 12 Dec 2026 11:13:50 +0000
Message-ID: <cover.1797062400.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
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

While working with AI on the nitro_enclaves driver, it stumbled over a few
issues in the code. None of them are out of the ordinary, but they all fix
legit corner cases that are better to have fixed upstream.

While at it, I also realized that the MAINTAINERS file is outdated.
Alexandru Ciobotaru no longer works on Nitro Enclaves. I'm taking over
the maintainer role instead.

Alex

Changes in v3:

  - Rebase onto v7.4-rc6
  - Wait idle, not uninterruptibly, where a release, a slot free or an
    unbind waits behind another slot free (Sashiko)
  - Charge the region tracking arrays to the caller's memory cgroup and
    size them by the regions the slot can still take

v2: https://lore.kernel.org/r/cover.1794820000.git.graf@amazon.com

Changes in v2:

  - Rebase onto v7.4-rc4+
  - Move the MAINTAINERS update to the front
  - New patch "nitro_enclaves: Request write access to enclave memory regions"
    to require write permission when pinning an enclave's memory
  - New patch "nitro_enclaves: Online and offline pool CPUs with no pool lock held"
    so that no driver lock is held across CPU hotplug (Sashiko)
  - New patch "nitro_enclaves: Free the CPU pool when driver registration fails"
    so that a failed module init does not leave the pool CPUs offline (Sashiko)
  - New patch "nitro_enclaves: Free the CPU pool that ne_exit() does not see"
    for a module load that fails or an rmmod that races a ne_cpus write
  - Add the Fixes: tag on the interrupt setup reorder (Sashiko)
  - Clear a rejected boot-time ne_cpus value (Sashiko)
  - Refuse a CPU list that does not fit the parameter buffer

v1: https://lore.kernel.org/r/cover.1794300000.git.graf@amazon.com

Alexander Graf (23):
  MAINTAINERS: Take over the Nitro Enclaves driver
  nitro_enclaves: Release the reference on a rejected region page
  nitro_enclaves: Request write access to enclave memory regions
  nitro_enclaves: Split freeing the slot from freeing the enclave
  nitro_enclaves: Ignore the reply of a failed slot info command
  nitro_enclaves: Retry a command the device asks us to retry
  nitro_enclaves: Stop sending commands to a broken device
  nitro_enclaves: Set up the device state before requesting its
    interrupts
  nitro_enclaves: Online and offline pool CPUs with no pool lock held
  nitro_enclaves: Wait for file operations before unbinding the PCI
    device
  nitro_enclaves: Let the region tracking arrays fall back to vmalloc
  nitro_enclaves: Do not return enclave threads to a replaced CPU pool
  nitro_enclaves: Do not report a torn down CPU pool as set
  nitro_enclaves: Keep the CPU pool when the new CPU list does not parse
  nitro_enclaves: Put the CPU pool back when the new CPU list is refused
  nitro_enclaves: Initialise the CPU pool mutex statically
  nitro_enclaves: Free the CPU pool when driver registration fails
  nitro_enclaves: Free the CPU pool that ne_exit() does not see
  nitro_enclaves: Build the boot-time CPU pool once the CPUs are online
  nitro_enclaves: Set up the CPU pool under the CPU hotplug read lock
  nitro_enclaves: Let 32-bit processes use the ioctl interface
  nitro_enclaves: Index CPU pool cores by sibling mask
  nitro_enclaves: Time the wait for the device to turn off by the clock

 MAINTAINERS                               |   2 +-
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 837 ++++++++++++++++------
 drivers/virt/nitro_enclaves/ne_misc_dev.h |  24 +-
 drivers/virt/nitro_enclaves/ne_pci_dev.c  | 240 ++++++-
 drivers/virt/nitro_enclaves/ne_pci_dev.h  |  47 ++
 5 files changed, 885 insertions(+), 265 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.1

