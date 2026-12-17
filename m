Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518714;
	b=hGGlgx5vNx89X02p2DqDkogvF3FpiCCGiYYwz1HG2z5jC6YNzqV+ZEOnUXBcDyXoI2b8
	 pzvWMtalgrjG6Cf4eTKjYLCf3Ryo/q+20DsGvTmskDzBg/gUR/GEDX+3UYv/sXbRMrO5P
	 xBtRnUoZTxZXQJjsUf9sol5TsOWzpYqMh1ZoujvTLNxnTTkcfx2XCdD6Rf+yohgFvvuwA
	 NNdPmCdohjcvr0sOqRFRYAUczQCUvQwDEMNiVl59YdBdePkeRk7usFTYEhwi6/24Q4BnU
	 cu9KP+o9WeDFbTuQJQe729tjLH4MayWEpiylfRKURbiHPP7CwIMWxLOYAhcSwAroyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518714;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RhVKTt38SjE/qZFxIk2+l4TkN/rciXqGw0p+ZE76ObA=;
	b=hxZKojI90wSserO642blM37EGyZavlUfLsZLNfvrLFMkd9yqP/MHYlbQnWl2DGcCPetP
	 KbduL44CUcLGLmO3sKsrv2jTgKe9XT5CJFGFl39Mf6AYFbRrwYryhzzCPNXDfZvkewcCu
	 0XXCWkCE7BJoPDvRTpCgnW/H3wd7VjOmUCSn07w/NN1tp2vwBxELh1dP5w2YEDw3mCzhd
	 afa1DzSabyjHUDzwSJZNSAciWe/c3wXNas+tdiSHUm4PgQzwn1jc8uFcSsEuy3UqBLCJ3
	 Zx3noUFVUd1FKNTSLovgF5y7dUo3aPyRjgvvz60K9hchWO7VHZUzPde9QOGKOHqm8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hGNWxlpK;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E1A606A331
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 14:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E1A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hGNWxlpK
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797518703; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RhVKTt38SjE/qZFxIk2+l4TkN/rciXqGw0p+ZE76ObA=;
	b=hGNWxlpKNUj6JDhEAAaBg+CVfdUnu33hbu736Fgt4oguJ/KSKPYv5StkYMo5dS+73XvJ+7UT4JxKBQNDWQyekHyr8EH8SJsZuWGTp9bH570q+ioNVzdwyqzkkQraD+AG1YR8Lhy+TIz4Qd+IfuXcTbb5S6orYEwLEJdzoTQlb7c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R801e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XHbphSJ_1797518652;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHbphSJ_1797518652 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 22:45:02 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: seanjc@google.com,
	pbonzini@redhat.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>
Subject: [PATCH 0/2] iommu/amd, KVM: SVM: Recover vCPU wakeups lost on GA log overflow
Date: Thu, 17 Dec 2026 22:43:42 +0800
Message-ID: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

The AMD IOMMU GA log is a single 512-entry ring shared by all VMs on
an IOMMU.  On overflow the IOMMU discards new log entries, but it
always updates the vAPIC backing page IRR, so the pending interrupt
itself is not lost.  What is lost is the wakeup notification carried
by the discarded entry: a blocked vCPU is never told to wake up and
re-evaluate its IRR, and restarting the log does not recover it.

This series recovers those wakeups:

  Patch 1 (iommu/amd) adds an overflow notifier so the IOMMU driver
  can tell KVM that GA log entries were discarded.

  Patch 2 (KVM: SVM) registers a callback that scans all VMs and
  wakes any vCPU whose in-kernel LAPIC has IRR bits set.  It must be
  applied after patch 1, which exports the registration symbol.

A related fix, "iommu/amd: Wait for the log to halt before restarting
it", has been posted separately:

  https://lore.kernel.org/all/20261215131618.3120610-1-guanghuifeng@linux.alibaba.com/

It fixes the log restart itself stalling silently; this series
compensates for entries already discarded.  The two are complementary
and apply independently.

Patch 2 touches KVM code and needs an ack from the KVM maintainers.

Guanghui Feng (2):
  iommu/amd: Notify KVM when the guest APIC log overflows
  KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows

 arch/x86/kvm/lapic.c      | 42 +++++++++++++++++++++++++++++++++++++++
 arch/x86/kvm/lapic.h      |  1 +
 arch/x86/kvm/svm/avic.c   | 24 ++++++++++++++++++++--
 drivers/iommu/amd/iommu.c | 31 ++++++++++++++++++++++++++++-
 include/linux/amd-iommu.h |  4 ++++
 5 files changed, 99 insertions(+), 3 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.43.7

