Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297515;
	b=KyV48d/GHHKo/1gHroK9fCuVQLd3O+uO/bN9f28NmxH/lz9yBsVrXcGN0wOIUkmbyzHF
	 QnZkrYc6T/rASfNXOeI1u6xvTj3u8BmAZK4rTYiwq3MbhG+fwnbPZqof8SUiUAFUbDZno
	 W8/MnKjOXxY/XrONnIPAcpLMZCyOS4KKU02iMxRZ0IvBsK686+2iR1Qd+vSEZcX7sqLjs
	 XnpfJ7GFgcIUKMKbdhWtUAQh4t50ptpNQRaZJ0cQJ0sl+NlnRkY6OUOX71r4Osk7qWGWm
	 FP1MkeW38tzqh8q8qf/KS4aprmbiXwSidlL9U+hoouB6PfaCVooJk5kAAtJYiksM/sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297515;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:X-OQ-MSGID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=2pFOIZxDxCoDcKjsAd8dyeuXvDh0dDmjrfbs2rtGZEg=;
	b=LnRr3sLpaRM1Xhtt7wlPIssTbidbPvtEG4ugQGSE7W6kV+f3uHOdby2G0OiK/Gacz/eo
	 AhTBGtCLKABsmQomNY8UIVSqgfF6FbaCr034WHgdLG34dNGwoVX+2+iSK7zubGcFWQcz5
	 UX5/CQ/Y+Fn0qBX6gzSFEyvhEjomRP/vtqt59KL+eK7RpObCVQeuU/njfYOaOftdDNAaG
	 yTiBVMJTiyKETWEqv64ass9iXg/PeWifMwcVRVJg6Xa/gZChBgGdicTBApOVahCv+xxEz
	 ZLSwBvS9RPboxCKZW3M2ddUYwjtqI/1JC3zbWpzmyfZsqLm6GgGAoB+Pifg6HewXqJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=L5TcWefX;
	arc=none smtp.remote-ip=43.163.128.52
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4BC606A31A
	for <iommu@lists.linux.dev>; Sat, 26 Dec 2026 15:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD4BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=L5TcWefX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798297506; bh=2pFOIZxDxCoDcKjsAd8dyeuXvDh0dDmjrfbs2rtGZEg=;
	h=From:To:Cc:Subject:Date;
	b=L5TcWefXrH5ucrqDmR2FiKkHKbZu/ltYXQ8YJ+ACv1BZlFy081pXAiMhQ184PKJT3
	 gKmIp6SwS7DrdwJXiUeEyjyE/J+/TKuol1In94/ymnkNLFxW0DEzFtKYyRnDvfDmOF
	 r5GkYez7C7f/iqKK0kiSfSZKYN1rTvHXdiPDMm3k=
Received: from [127.0.0.1] ([240e:604:792:356a:b81a:ac08:e16e:2244])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 144000B5; Sat, 26 Dec 2026 23:05:04 +0800
X-QQ-mid: xmsmtpt1798297504tmp9gmfju
Message-ID: <tencent_6DDC749BBDC76F1FF2560EBA86B5CF955008@qq.com>
X-QQ-XMAILINFO: Mxnp4kV1nOv1YdTJAhSL0q9454jsEvUuhwmk5/tsOyNbiCG/sz+8OC0f/B4S4E
	 3rD6lhLhgZcxAuTzHAmKnjJGAN6yrSNIoL0MUhkMBxvnN1U5HvtepS+celjmqmlHfKtHTYH3u69b
	 urQcXhOMaU5QDNpix4JeDzPCAbQP+L+zjGi0UHs44WVyfQzFrm8n0CouDD9LZxCaLW/HvyasPYW+
	 3UMiEQzKq7jgaGvSt8VE+oTbKtyeBUpP6f2cJcS/6+SItsK7iptk5vJZpHid7kR1uQ8vJ8dbw6OI
	 WpDhDyp0pblVP3pmsmiuJ/tr1TvBJ+KzPAZCtu9VdyNqApljfh4j+gCVNNGFiAqtTKTYOaWDEi2S
	 q8Cz7a3eb2WeQJJysPu0thAD83FZa8JL+dsBXhcim7gkZdzAscFeNNaBG8xPCsfgfK03ipG5/On6
	 A///tKHjLwA+1nmwb5Nyf+OPzNvqvfUMJaNM/zvr03l8eyy5W/Es/kionwao13jxCfoeoundjYyB
	 /Waz2vKlX6up/+1xdHv1dkuWChwKl9qze1Zt9qwwqFhOunb2ghs63FIjaNITdWu0VuuzKfhsyxNm
	 XghRh3VfqULrbV+MxxjXRYGFfsZPL19A6hiaZ0uHqAkQiNc9Nz/2Bd50tWnLH/eQah8g+Pw1vuRl
	 J8e2Hfuv8avUZaYDXziJfHfAraQVldTSx/aVxDCxjIWrEyB2rOI/LPRkkiEA7yNIz4YJ7nwX2J04
	 VD21HojuxfhogD0O6JDF4MGglKJk3Fsy/bxRh0sl1C1f/aKe3/RqZ/5EMKMDQSf74EOWWW1nt4sZ
	 ne+DKsq8xFExtlwNWxJWIpcMT3QW4kz5lN48mpXKgInGVZzKc9I6ByIZInq5ywc5aBgkmNckXIEx
	 wrL0arfJZmjJh0QWHiRb5vpyzFzs3VkGUsQrB3IveqSUcE+1wFeVGmRx3s2OttYwgA46YVzXg57Y
	 xlAs7HcBxDd1lG6vzjm4KE0XxW3iHyvMZRq1FadTGxNQRxAkOIFVMykc7/r1jhO1K1mW68ntgDTg
	 Sgyd/44Eo9fRISvbpgFbzc2a/L0f5ET0u8GnAGb81TqJ2uZDRHz6ugsiaT+tYVfMGbDW1vKz9558
	 dk5YB7ybIjlhOrArjGCTyJTs1wSjoiIGE/09zWvsPb9JQNZZC94JqGKok1q2kA8sYTvfowWTW7Ol
	 0a7Ic=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Anlai Lu <agicy@qq.com>
To: Tomasz Jeznach <tomasz.jeznach@linux.dev>, Joerg Roedel
 <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, iommu@lists.linux.dev,
 linux-riscv@lists.infradead.org, agicy@qq.com
Subject: [PATCH] iommu/riscv: Free platform MSI IRQs via devm on teardown
X-OQ-MSGID: <139d2a94-e7ee-42d3-fdd8-78a2ad92645f@qq.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 26 Dec 2026 15:05:04 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

While the platform MSI device domain created by
platform_device_msi_init_an=
d_alloc_irqs() is devres-managed, the
allocated MSI IRQs and descriptors =
are not freed automatically and
require platform_device_msi_free_irqs_all()=
.  Currently that cleanup is
only done in riscv_iommu_platform_remove(), so=
 if riscv_iommu_init()
fails during probe, the allocated MSI IRQs are =
leaked.

Register a devm cleanup action with devm_add_action_or_reset() =
right
after platform_device_msi_init_and_alloc_irqs() succeeds, matching
arm-smmu-v3, and drop the manual cleanup from
riscv_iommu_platform_remove()=
.  Since the action is registered after
devm_kzalloc_obj() and =
devm_platform_get_and_ioremap_resource(), devres
teardown runs it after =
riscv_iommu_remove() disables queues and frees
IRQs, and before the IOMMU =
struct and MMIO mapping are released.

Fixes: d5f88acdd6ff ("iommu/riscv: =
Add support for platform msi")
Signed-off-by: Anlai Lu <agicy@qq.com>
---
 drivers/iommu/riscv/iommu-platform.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git =
a/drivers/iommu/riscv/iommu-platform.c b/drivers/iommu/riscv/iommu-platform=
.c
index 952a24858a13..461b39619064 100644
--- a/drivers/iommu/riscv/iommu-=
platform.c
+++ b/drivers/iommu/riscv/iommu-platform.c
@@ -21,6 +21,13 @@
 #include "iommu-bits.h"
 #include "iommu.h"
=20
+static void =
riscv_iommu_free_msis(void *data)
+{
+	struct device *dev =3D data;
+
+	platform_device_msi_free_irqs_all(dev);
+}
+
 static void =
riscv_iommu_write_msi_msg(struct msi_desc *desc, struct msi_msg *msg)
 {
 	struct device *dev =3D msi_desc_to_dev(desc);
@@ -94,6 +101,11 @@ static =
int riscv_iommu_platform_probe(struct platform_device *pdev)
 			goto msi_fail;
 		}
=20
+		ret =3D devm_add_action_or_reset(dev, =
riscv_iommu_free_msis, dev);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to register MSI cleanup\n");
+
 		for (vec =3D 0; vec < =
iommu->irqs_count; vec++)
 			iommu->irqs[vec] =3D msi_get_virq(dev, vec);
=20
@@ -144,13 +156,7 @@ static int riscv_iommu_platform_probe(struct =
platform_device *pdev)
=20
 static void riscv_iommu_platform_remove(struct =
platform_device *pdev)
 {
-	struct riscv_iommu_device *iommu =3D =
dev_get_drvdata(&pdev->dev);
-	bool msi =3D !(iommu->fctl & =
RISCV_IOMMU_FCTL_WSI);
-
-	riscv_iommu_remove(iommu);
-
-	if (msi)
-		platform_device_msi_free_irqs_all(&pdev->dev);
+	=
riscv_iommu_remove(dev_get_drvdata(&pdev->dev));
 };
=20
 static void riscv_iommu_platform_shutdown(struct platform_device *pdev)
--=20
2.55.0

