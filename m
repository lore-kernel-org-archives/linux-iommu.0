Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940874;
	b=f4MgvmJ4AAW+pkXNjWZWF47WQD61o3BNNaNjBhK2b5QeH4Lh672Eg27E+9mXNZbzYpag
	 semDl9HYq+SRqGAE2SM5bB3TGQN3LaIxLxQV99CxPOHCZU8YI9dEPa3lCZS58V73pxUHv
	 hEjfZ9TI9PqJws9EoCTfEA9QZZ4qRCxysOxTCMYPv6D04XEhETYGPhMFwUJEt6ZWxbloU
	 3YWLMvcgqh20tK+Y6XTIYBZcFwd0C79RAqsM+ZI40C41j6cE7DYy/4sqR1MNz33CbUMPY
	 CKkbxBL7Wm+LeKs1sqfo4gMzWvP2QMbWPzSya+fsnxw3cy70y3A8CqcNAhSvtXGl4Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940874;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=ShAkqLEKmdZtQoiGtnaL4OB3wgg81DEqq2J+AqhOUfg=;
	b=CKhb8VqEM2nOCdobk0t8mNU++YXZB+r1PDhmhwUiVYWXx2ATSDkx33b4dq2EfLov7MpL
	 F6ffkO6av/RmpJZuV3Qn2W2RqUQj6d+o/MC1Sbu27xuERP/d9UyaXeYyYVk4vn3jHwOcf
	 LL33+iZuLAECOeMP3A5fSOX+0Qh28oN4KFK34ZL9r7oCTP1nMozEZTsCJuatN1VObtC2/
	 0G1W6cwLs/D9dv6VwasxnICxCb3QKybytazPhQMIe3gG1BUQ/qYLB6wp2OwqSbYN6DTEI
	 UoDaW5SCXAHSZWwgpldpyUbkIChwhQE95UpTEuT4OlT4iHxs34s7/DEcWg1qb6fD0gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6ECDF606A337;
	Tue, 22 Dec 2026 12:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECDF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8Cx+9GFZiprtTcrAA--.11939S3;
	Tue, 22 Dec 2026 20:01:09 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxe86DZiprjVFAAA--.59352S2;
	Tue, 22 Dec 2026 20:01:07 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	loongarch@lists.linux.dev
Subject: [PATCH 0/5] iommu/loongarch: Add LoongArch IOMMU support
Date: Tue, 22 Dec 2026 20:00:52 +0800
Message-Id: <20261222120057.2134283-1-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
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
X-CM-TRANSID:qMiowJCxe86DZiprjVFAAA--.59352S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

This series add IOMMU support on LoonArch platform, currently IOMMU
hardware only supports 16 devices and 16 domain IDs per-IOMMU device,
IOMMU is mainly used for VFIO device pass-through to VMs with
IOMMU_DOMAIN_UNMANAGED type.

The first three patches add the IOMMU driver itself, first the core driver
and identity domain, then paging domain support, and finally the page
table mapping operations. The remaining two patches add Kconfig, and
MAINTAINERS for LoongArch IOMMU driver.

Bibo Mao (5):
  iommu/loongarch: Add IOMMU driver core
  iommu/loongarch: Add paging domain support
  iommu/loongarch: Add page table mapping support
  iommu/loongarch: Add LOONGARCH_IOMMU option in Kconfig
  MAINTAINERS: Add loongArch IOMMU driver entry

 MAINTAINERS                      |    7 +
 drivers/iommu/Kconfig            |    1 +
 drivers/iommu/Makefile           |    1 +
 drivers/iommu/loongarch/Kconfig  |   13 +
 drivers/iommu/loongarch/Makefile |    2 +
 drivers/iommu/loongarch/iommu.c  | 1169 ++++++++++++++++++++++++++++++
 drivers/iommu/loongarch/iommu.h  |  170 +++++
 7 files changed, 1363 insertions(+)
 create mode 100644 drivers/iommu/loongarch/Kconfig
 create mode 100644 drivers/iommu/loongarch/Makefile
 create mode 100644 drivers/iommu/loongarch/iommu.c
 create mode 100644 drivers/iommu/loongarch/iommu.h


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.39.3

