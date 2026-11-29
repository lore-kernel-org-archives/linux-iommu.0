Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970846;
	b=B0nOMFGNZ0gdsGDthdXTSYROcQOc6HxL6T0CiHtTrlRVY5DRKasFjEXkT/WyfkzCpu72
	 kautKjPxtyWDspqSMHO7yoEp/cdx9EBCwodz/eQozUkX+1mCUkRmA6f2b5ActqYgyglQT
	 RWx8RMDWgNTwsnIsOVrSTxiMWWUWedn3/e7OmaxDQePXuW1k9yXubx2F6jDG5p5ZaqpLV
	 HU+2KVflooGKgtmReQ867xgz0HpPONohTGoMA0CVdOXZTLrft0S5BjwT+n6Qg9onioesm
	 4Pav1l9fe50FdvgfKANCoCS+TuhmdOyDxEf0pxQbcCVc0QPoViasakp5b27c2Imk56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FY5R8JZBo3FQb1Aie9V8YQ63Lqazuv0A2ewDBlRek/U=;
	b=NBmBi2dskntigCEdaTtaMA3//dzusqzBoTO0unyn7eWgTzhdBKm2K6khZfAJqOxjZKgv
	 5h2mTyElB9D2y9GJYOIfzbJM4WuB5ZnSODEk+niO2KHNOd8mcxGLUeeAbYwVFHFxEYYLn
	 +gknhcwBUbbLrwhd1ESQ2GWPc6kG1+vH5PwKw+nr0Azo0MrFeSJTY3xuH+J3IMxu8gEEl
	 myibEySjpIz+ecONblQe7hizT4/F2QIvOO/a84dcF44F1EjYG4mX+gChFANSnxtBxwq/f
	 VqaIbu+r/R/FVkoPJZ4Vv0oymzQRoUgJfWxUApA2Wgje24m0AE9J2cmTZKC5oaK0UBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F9YWvNXL;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF1A606A323;
	Sun, 29 Nov 2026 16:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF1A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F9YWvNXL
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATBpOrI2829161;
	Sun, 29 Nov 2026 16:47:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=FY5R8JZBo3FQb1Aie
	9V8YQ63Lqazuv0A2ewDBlRek/U=; b=F9YWvNXLgY/mpGnViE2Lo3wwK4kDqWPHO
	X8pAk7VTpcQBR3fuaY2Uff39aDqsXo1F/kZiwUQWGBPJi4jYiMH+L3JggsO0gqHi
	nL9Gj1yTjiKX5nKBSVMZUJVJQsH/bwynHINOGYFgrOrpofZepvhRejt1dQjmem0K
	cyKefHWUp8WjoZanRygqBdSz0suMGygjLQr7WOD03pBY83TttbPRStCqucu4SF36
	WJ8ZA5MhUdowGM9uNJPhKMUOr2fANiJCOwnic9F6w2MLzehC1MTwFgkvUrhMmpqS
	kSOCXuJjX9nclvlLNTbsulOpjzskWS02Az+H1A+0cmPr4Vos9riTA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmsvpqr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 16:47:09 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALxgw3643343;
	Sun, 29 Nov 2026 16:47:08 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asghuvr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 16:47:08 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6ATGl7q327984396
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 29 Nov 2026 16:47:07 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 54CB658056;
	Sun, 29 Nov 2026 16:47:07 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 979B25803F;
	Sun, 29 Nov 2026 16:47:06 +0000 (GMT)
Received: from li-505aefcc-3230-11b2-a85c-f1e8e6da9e06.ibm.com.com (unknown [9.61.147.237])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 29 Nov 2026 16:47:06 +0000 (GMT)
From: Cam Miller <cam@linux.ibm.com>
To: jpb@kernel.org, joro@8bytes.org, will@kernel.org
Cc: robin.murphy@arm.com, iommu@lists.linux.dev,
        virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
        schnelle@linux.ibm.com, mjrosato@linux.ibm.com
Subject: [RFC linux v2 2/3] iommu/virtio: Prevent driver unbind via sysfs
Date: Sun, 29 Nov 2026 11:47:03 -0500
Message-ID: <20261129164704.279261-3-cam@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129164704.279261-1-cam@linux.ibm.com>
References: <20261129164704.279261-1-cam@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 24DxPzmoGrv1MnYCCvBBE7m2aH63YWO-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA2NiBTYWx0ZWRfX/g2Kfr35+hdS
 cc6AQd/TGdhPs904nEUAFX6aXae1YvS+ExgDsy2HtQNs8kp1p0F3poJTA1yU3xvVjdM/qyRKg+g
 oIbdBTfTBABuza6Hln9m4oS+ODlr0VgSDej0/F1WyHwcdSO85IzlFY4cdYTPVLs/lzSQEHMBUmZ
 6+X1E9EUWnP0zxNBmHv1UlpytwCDjA1rNhyk0/3JOpDUDwzJF9FY+GBetr34QncVh3tBxJhZck9
 HbFKh83OgB8BhlKezuXvkqZ5PtK9W/gOt4EEO0uUImEx7bVAuTg9jjN+1euDsTIpYet1PxNjEqS
 iSP0wHC01wTnAKyLDrx9y20KeZc+UwUE2PI7fOOzDhWxt8S0DUjrruPJZbO2Bbzkb+lcBScHcXM
 Gd0fgwMPyBK/L7FyAn4xcgNLTjnb0mdkwv5/ajJkTmg7Sr8xn54M63kNAruGG8s8bYh0t5dORon
 yAacozov1YvIbe0hU9g==
X-Proofpoint-GUID: 24DxPzmoGrv1MnYCCvBBE7m2aH63YWO-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA2NiBTYWx0ZWRfX8tLWg+UBmSvJ
 AhM//UDpiqA+mNgUAO/Wr4VbnFJ/ioynJJkAWe5IsVflftz0KIwqhTY+JcSeg354klH2o4B8mXe
 DXczsYVq8Q1g2+4DuZB+STb0kNF1gJo=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0c570d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=6WNED9Rxp78MK61v1xYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290066

Set suppress_bind_attrs on the virtio-iommu driver to prevent userspace
from triggering driver unbind via sysfs.

Unbinding the IOMMU driver from beneath live endpoint devices would
leave those devices with dangling domain pointers. This would not be a
recoverable operation.

Note that suppress_bind_attrs covers only the driver bind/unbind path,
not PCI-level device removal triggered via the sysfs remove file.

Fixes: edcd69ab9a32 ("iommu: Add virtio-iommu driver")
Reviewed-by: Niklas Schnelle <schnelle@linux.ibm.com>
Signed-off-by: Cam Miller <cam@linux.ibm.com>
---
 drivers/iommu/virtio-iommu.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index a08474eeed58..dd10c3e98a3d 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -1285,7 +1285,10 @@ static struct virtio_device_id id_table[] = {
 MODULE_DEVICE_TABLE(virtio, id_table);
 
 static struct virtio_driver virtio_iommu_drv = {
-	.driver.name		= KBUILD_MODNAME,
+	.driver		= {
+		.name		= KBUILD_MODNAME,
+		.suppress_bind_attrs     = true,
+	},
 	.id_table		= id_table,
 	.feature_table		= features,
 	.feature_table_size	= ARRAY_SIZE(features),
-- 
2.54.0

