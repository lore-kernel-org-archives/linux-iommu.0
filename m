Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940879;
	b=aYmRTe8gZtGbs6wKEeM8wFvvjFfLl7t9BMN0G7pLqZVqT0cg/0eL3/D2Ibn4On8rP0qp
	 FWBa191U7n2U31w4qJm7AnOVDr84ufnLuhRnWaeV2+l9Q8wYP7mqfHpl4alBJh5K8zRvG
	 2QbMmmSZvt0DBeUc7UqwFkMreV/20TK7mzVMO3RP06TsMoyx1BBxq1z+6DXHKC8EPEDL6
	 62FDyKRQNTjS5Rmtz9VzX+lFQhqRMnsWRv4kTKJWeZKsoSNkMTEOtFqFQgyk6AJQPTnLx
	 toAF8Ll/U7VapSlQNUR172XvSJ6QyEBxelPP73Dt7MBxdHuAl7BczFhBPSW2L19LMpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940879;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=aP4mnE4Lp8C9w/Do+2WEcCLYXXzDhB0l4g/ikHL0qyU=;
	b=opn3R37G2/bKhaBewx13oediWtMEKSAFQweWNsMqz5YSQiQIU9YtkuuJTKvGuYjVglaN
	 e9vS/In7e+1sgFSwQeJHI1AtyEiCFYgL8prKf5LAcd6oC7CnOzqFggb2F7OnpkIVmN8UJ
	 20dq0p0hZGehTzfTYE0VxcxokcAJULjwlv1+ilyMLvAIhJLWwaDHD/WcWOBHovu5QabRA
	 a0scedXU1+OyroNMyt39sCS5VQoMzdLQvu/Fd/XhSdXnO1Wc+g4Ri0UbdNjmWATNePBQw
	 eSle9YMDCQaTFlXBJju1agpYpVzokuHsXKnp1+JG/uTMAK4J1G/6+mmeC0LAcMSd6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C95D6606A682;
	Tue, 22 Dec 2026 12:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95D6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8CxutGMZipr0jcrAA--.51472S3;
	Tue, 22 Dec 2026 20:01:16 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBx6c2JZiprk1FAAA--.59190S3;
	Tue, 22 Dec 2026 20:01:15 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	loongarch@lists.linux.dev
Subject: [PATCH 5/5] MAINTAINERS: Add loongArch IOMMU driver entry
Date: Tue, 22 Dec 2026 20:00:57 +0800
Message-Id: <20261222120057.2134283-6-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261222120057.2134283-1-maobibo@loongson.cn>
References: <20261222120057.2134283-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJBx6c2JZiprk1FAAA--.59190S3
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

Add loongArch IOMMU driver entry information in MAINTAINERS.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1656342c3780..9512a6f645a7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15741,6 +15741,13 @@ F:	arch/loongarch/
 F:	drivers/*/*loongarch*
 F:	drivers/cpufreq/loongson3_cpufreq.c
 
+LOONGARCH IOMMU
+M:	Bibo Mao <maobibo@loongson.cn>
+M:	Huacai Chen <chenhuacai@kernel.org>
+L:	loongarch@lists.linux.dev
+S:	Maintained
+F:	drivers/iommu/loongarch/
+
 LOONGSON AUDIO (ASoC) DRIVERS
 M:	Binbin Zhou <zhoubinbin@loongson.cn>
 L:	linux-sound@vger.kernel.org
-- 
2.39.3

