Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796265483;
	b=lHgNetT5kAprAvFKtD1j3uFWskDfFZs22LOVcAfMQqjmvscozcb/3M20WrwCK9XQymPz
	 XKmT8DZ8MoA0S24Ldg1R+34MBZD+kCY4Y8ln6ppdQvaaAXea86hRLSlZ0c9HEpqPqhAfy
	 i2a2V3DIvPv9nNJY1LEQZfhjrvKEmbrfe0wr15GvPJmqBV9s5yLLnvpTIpT5PfAsKQely
	 RuZyeYMIMk0r+rOaj3UYkC9W6GPfQa1p5p9xZyOjNh7orUzPCmTwIQeHTaiZsD+uD5vdc
	 Wf8EU6EpS9K1nXIadTpjuGeA4su9SZRBcSX5MJ+OS7c2NQ7uwcOsp3EPukKUgCrCy5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265483;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZtgO1bzT7DtW9MQoD51KKaJ+CbS7E94tVpx9TVFVS9g=;
	b=3TAxjoljRRHfBBWRqkulewYXPpVqwk1FgGa65QZuFxcApeyR0HDXLpSA5jI29+vLmkDR
	 StJ1Dwv9yRLdXYQMsEgmdjjAQ/yCEu9nu/CrmUiKK/LG8gyDgfDs1g/g+lfCvRohL/BtG
	 rKXGyCixmZHuUjlMdxGA9E85pgaV15GLEZX8ofN4QVCrLh58nEgPtZ40FeLm3/tEV1E8i
	 8J2+8NH2ReVC5Ok9bdTThwCaRbnKDNfmhxOYYjtKnuUYB8mY/jrJV4ed9aC7EbvQsc+Gf
	 TXd1itAKKccutA5lUeXDK+zZ8JqtX05XLfvGzdEhpSRg+UkJoWoUhyz+LeGylU+F3Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7x4S0vm;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CB5606A332;
	Thu,  3 Dec 2026 02:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7x4S0vm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796265483;
	b=Z+wJQr/f/50UDlgg2CsMM0CtDMHLWbO1x4kzkg+dMi9KWBEvLns6OjbdaNJb7IExeJ0S
	 /V1bZs8IxXfrz6ttciy3cAOaRBip115JZLUlU0qL5bIG+/faOLm+9VCrP4L+cWP5eCi+N
	 32DchzmisK+WEY1LtBl9o8tNZqbRec6sj+WXxBes/1qXPgybcl+CYcdN9F5CbgPKZx9T7
	 6u6KvG1LUlrbXds6EaQA73A2SXi+59qgEzzPenW9htyVFY3stFsKvunGeG+dbUFIECp7F
	 wjyHvi4ncsQ2hI17ETMeNzFPEX3TJHYZ9uNIfmIeIHuimeoJLtKE6XSK9oAb2NXfVZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796265483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZtgO1bzT7DtW9MQoD51KKaJ+CbS7E94tVpx9TVFVS9g=;
	b=wznYgUR8jWYVEdPLYkpDsN0jo4YEFWfIOCU1/sin0K+C9IwqH9ki1M8H+yu9XWtK0nQ5
	 +9Ll6vFUn3W9GHDpR/u5NDpgdWVelXM5YIwj0f4n09xLi1pfxPi1D/KNXy2V+j7vdUy3B
	 7yldk3lY3RA9lMvPD/c/a506DJWLZKgQUGZZCmlLLmn2u4gU8KemSfWLzwwOAsJdNmbRr
	 QqswJidEJ2ACWu/RtAijDPIRV1KV2mlJVmbdUGPJXfu+OeX6VTYABz0DWKHASXrv49HVI
	 FiY541L7CXcYd5lLLcZZikp/z0yPF2tRQDVnuajK8AGdeNht0A/kP7F/Cpj1kiDrUsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF82E1F00896;
	Thu,  3 Dec 2026 02:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796265483;
	bh=ZtgO1bzT7DtW9MQoD51KKaJ+CbS7E94tVpx9TVFVS9g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G7x4S0vmcqg2VM1L3aDFhRsgGWO/7+yK3BajyCdPDlLh3RIVwtEhqGOda+W+8Mg9e
	 nJz1yr1mfpMlIC2AwWUA0jlffIjQmIZapc9eTfZxREJMw9zntrBlC0EAvxXvWXYFvZ
	 8y4yO5OYSf+6MkSjLKR7nZotMemv6/WyUR6XMTuNRVQuSt6eKI9U6tC48634ZsaAJq
	 5nE2Ifv34/u4bXD/hdXCpvCYq2ANX+uoDPaUpKcmsNAxdWDb6m8MAP4M1DaCz2AnOK
	 oXlCdmSgRdfO6f9gmbprIvEp8i8e/fsBwqy1g4kD+/0Y1zpgZOZp/Hi/kSlaQKObVO
	 xE5atapjJlBQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6602C4F76D;
	Thu,  3 Dec 2026 02:38:01 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 02:38:01 +0000
Subject: [PATCH v2 1/3] iommu/rockchip: Rate-limit the page fault reports
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-iommu-rockchip-faults-v2-1-40e11e3132ef@gmail.com>
References: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
In-Reply-To: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796265480; l=3331;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=CNBQuQTHum8IDY8YacM9SpJ1V4j4NbE25qrUaFiL7h4=;
 b=KU8DKhYU/B+E40/w85NsnJsyNfxbn3RcQWiGPbUECQGkzoSM9RStqnSFQCUwVTQeMRC3yv54R
 c/EZLyo94YpAjqSqISXSg0g+6FHIz2P4mO+SWK53DRDLUIj1oaSutOF
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

rk_iommu_irq() prints three lines per page fault from the hard
interrupt handler, now with iommu->lock held. A VEPU121 core on RK3588
that kept faulting took 149 faults in its 2 s timeout, and a 115200
baud console kept the CPU in the handler for about all of it.

Print at most DEFAULT_RATELIMIT_BURST reports per
DEFAULT_RATELIMIT_INTERVAL and IOMMU, BUS_ERROR included.
report_iommu_fault() is still called for every fault.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 45d78fca6758..1509b4527be9 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -23,6 +23,7 @@
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/ratelimit.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/string_choices.h>
@@ -117,6 +118,7 @@ struct rk_iommu {
 	struct iommu_domain *domain; /* domain to which iommu is attached */
 	spinlock_t lock;
 	const struct rk_iommu_ops *rk_ops;
+	struct ratelimit_state fault_rs; /* for the fault reports */
 };
 
 struct rk_iommudata {
@@ -606,6 +608,7 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
 	u32 int_status;
 	dma_addr_t iova;
 	irqreturn_t ret = IRQ_NONE;
+	bool print;
 	int i, err;
 
 	err = pm_runtime_get_if_in_use(iommu->dev);
@@ -632,11 +635,14 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
 			flags = (status & RK_MMU_STATUS_PAGE_FAULT_IS_WRITE) ?
 					IOMMU_FAULT_WRITE : IOMMU_FAULT_READ;
 
-			dev_err(iommu->dev, "Page fault at %pad of type %s\n",
-				&iova,
-				str_write_read(flags == IOMMU_FAULT_WRITE));
-
-			log_iova(iommu, domain, i, iova);
+			/* A faulting master faults again at once; don't print every time */
+			print = __ratelimit(&iommu->fault_rs);
+			if (print) {
+				dev_err(iommu->dev, "Page fault at %pad of type %s\n",
+					&iova,
+					str_write_read(flags == IOMMU_FAULT_WRITE));
+				log_iova(iommu, domain, i, iova);
+			}
 
 			/*
 			 * Report page fault to any installed handlers.
@@ -646,14 +652,15 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
 			if (domain != &rk_identity_domain)
 				report_iommu_fault(domain, iommu->dev, iova,
 						   flags);
-			else
+			else if (print)
 				dev_err(iommu->dev, "Page fault while iommu not attached to domain?\n");
 
 			rk_iommu_base_command(iommu->bases[i], RK_MMU_CMD_ZAP_CACHE);
 			rk_iommu_base_command(iommu->bases[i], RK_MMU_CMD_PAGE_FAULT_DONE);
 		}
 
-		if (int_status & RK_MMU_IRQ_BUS_ERROR)
+		if ((int_status & RK_MMU_IRQ_BUS_ERROR) &&
+		    __ratelimit(&iommu->fault_rs))
 			dev_err(iommu->dev, "BUS_ERROR occurred at %pad\n", &iova);
 
 		if (int_status & ~RK_MMU_IRQ_MASK)
@@ -1278,6 +1285,8 @@ static int rk_iommu_probe(struct platform_device *pdev)
 
 	iommu->reset_disabled = device_property_read_bool(dev,
 					"rockchip,disable-mmu-reset");
+	ratelimit_state_init(&iommu->fault_rs, DEFAULT_RATELIMIT_INTERVAL,
+			     DEFAULT_RATELIMIT_BURST);
 
 	/*
 	 * Take every clock the devicetree provides.  Most IOMMU instances

-- 
2.55.0


