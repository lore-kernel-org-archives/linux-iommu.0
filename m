Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122106;
	b=0pWv/CY5aE9Z/M/c12dOFwQGjEOLnQsbPmUaVk5g4sp2YvR4ZNFheSQ4CbPjhzYsXNS1
	 zagxxtUsFbpNPU5PBdXlVUSLRwmOV/DXe+Jw5BO9wfhVFdAclY12XK8EHZxatKww+Q4+8
	 vSYhAbAhMHbO7iWqEqHikqEuYZ2lumKnKTqciv70Lc2I5ZjcI2E+AnIXA8UIbJrFGRrjk
	 X/i39fJsqgvT5JkgSzyHpwkw/6TFuoVLEs3Ip1JX473ZZF9A2k9NmgVw0/1IvuINjUVHi
	 MwA9XAp43Hj7eI1OXBvERYfvXrMr9IUbPQViZmRrDY9z9rpmnr3uAcoWbYuadIYhd/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122106;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f6N/lE5qHFcQEhJn6e0rLzePHc64SPs/jr8tGSM5c1Q=;
	b=drgPjySc17eKrFSYWZlHho+FfmZDJQk4J3pdVRzKlk0hC4CRAWpNL7qmBBFkGIFFTwvJ
	 kSXpBx2oy8YtFrY7aBe8xPADcQmOx8KW2ZU9dVMMZ31MuynAIUJvVHhrwzh/SQw+1GLm7
	 jJHGec65LhRC5o4RU7IEpSGy39vWtVV7Kmd8MajXikko0EhFWiG5bKIev3KFF06zUcN5H
	 eab1/78BLfH8UcJ0bOE4vYctQAYYQen4clrwqnnGi+d9fEXOHDHHHosRhrix7pS/Q+pSB
	 dRwLM577MvJLx3luIfM8yYpbkX70/vqk/Ek+OlRs3DySAK9wDDP04WflRTxGqsqCNAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jegGsEog;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62600606A33D
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 14:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62600606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jegGsEog
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798122097; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=f6N/lE5qHFcQEhJn6e0rLzePHc64SPs/jr8tGSM5c1Q=;
	b=jegGsEogM85R4FU1ZkjV/C/Oi97t7u/RbtOpXSrvTIgb/P7IfU3NCNm+0oiQNg4hkdsm8bMjJ4OsqVrj0WjKDefgFJ863qIWpNM77YKBXzOXRZAsVgD/VUYY0djRW9OdfqkvXzQt4f+3y8cFvovTrYEyh7uL6tG2PS6QDCX6Sd0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R241e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XITJp4p_1798122086;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XITJp4p_1798122086 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 22:21:36 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: sarunkod@amd.com
Cc: bp@alien8.de,
	dave.hansen@linux.intel.com,
	guanghuifeng@linux.alibaba.com,
	hpa@zytor.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	robin.murphy@arm.com,
	seanjc@google.com,
	suravee.suthikulpanit@amd.com,
	tglx@kernel.org,
	vasant.hegde@amd.com,
	will@kernel.org,
	x86@kernel.org
Subject: [PATCH v3 0/2] iommu/amd, KVM: SVM: Recover vCPU wakeups lost on GA log overflow
Date: Thu, 24 Dec 2026 22:21:02 +0800
Message-ID: <20261224142104.411607-1-guanghuifeng@linux.alibaba.com>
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

The AMD IOMMU GA log is a 512-entry ring shared by all VMs.  On overflow
the IOMMU discards log entries but still posts interrupts in the vAPIC
IRR.  A blocked vCPU can miss the wakeup carried by a discarded entry;
restarting the log does not replay it.

This series compensates for those lost wakeups:

  Patch 1 (iommu/amd) exports an overflow notifier and calls it after the
  GA log restart attempt, unconditionally.

  Patch 2 (KVM: SVM) registers that notifier and uses delayed work to
  scan all VMs, waking vCPUs whose in-kernel LAPIC has IRR bits set.
  Apply patch 2 after patch 1 (it references the exported symbol).

The restart path itself (polling the Run bit before restarting the log)
is handled by the separate series "iommu/amd: Wait for the log to halt
before restarting it".  Patch 1 here only does a best-effort restart and
compensates unconditionally via the notifier, so the two series are
independent and can be applied in either order.

v3 changes (see per-patch changelogs below ---):
  - Patch 2: reuse kvm_lapic_find_highest_irr() instead of a private
    backing-page scan; with APICv active irr_pending is pinned true, so
    the helper also sees interrupts posted by hardware.
  - Patch 2: round the early-retry delay up to whole ticks
    (DIV_ROUND_UP_ULL(remaining_ns, TICK_NSEC)) so the first retry fires
    at or after the deadline instead of a tick early.
  - Patch 2: check the worker-owned deadline before taking kvm_lock as
    an exact pre-filter; the authoritative sample and deadline update
    remain under the lock.
  - Send as a new thread.

Previous versions:
  v1: https://lore.kernel.org/all/20261217144344.508071-1-guanghuifeng@linux.alibaba.com/
  v2: https://lore.kernel.org/all/20261224080719.180959-1-guanghuifeng@linux.alibaba.com/

Patch 2 touches KVM code and needs an ack from the KVM maintainers.

Guanghui Feng (2):
  iommu/amd: Notify KVM when the guest APIC log overflows
  KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows

 arch/x86/kvm/lapic.c      | 61 +++++++++++++++++++++++++++++++++++++++
 arch/x86/kvm/lapic.h      |  2 ++
 arch/x86/kvm/svm/avic.c   | 50 ++++++++++++++++++++++++++++++--
 drivers/iommu/amd/iommu.c | 31 +++++++++++++++++++-
 include/linux/amd-iommu.h |  4 +++
 5 files changed, 145 insertions(+), 3 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.7
