Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906348;
	b=Mv9u2UFM+25zcStIX41lEg5kzZE7t7Ub4YX9eKyFp3+e6LGW7W9PYJCm36Ga/z54q3DL
	 6dRazBRUhb4NDn56FmDxo9/yXp+id0L+6rIQuE+/M4uKGh4f54F/cOc/bWfU8r36eFAtg
	 RzfC2SDTfyMAAoBDVSTvX6kxep7o1/L+vlyoDagIP9tCqm87SE+4yjW3HNnWQ+4dvSeph
	 BsBhThf4FSnRy1DS1f3PSNADpSSejC0tGiWGzbvzI2649amkDITCTVxuj12lLtuKzf4oP
	 HGHkhZKCoHPqs5FeKQKSc6N8JfR7WzOupbezkXgUdo2eKVjOgSIaEB3I2fOOmjng0zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906348;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GRiN1nBSApEV/v+Wjf5d5slL0vDeHTvJV05dtF73eCM=;
	b=ccjc0sH8Y+hrQP6kIB5bxPaDF21UC8HaYzOC1hpzNFI1yzdaBgDRDcpSKFpwBe4eicp7
	 i+TACc7KknKaEben+4cqFknT43UtRzRZAH1AjNUoKshBu+siaNGESb7rydIutvN/A0XRh
	 UAQ47sbTvxySU1fg9xHldqucKQHdsL8OI6o33hTVoFosejVPtGXQopYIDqwQi/JTDzBHJ
	 chjQUkO01CXytHcH0/I5BPlD0S3tFMckvJ1Vnjx2sg2T9xf0I000L72OyB4JEvDs3okSn
	 t/7xIMea7TZdsLluiYXHTGXV/auVTMbXATKSCOonuB0O8wvFdeFtDPdxetJqz9DOsNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kdPgkgZa;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF51606A31A;
	Tue, 22 Dec 2026 02:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kdPgkgZa
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797906339; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=GRiN1nBSApEV/v+Wjf5d5slL0vDeHTvJV05dtF73eCM=;
	b=kdPgkgZaNaYMiyOVU8xoCqrrDKGI2Wkec4mnSMyJmZ9zwf1NRrEds1ZSiMOGd+GyAPyZQN/i/FrB7VeBvG0SUSZYaJbgFeuO4NNQXeBjec/bi6GGDyeuHTQB9XUhv/XfUYiCcmmtFENIA+YT5E4RJ5f7FMaA9vtlgXsB8C/tjqs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XI0dMcX_1797906326;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XI0dMcX_1797906326 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:25:37 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Cc: bhelgaas@google.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	nicolinc@nvidia.com,
	kevin.tian@intel.com,
	jgg@ziepe.ca,
	peterz@infradead.org,
	mingo@redhat.com,
	boqun@kernel.org,
	longman@redhat.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2 0/2] PCI: Block IOMMU activity during slot and bus resets
Date: Tue, 22 Dec 2026 10:25:22 +0800
Message-ID: <cover.1797906038.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
References: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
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

This series blocks IOMMU activity across slot and bus resets, restores
configuration before re-enabling IOMMU activity, and excludes topology
changes while the reset scope is being used.

---
v1: https://lore.kernel.org/all/20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com/
Changes in v2:
- Hold the rescan/remove lock across the complete operation and support
  callers that already hold it.
- Establish rescan/remove locking before waiting for pciehp reset_lock.
- Restore configuration, then IOMMU activity, then driver reset_done for
  each device in parent-before-child order.
- Check virtual buses and reject VFs and PFs with enabled VFs before any
  physical reset. Enabled SR-IOV configurations are not yet recovered.
- Precheck all slots of a multi-slot bridge before resetting any slot.
- Preserve restoration after preparation or physical reset failures.
- Add direct production KUnit coverage, including public slot/bus entry,
  physical reset counts, failure paths, lock reentry and a deterministic
  pciehp lock-order concurrency test.
- Correct the KUnit prompt dependency for KUNIT_ALL_TESTS.

The AER pci_bus_error_reset() path uses PCI_RESET_NO_RESTORE and remains
unchanged. Ordinary function-level reset paths are not changed by this
series.

Validation on the current mainline:
- Non-RT and PREEMPT_RT images built with PROVE_LOCKING, DEBUG_LOCK_ALLOC
  and LOCKDEP enabled.
- PCI reset KUnit: 9/9 in each configuration.
- pciehp lock-order KUnit: 1/1 in each configuration.
- No lockdep, WARN, Oops or panic findings in either run.

The tests use QEMU and controlled fake topologies. They do not claim
physical DMA/ATS/PASID validation, enabled-VF recovery, AER no-restore
IOMMU integration, or target-hardware remove/rescan coverage.

Qoder assisted with analysis, implementation and validation. The human
submitter is responsible for reviewing and signing the changes.

Jiangtian Feng (2):
  PCI: Block IOMMU activity during slot and bus resets
  PCI: Add KUnit tests for slot and bus reset IOMMU handling

 drivers/iommu/iommu.c            |   5 +
 drivers/pci/Kconfig              |  10 +
 drivers/pci/hotplug/pciehp_pci.c | 114 ++++++-
 drivers/pci/pci.c                | 170 ++++++++--
 drivers/pci/pci_kunit_test.c     | 528 +++++++++++++++++++++++++++++++
 kernel/locking/rtmutex_api.c     |   8 +
 6 files changed, 814 insertions(+), 21 deletions(-)
 create mode 100644 drivers/pci/pci_kunit_test.c

