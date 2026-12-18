Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605968;
	b=v20Qcgjf9Skn8dVS79uoNs+wbt3SHiRiObjEiyzqWMu6O41Tzn9qNGNcp4QL9nb98YFR
	 gIrRpO9XPAqKqZoq7cirALf+In+OYoQ0wTJxobZbHLQt8gQPi9HWT9z++odFz0ggXZYeu
	 rfFuO4IXsqXRfxPQvJQlek/4OAPVpZ7HdL0LYtcsM4h53TA5dvG2QYNm+2IOl860zHcfl
	 tIT5hX6HmVxV9cd4yUdV0wt6acJwnOPQAX96SYGzDzRKBSTeigYmAH+6AAxaNIqIeacy3
	 pahRrAjft8YWkJ59NRgXQn3lZLIL+UGnImJ0ULhLiIc04YbSHC5xRIJpfOpx7N0ixqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605968;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BXNmetsPXakIM4eEaBmMwqFmYwWt4JTRaZHlwr1RNjM=;
	b=gwlSK3FJoEI/bWRS5bbLfsn95nbt7Xjtau6n7b0TxkbBqNE9bTf9aJrFtFe/oX9acf8Z
	 obiBkI69yWG2827T0ddQt87lhsaYKWUHeTaPGMXzvmF/mYSvjr2DqeM4C8EP2H214JHU8
	 /bllqzg7mT7AQTcAEt6evvwSOACVQbBY48y1bOE43D9f5bdHoqy5YBgWM9MdN5xcL6DWC
	 jXY3/XuTkrwHTFKsGnDtoEmD+iqwtbm5Sjdl+pdjsrLf+hu7MOqhdvIVX/u6xQeoMjxgU
	 mNxdX4KnmZ8cJGno02q5EO6rHe96+5iog3MRf/Ue14/le7vkH4o+KCyiatGAZWXg5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PRvg8dxm;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E91606A32D
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 14:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E91606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PRvg8dxm
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797605956; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=BXNmetsPXakIM4eEaBmMwqFmYwWt4JTRaZHlwr1RNjM=;
	b=PRvg8dxmC856JdaQO7WuZVHz0GYnxFuwR8OIfvg+2QVj83dAGf3WRbb5B8+R8AjBZxyPmdOiMHXhysa4EcloX/ylLVGZ8b3XsiyVjGlKWS74J6unvOZXuvmGyOWfpyDWZU3Lyo7CXBV10SXz5PAs4hrxfSak0W2TXl4w6YDjA+c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHeoAPO_1797605944;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHeoAPO_1797605944 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 22:59:15 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>
Subject: [PATCH 0/2] iommu/amd: Fix log IRQ disable and stale GA log status
Date: Fri, 18 Dec 2026 22:58:32 +0800
Message-ID: <20261218145834.1269554-1-guanghuifeng@linux.alibaba.com>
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

The AMD IOMMU log interrupt status bits (EvtInt, PPRInt, GAInt) gate
MSIs on 0->1 edges. Two problems in the current log handling can
silence a log permanently:

1. amd_iommu_handle_irq() clears the status up front and drains the
   log in an unbounded loop. Under high-rate logging (e.g. AVIC GALog
   entries for non-running vCPUs), entries arriving mid-drain raise
   intermediate MSIs that count as unhandled while the previous
   thread callback is still running; the spurious detector eventually
   disables the IRQ ("nobody cared"), permanently for a dedicated
   IntCapXT IRQ. The unbounded loop can also keep the thread running
   indefinitely under a sustained storm.

2. GAInt and GALOverflow are only cleared by a system reset or an
   explicit W1C, not by toggling GALogEn. Neither
   iommu_ga_log_enable() nor the kdump disable path clears them, so a
   stale GAInt suppresses the first notification edge and a sticky
   GALOverflow stops log writes without ever raising an MSI, leaving
   the GA log permanently silent after takeover or kdump.

Patch 1 reworks the handler into bounded batches drained from a tail
snapshot fixed at entry, keeping the INT bit set for the whole batch
so no intermediate MSIs are raised, and re-running the thread via
irq_wake_thread() instead of looping. Overflow bits are cleared only
by the restart path, which runs in the same pass; if the readback
still sees overflow, another pass drains and retries the restart.
The existing ERBT1312 readback is kept.

Patch 2 W1Cs GAInt and GALOverflow in iommu_ga_log_enable() and in
the kdump disable path, matching the clear-before-enable step of the
overflow restart flow.

This series is based on Linus' master tree (7.4-rc7); the exact base
is recorded in the base-commit tag below. Patch 1 leaves overflow
clearing entirely to the restart path; neither patch depends on any
other unmerged series.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>

Guanghui Feng (2):
  iommu/amd: Fix spurious IRQ disable from high-rate log MSIs
  iommu/amd: Clear stale GA log status when enabling the GA log

 drivers/iommu/amd/amd_iommu.h |   2 +-
 drivers/iommu/amd/init.c      |  24 +++++
 drivers/iommu/amd/iommu.c     | 166 +++++++++++++++++++++++++++-------
 drivers/iommu/amd/ppr.c       |  18 +++-
 4 files changed, 173 insertions(+), 37 deletions(-)

-- 
2.43.7

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
