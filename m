Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970849;
	b=mg9T6Ki3PmxU0s1khuHYGikA88DgxAaNMphH4ist+BblHSEy7kp+vHUvPvyWEI0t/BdV
	 /4pxZ3Ts3aYZyjaPSyPHLeEalBKcnygnHFFj2eNUj4SMRY6iMQGdZjvynxemfI6KyGnMg
	 nQ/gCRmPiqjK5XjHPSAcSfNBG2wl+5O16UkXPm63GyWTCaoP0jKnp3PLoXLxMGeZ0F/fv
	 Eq2Q1FM06VbKqBCvPLueAOPkWvoc+FMxCyWVXozhDaWSWNsR/eHjCQScteQcLPflAnM4d
	 6ILibKbjor3kk4WGH2CIEpTI7+qhhD7cfI6zdzXpzJIn8MsBr9NDCOAAHX73bOfv/mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7r6xz2D+wD4KeskbADhGUO0UL6Tj4Z3OuIqytC1FUxE=;
	b=0X76ph28K3FKVT3UXFONvo+PYmBXDt3Z4wCYj1en6+umU1iZ6QyMWZEea57a6lmVji4V
	 WBKO0vsG7dZ/W5TIt0FAkFQQONj4MnxNNYBrW80epAnYZhwVc/QSAP2wJVLzcufhXfO00
	 WDKicHKXwHy50xiKDHCUE0p87PHUdCgEt7UUFYS6i/RBPtNfxk6RGTi+o3PVlCXLMJ2xu
	 vogZK6Ef8LoG7YcUb0OlE+a2wYhjUot9o47xWvOGmeA6KHQ1petkhTIo467zWPRfPKusw
	 KbdqjLG/L3MmXXI7s7W0uwJkt/ZPIC14skkCxYdhhZZKF0rkfHxvFyl17hbn/GCqnVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eymmsnik;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07345606A690;
	Sun, 29 Nov 2026 16:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07345606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eymmsnik
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAYfwQ262028;
	Sun, 29 Nov 2026 16:47:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=7r6xz2D+wD4KeskbA
	DhGUO0UL6Tj4Z3OuIqytC1FUxE=; b=eymmsnik7RkZimB1kB7Phm9Eu0qNwT/RV
	+R3X6F4sGhbkZXDy/s2Axxx6EtILPZTE9b/H0PEKwrrGBUH/TuFNX1mACWzxt8E9
	RYduKQEOkPHdeAqIZg3CoH8nsSE1G9RyTHOyqKx0OCooUiTvTqvYM+4Z04K0+xRp
	Bk9WimAJbNLn7iqpTg7GBjeNf4xtj1tBYL8fUmIPWQ2rO4A3FHVTP2lkHOquA092
	Px6iCZiZOxgmegm+gAEnIjfNL9cMFXQ0Tg8yx4M5/s9eQhW4/7cyaZhzBxnksYPl
	EvV+8UKU/xQFM3YpW8GjqQyYss5NRWOoZhTOcuEIU2e4v+z/zjo8A==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf3mqe6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 16:47:10 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATGjQ6V3958756;
	Sun, 29 Nov 2026 16:47:09 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8a9jsx26-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 16:47:09 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6ATGl8b033227332
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 29 Nov 2026 16:47:08 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2B1AD58056;
	Sun, 29 Nov 2026 16:47:08 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 728935803F;
	Sun, 29 Nov 2026 16:47:07 +0000 (GMT)
Received: from li-505aefcc-3230-11b2-a85c-f1e8e6da9e06.ibm.com.com (unknown [9.61.147.237])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 29 Nov 2026 16:47:07 +0000 (GMT)
From: Cam Miller <cam@linux.ibm.com>
To: jpb@kernel.org, joro@8bytes.org, will@kernel.org
Cc: robin.murphy@arm.com, iommu@lists.linux.dev,
        virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
        schnelle@linux.ibm.com, mjrosato@linux.ibm.com
Subject: [RFC linux v2 3/3] iommu/virtio: Add device links for endpoints
Date: Sun, 29 Nov 2026 11:47:04 -0500
Message-ID: <20261129164704.279261-4-cam@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA2NiBTYWx0ZWRfXxiq3E3sVm+aJ
 ++lBO6uyyus2xnIgnnJ7NAwHsvKubdt0kk1o3xpe+VHBGdXb7IpNcPvCzErZXE6swXCgkbAC30F
 s6L1P4iRiLrJav3KclxM0b9fzSA1xV4=
X-Proofpoint-ORIG-GUID: ImDS_E_EPkxdAFq36azX4zjrihhdxjCm
X-Proofpoint-GUID: ImDS_E_EPkxdAFq36azX4zjrihhdxjCm
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0c570e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=Grr11ITIlXNgMPy9vfoA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA2NiBTYWx0ZWRfXxR6TpVkmVj0j
 kwNBWrA9gj1GZRfp1ByZ5yLt7RJRrNZOzrzoUUDxOPgTMtnleekF8gQ4dNao2aXQIL3OJ5W9v48
 7q/VOyFwsYJy7DZAIfWHj3JMKh74jl4tLBMsOGIQpBljedOTGNuz9CmmViayoiRZXUxMwUWAWIa
 ZPv2gLIEjVm5tRZr8MFyKovA5aQ0yEN+N/8j4aNWSAZaOf2gBycH9FrLefuJ556Qi3cCeS3wUZg
 RAv8EFqfD+0f5H8295oW1yNuU1jdIpJ3sL2oB2kSJIpE15p3WSqCtxrwgk8Ers1BtOeeUYC/S7w
 9VkNVJ22FmXDiU+8QrDDdphE6SN8Eps6XtLec1sVFHED1iCToq1x+kISURiqhiL8Lf89yLuzIUA
 CagryiZOZlVaOI/Bx9TZoFmwyFagaWFYheWhCjIilsceL3VZn9eqnpx6jAgHGS6uE484Q+p3Owz
 zZ/h6NhW094wafu1krQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290066

Make each endpoint a consumer of the virtio-iommu device, so that the
driver core unbinds each endpoint driver before viommu_remove() runs.

Before this change, removing a virtio-iommu (for example via "echo 1 >
/sys/bus/pci/devices/<dev>/remove") tears down the IOMMU groups of all
its endpoints while their drivers are still bound. The endpoints keep
stale IOVAs and their later dma_free_contiguous() leads to WARNs in
__iommu_group_free_device(), endpoint IO hanging, and crash at shutdown.

Make each endpoint a consumer of the viommu with device_link_add(), as
arm-smmu and other IOMMU drivers do. The driver core then unbinds the
endpoint drivers before viommu_remove() runs, so that their DMA teardown
will still see an intact domain.

Fixes: edcd69ab9a32 ("iommu: Add virtio-iommu driver")
Suggested-by: Jean-Philippe Brucker <jpb@kernel.org>
Reviewed-by: Niklas Schnelle <schnelle@linux.ibm.com>
Signed-off-by: Cam Miller <cam@linux.ibm.com>
---
 drivers/iommu/virtio-iommu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index dd10c3e98a3d..065d0311f9d6 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -1044,6 +1044,12 @@ static struct iommu_device *viommu_probe_device(struct device *dev)
 			goto err_free_dev;
 	}
 
+	if (!device_link_add(dev, viommu->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
+		dev_dbg(dev, "could not add device link\n");
+		ret = -ENODEV;
+		goto err_free_dev;
+	}
+
 	return &viommu->iommu;
 
 err_free_dev:
-- 
2.54.0

