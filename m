Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910688;
	b=q35L4uAp72ZICIKBYVbsTJlcWCymt+zCHmrq1uyIjyxzqYrG1E8iU5j0kRtYjozlRnLA
	 hZH5XQ32cBgaQS1jD+jhOFU7Po3hSBVacMSTPeK0SFaDYFx34tPSCSkYkGNwA4Vl6XJpF
	 SX6fHKYBBOBugPZZZcgpP7701i9TCR+zyz4ISuNg45/XmeRRC0MT9bQ02iL6ayBzlEzK6
	 080Gggb15GxGUU/2yxgTQMEYdI121ScCbJfSfSszom2X6EB/a/kKbspTEe6wNK86oucIA
	 RodN77r306BGZxFJPgolpMnimnE6/p4WhZ27ULKroQZPxXMaiiLVlFkcfQTtVrU+voA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910688;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=epjD2oyASITcTo4UAtmeSothUvvvIPeLRFwO3FEc1K8=;
	b=ZlLpnpeO7eABWISjV3MToAeiRRtvg3o1DdInnb6D653u96VRAQRPpn/1WVDSB55F3Vi1
	 wp4R0XXFxPVVmiSKMZD7SQ1Op/w1j75l+y19RM66f4inPxVprmSt1p5moLPme9E759I9h
	 tddS55HL4tNBUvj9lW8FvfSyEducEheySEFXceq6V5mgK22B7J6it8UX/yuVoPS5ZSmGR
	 d8Tv5tH6YDzT5nm+r5J1wJqgsVOrV3LeleGU72wWuKRjC4YafdgmFcViiYZSZuwggw6uI
	 YZ9IQ87FwAh/CB8d+H7TlKIt/FKfuqTEISO2jeT4I4H7DubZHWj3T09iqzY0BUrr6dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=C5gdJDNi;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51AB606A68D
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 13:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51AB606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=C5gdJDNi
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796910679; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=epjD2oyASITcTo4UAtmeSothUvvvIPeLRFwO3FEc1K8=;
	b=C5gdJDNiHpbYE8tVmoRgUVn42hVvy9lFY12l6wMSCDn0PBk8KzjPSZiHelvTO87jK2OQxw0Vdnw4bhnSYiKQdaaAhEhnvA0jXu6G8CRba/U3VcN5/b9O7VzsIKogVbp1zPvmRPTZuweTh84lwBJTUMXcH9DOVeNSRHImmkBdWjQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R271e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=30;SR=0;TI=SMTPD_---0XGwpMpL_1796910676;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XGwpMpL_1796910676 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 21:51:17 +0800
From: fangyu.yu@linux.alibaba.com
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	baolu.lu@linux.intel.com,
	jroedel@suse.de,
	zong.li@sifive.com,
	andrew.jones@linux.dev,
	anup@brainfault.org,
	jgg@nvidia.com,
	jgg@ziepe.ca,
	kevin.tian@intel.com,
	atish.patra@linux.dev,
	skhawaja@google.com,
	vasant.hegde@amd.com,
	joerg.roedel@amd.com,
	tanchi25@mails.ucas.ac.cn,
	gong.shuai@sanechips.com.cn
Cc: fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	kvm-riscv@lists.infradead.org,
	Tomasz Jeznach <tjeznach@rivosinc.com>,
	Andrew Jones <ajones@ventanamicro.com>
Subject: [PATCH v8 06/10] RISC-V: KVM: Enable KVM_VFIO interfaces on RISC-V arch
Date: Thu, 10 Dec 2026 21:50:55 +0800
Message-Id: <20261210135059.47699-7-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261210135059.47699-1-fangyu.yu@linux.alibaba.com>
References: <20261210135059.47699-1-fangyu.yu@linux.alibaba.com>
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

From: Tomasz Jeznach <tjeznach@rivosinc.com>

Enable KVM/VFIO support on RISC-V architecture.

Signed-off-by: Tomasz Jeznach <tjeznach@rivosinc.com>
Signed-off-by: Andrew Jones <ajones@ventanamicro.com>
Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/kvm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/kvm/Kconfig b/arch/riscv/kvm/Kconfig
index f7e4d0f9b156..869d0db6b9f8 100644
--- a/arch/riscv/kvm/Kconfig
+++ b/arch/riscv/kvm/Kconfig
@@ -28,6 +28,7 @@ config KVM
 	select KVM_GENERIC_HARDWARE_ENABLING
 	select KVM_GENERIC_PRE_FAULT_MEMORY
 	select VIRT_XFER_TO_GUEST_WORK
+	select KVM_VFIO
 	select SCHED_INFO
 	select GUEST_PERF_EVENTS if PERF_EVENTS
 	help
-- 
2.50.1

