Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614978;
	b=YxuS7ZgpB2Yj4+m5atxkfih8niJ45BlXNmQOjRQFqX2P7/fborx9b5+8w503C2to/eZ8
	 TWpcJ6nHWjPUR+zyO1whcMIKYg6QVd3VxiCxWfjikD25cAM7MsjsZ/PCBUtvO1GAXT6fP
	 IJssS+OU6Mq3AQfTC03F3aGnutZrEOVleauw6iSq9p7dYTPlrAB+EJVk5HtOtjTjr327k
	 b1BYWCl4Oon6Q7FubyJVrYhk8rJKl4cOr6f1LV2dpqg6EkRnsnhBaTpgLRwr/hj/+xGKU
	 mdaXfjMfjyM+4ETtk1oPGZl+hRaXCSarR7QV9aoaGpUKbREu+bC0IGyzr2h3eMxKkHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=tdIE99YJxHPoIc7nxlw2tzcFqhstdehyU/MnHTn6OCA=;
	b=dvTc5iBMUCeT9ZptEgOHIYZETbmGEmSQJlwOdv9dryBRlz1Rn84BfuIqgnaCuNCJb5kC
	 jdWP5gZ3W5zQpHqUIA82nq2M1gJN51ttmWt4InNA59dUuTHm6mtkJMdMnpIm3lTz7CHBR
	 XOpgiFikTII0MssQ1xyxfBf9CmBh+xMSnLIEieRfPdc7/QIgV9dqO0q0BgtAxmEfdbUvf
	 NGokGKxzU4x30bwJ9nDtqVzvMScB66TjLW6JX1V+TKld67abxlLs7S7a6ZkgMokI1+MkE
	 FKREeP/oIpedrootBY7MU5QG5Vm2X/VHNr5Wz02exaCOCc/3qS3ohDS7Y6rkFD7Z5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=pkllMDH5;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D4C606A31D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 03:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=pkllMDH5
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jjSbt1Hs7z560Wt;
	Mon, 07 Dec 2026 11:42:50 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796614970;
	bh=fkYWBbru9MLuBY7eDrZToHcPi7iXKPunTDK2g9bwJNo=;
	h=Date:From:To:Cc:Subject;
	b=pkllMDH5yIVJICNKv+A9VlQYrxLfa1p8er3ukcp7sgCC9ZgR73hBrlpn5jkI3o/fp
	 EkEQ2yYPCn5nfHxoH0uT8MUzeuuSmhZjyozOhW1/ZWKMKUgHRn/L+76bU9jQ1wHbPS
	 ICr0P1JxuN/kQUD2Npc0P4l9WxaI6YBUPR2RpC4GmCR1xisQVtOGtV8cHX6gDNa6Eg
	 4YzmFvxdMG3Z2pfyl+152aZuSWQMvKl4oAPBzWJUUhPkNSpM2mAWypjKwhblx+BzCj
	 L1T7ratOdHXwdsQfVYQEn9N7RFfwgknnKjT7y/VPRaEhyzJQITEu2+R8IKTy2nF4jm
	 5iFBtSGcC6oQQ==
Received: from szxl2zmapp06.zte.com.cn ([10.1.32.108])
	by mse-fl2.zte.com.cn with SMTP id 6B73gdgA005691;
	Mon, 7 Dec 2026 11:42:39 +0800 (+08)
	(envelope-from luo.haiyang@zte.com.cn)
Received: from mapi (szxlzmapp02[null])
	by mapi (Zmail) with MAPI id mid18;
	Mon, 7 Dec 2026 11:42:40 +0800 (CST)
X-Zmail-TransId: 2b046b162b30fd1-ec9ea
X-Mailer: Zmail v1.0
Message-ID: <20261207114240895axs62rGEaFEvsiPzzh4vW@zte.com.cn>
Date: Mon, 7 Dec 2026 11:42:40 +0800 (CST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
From: <luo.haiyang@zte.com.cn>
To: <tomasz.jeznach@linux.dev>, <joro@8bytes.org>, <will@kernel.org>,
        <robin.murphy@arm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>,
        <aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <luxu.kernel@bytedance.com>,
        <jroedel@suse.de>, <iommu@lists.linux.dev>
Cc: <zhang.run@zte.com.cn>
Subject: =?UTF-8?B?aW9tbXUvcmlzY3Y6IFRyYW5zaXRpb24gdGhyb3VnaCBPZmYgd2hlbiBkaXNhYmxpbmcgdGhlIElPTU1V?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B73gdgA005691
X-TLS: YES
X-ENVELOPE-SENDER: luo.haiyang@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Mon, 07 Dec 2026 11:42:50 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B162B3A.000/4jjSbt1Hs7z560Wt

From: Luo Haiyang <luo.haiyang@zte.com.cn>

Commit 77a44196abfb ("iommu/riscv: Add shutdown function for iommu
driver") changed riscv_iommu_disable() to put the IOMMU in Bare mode,
so that a next kernel without the IOMMU driver can still use PCIe
devices. However, the RISC-V IOMMU specification states that changing
the iommu_mode to Bare when the previous value was not Off is UNSPECIFIED.

On at least one implementation, the write is ignored and ddtp.MODE keeps
reporting the previous xLVL value.  In the kdump kernel,
riscv_iommu_init_check() then still observes a non-Off mode, the
subsequent riscv_iommu_iodir_set_mode() fails with -EINVAL, the IOMMU
never probes, all PCI devices stay in deferred probe, and no dump
device is available.

Therefore, always transition through Off with the PPN preserved. Note that
shutdown path also enters Off so that a next kernel without the IOMMU driver
can not use PCIe devices.

Fixes: 77a44196abfb ("iommu/riscv: Add shutdown function for iommu driver")
Signed-off-by: Luo Haiyang <luo.haiyang@zte.com.cn>
---
 drivers/iommu/riscv/iommu.c | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/drivers/iommu/riscv/iommu.c b/drivers/iommu/riscv/iommu.c
index fbdca69c436e..0cb5222c8328 100644
--- a/drivers/iommu/riscv/iommu.c
+++ b/drivers/iommu/riscv/iommu.c
@@ -677,27 +677,41 @@ static struct riscv_iommu_dc *riscv_iommu_get_dc(struct riscv_iommu_device *iomm
 	return (struct riscv_iommu_dc *)ddtp;
 }

+#define riscv_iommu_read_ddtp(iommu) ({ \
+	u64 ddtp; \
+	riscv_iommu_readq_timeout((iommu), RISCV_IOMMU_REG_DDTP, ddtp, \
+				  !(ddtp & RISCV_IOMMU_DDTP_BUSY), 10, \
+				  RISCV_IOMMU_DDTP_TIMEOUT); \
+	ddtp; })
+
 /*
  * This is best effort IOMMU translation shutdown flow.
  * Disable IOMMU without waiting for hardware response.
  */
 void riscv_iommu_disable(struct riscv_iommu_device *iommu)
 {
+	u64 ddtp = riscv_iommu_read_ddtp(iommu);
+
+	/*
+	 * According to the IOMMU specification:
+	 *
+	 * 1. The behavior resulting from changing the iommu_mode to
+	 *    Bare when the previous value of the iommu_mode was not
+	 *    Off is UNSPECIFIED.
+	 * 2. Software must not change the PPN field value when
+	 *    transitioning the iommu_mode to Off.
+	 *
+	 * Therefore,always transition through Off with the PPN preserved.
+	 */
 	riscv_iommu_writeq(iommu, RISCV_IOMMU_REG_DDTP,
+			   (ddtp & RISCV_IOMMU_DDTP_PPN) |
 			   FIELD_PREP(RISCV_IOMMU_DDTP_IOMMU_MODE,
-				      RISCV_IOMMU_DDTP_IOMMU_MODE_BARE));
+				      RISCV_IOMMU_DDTP_IOMMU_MODE_OFF));
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_CQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_FQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_PQCSR, 0);
 }

-#define riscv_iommu_read_ddtp(iommu) ({ \
-	u64 ddtp; \
-	riscv_iommu_readq_timeout((iommu), RISCV_IOMMU_REG_DDTP, ddtp, \
-				  !(ddtp & RISCV_IOMMU_DDTP_BUSY), 10, \
-				  RISCV_IOMMU_DDTP_TIMEOUT); \
-	ddtp; })
-
 static int riscv_iommu_iodir_alloc(struct riscv_iommu_device *iommu)
 {
 	u64 ddtp;
-- 
2.43.5
