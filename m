Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099693;
	b=VN54I7BHPlCAyoTB0+pY/L2BJ3ZPN4XDYu2/5AsxaABOx40gW5LMrXdLKlJaHID2HrLx
	 RCFzT9AzM8W6pN0TF6MTXvGfuHd96V5WldoIQU4xQzFs6VV9k4bgSiiIsiJSXYxIP458s
	 o0HKsi7AOvlwLr+iVJ7OCK0jT+itQ9Xp4BrmKvnfUE085vKMQjcc9BoND4PsisNBtHt8V
	 bh+r4twXMTLCuCujGzGgXzdtq2qroBNJOoXrnp+q15m7CvylGLvquJaN7gskTNJyer4++
	 JwAiriN0HPV8BwDtmsp2KDCgbWb9SXQqpz0B9b8IBdvINGHKsRl97g5lH1y97cy2jUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099693;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L95mUZiGSozCZtLPDIRnfpLigQfHGL9RdAsY532z834=;
	b=ALsevvsnEMzGjq5q45SC3BuXMGDzPQGC4mlPHTLOQz6Xb541E16IbHg38wq5+VR8j8OF
	 ouRytL8s8/xzC3pSeN2d854+BVqDVgX/Md96wW0p50aYHxA+NZJBr+9t40UqzwWEwbMhe
	 kT0us0+Lc8Z4Pmk5wvfhw7dZO0QnHtAae/+CgtReyiFfm8jRtCDOFKNZP9CuwgpNm+4I1
	 BZ2rnhV1TeR+lYOmjdRG+si3IUNH83qZgWi6xPhTAYEoXIL0lafTICeZW7ufF1BgDcCbR
	 eev0GgibxGlfk0eW3QDrKA91MoTYPGGzCN99PixP6i+bpwEoSSHO/kw3iKHiLfIlxZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hOsCg5wN;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61AC606A321
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 08:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61AC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hOsCg5wN
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798099684; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=L95mUZiGSozCZtLPDIRnfpLigQfHGL9RdAsY532z834=;
	b=hOsCg5wNU0iego+uJ2mh2Vuu4DySFdyVZ0WTMI152TQC08tqU/fxu9HPC9KcEnJupplKUQf9wrb+Nmv4h4k19Lgga5TkBdjusYy3uSXS7DIWhTbOt3a4DDf/sOEU85/hu0umEuaOxELFIE6airFRqFirS4lHD5+uXXIxyWlF5UE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R451e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XIQNJqg_1798099672;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XIQNJqg_1798099672 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 16:08:02 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: bp@alien8.de,
	dave.hansen@linux.intel.com,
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
Subject: [PATCH v2 0/2] iommu/amd, KVM: SVM: Recover vCPU wakeups lost on GA log overflow
Date: Thu, 24 Dec 2026 16:07:17 +0800
Message-ID: <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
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

v2 changes (see per-patch changelogs below ---):
  - Patch 1: move __rcu onto the pointer type to fix sparse address-space
    warnings (0-DAY/kernel test robot); add Reported-by/Closes trailers.
  - Patch 2: rate-limit scan admissions under kvm_lock (100 ms minimum
    interval, worker-owned absolute deadline); document why blocking
    state and APICv are not hard filters.
  - Both: simplify commit messages.

Patch 2 touches KVM code and needs an ack from the KVM maintainers.

Guanghui Feng (2):
  iommu/amd: Notify KVM when the guest APIC log overflows
  KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows

 arch/x86/kvm/lapic.c      | 61 +++++++++++++++++++++++++++++++++++++++
 arch/x86/kvm/lapic.h      |  2 ++
 arch/x86/kvm/svm/avic.c   | 48 ++++++++++++++++++++++++++++--
 drivers/iommu/amd/iommu.c | 31 +++++++++++++++++++-
 include/linux/amd-iommu.h |  4 +++
 5 files changed, 143 insertions(+), 3 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.7

