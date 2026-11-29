Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970846;
	b=3HVFdNE1qMzyIZeuVp2hNcvdX4ojjILVibc6FevmENPVysxDjs0wYeterqmQYXSC/cCS
	 IP4UjC3wvXQW6RRu151wgJv2iYvLc+U/TsDdYqnpg7Ridks502mTe7ecyVXMoZGx837ZO
	 XS3HbJN6PA3ZskSUTh5v3n1ayb/9+pGwdo2IojNdC5W3e+9Q3FOlBz7FJLL9F6j7gtWyQ
	 93X8yXc/jJjaKAObjyxDPHqw5r86dV4Qq3TSy916Y2mi6nwgM24pcAT3JD/jO0Z152y79
	 z4Q/r2i80uut0+Hlr9JhI7MqaxFJUL37Zko0b7X+5cAsZdwaUcD3MAtic7H65jfvvNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1UFlB73vECQaXjejw1Njt2IU+PealPXCtYGiP4rg7iM=;
	b=4yUWdJeGaf11DeC9v3a2hPH31G8DpgXuA2fgiMQXcTplzBi5DfKZ+tIwKlJUJ/jCveWC
	 mm/6Js4oGc8vWiF1/h0sGwojUnC0zr/GnvwuZ1ZBNa3RRyoM7Ylg1/ryYIGRHMvN3A+/5
	 mpziM1n4C95BVbP9we5AIRpHPL7uyylDvTY1Xckso79iDpfGwdH9zTmQ+H8Shoyr3Ra+L
	 k2YUwn6C3DHFrpmpdsPqOKw1hH9kJ1e/D+Ry7nhW6gVsKXYabhv/7Ho5WTnydRulTMTIQ
	 Dr5yot+mt0+ffDznOWtMiCmAS5GR7o+8HenV4p4fvwOnTgsfHiCOlOlw8Lmfso6Y5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FamFcW+i;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D38606A31C;
	Sun, 29 Nov 2026 16:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D38606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FamFcW+i
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATDBZoq2981003;
	Sun, 29 Nov 2026 16:47:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=1UFlB73vECQaXjejw
	1Njt2IU+PealPXCtYGiP4rg7iM=; b=FamFcW+iHyLz7FKDJAzmfMoY1vOftyo3V
	0nQfrydogX71C5fOr43GWUYO1GLFvq0KvtJbyQosA/D0yro/OaGraTDL8LoYuyyw
	xbYqEYPK1Xf+N+YFgXPMXXpoIyrtsHw4PKDfqvJpFZSFGdRMFh4s86oSZ3VU931c
	CC3VWRVwSuBahpj5yVjanngfnQpZ4GGmro7lq+GRePtTlAAYYvG0rAgflz3BZKJs
	Jj43rPsj9pwr2ceklLaLwHyFg0IJ/0dFzLsjKmrEcPG6qBrvNXsx6j6/Rqj/vwPn
	ROQ3VhBZV/PP8qhlQERgwMXxKzvR27g3T8KKBG0fLaIGGpYnPsE+g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmsvpqq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 16:47:08 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALdYZ3958610;
	Sun, 29 Nov 2026 16:47:08 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8a9jsx23-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 16:47:08 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6ATGkEff24183396
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 29 Nov 2026 16:46:14 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7A9E758060;
	Sun, 29 Nov 2026 16:47:06 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B652E5803F;
	Sun, 29 Nov 2026 16:47:05 +0000 (GMT)
Received: from li-505aefcc-3230-11b2-a85c-f1e8e6da9e06.ibm.com.com (unknown [9.61.147.237])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 29 Nov 2026 16:47:05 +0000 (GMT)
From: Cam Miller <cam@linux.ibm.com>
To: jpb@kernel.org, joro@8bytes.org, will@kernel.org
Cc: robin.murphy@arm.com, iommu@lists.linux.dev,
        virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
        schnelle@linux.ibm.com, mjrosato@linux.ibm.com
Subject: [RFC linux v2 1/3] iommu/virtio: Fix out-of-order teardown in viommu_remove()
Date: Sun, 29 Nov 2026 11:47:02 -0500
Message-ID: <20261129164704.279261-2-cam@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: SjO-jRN-iJ5f1Ap97_Z4Z_Zr_PURklJN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA2NiBTYWx0ZWRfX0guiUAPhrx5V
 uGjSZB5NvGNWf3Z29Vy9mUUZzQVBPjeIhXyaUXbc38j/IvbNQ9nv30IeIRzrnEGzB08vHXAyyoy
 DLlvQfv6cy02hfvWaolYN8Z+TfkWD480bKWCRiZlJXbOjz9HgYhWtk9/vwtTJm1XD7w99iX32eL
 Q1oygRZCzUYYfAGwrCAwDhNtn3UyjEr1+SQaWS3/00R2jzR4UFQik9uLCd/fd2z47hteaBtGYa7
 xZm/Sg/yESU+1JiEyJkmzdxe5jCwIeyDlMIyBVC/jFIJHujtdo8iPjfLerNgLlLGS9sFI+TMdJ+
 skcx1gwZBkN1ra/U6Aqty5axB9Npb9IEm+7l2hijUHUAaRaRDGiJjCfOp6YsbJs0Jhi7swGQoS4
 6N/MVqa4z2AZ15iJ3uIgDUq1Xb6zldpS43cxh/QLan7+lc5OKQ88LH58wwJlP8/nqUx7MzbFXKA
 rqJaCkGJ5CCj8bdHq/g==
X-Proofpoint-GUID: SjO-jRN-iJ5f1Ap97_Z4Z_Zr_PURklJN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA2NiBTYWx0ZWRfXyGf8jm+oNyZN
 cG8PuCFxfNVggNX4ll3CIQy2qQSC9RCy9DD1rSN+pISr1pl5JITvtt1WcTNheWpEwX6KNvGKwIZ
 SzwLYaEX1hhoQQX5iyBA3MNJtaBGqFE=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0c570d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=LnuibQuAgLjWrwTcLYkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290066

Fix bug in viommu_remove() by swapping out-of-order IOMMU unregistration and
sysfs removal steps.

Other IOMMU drivers all call iommu_device_unregister() before
iommu_device_sysfs_remove(). Before this change, viommu_remove() had
incorrectly reversed this ordering, leading to the following kernel
oops.

  BUG: kernel NULL pointer dereference, address: 0000000000000030
  ...snip...
  RIP: 0010:sysfs_remove_link_from_group+0x10/0x40
  ...snip..
  Call Trace:
   <TASK>
  ...snip...
   ? sysfs_remove_link_from_group+0x10/0x40
   iommu_deinit_device+0x2a/0xe0
   __iommu_group_remove_device+0xb0/0xe0
   ? __pfx_remove_iommu_group+0x10/0x10
   remove_iommu_group+0x35/0x60
   bus_for_each_dev+0x83/0xd0
   iommu_device_unregister+0x3d/0xb0
   viommu_remove+0x25/0x60
   virtio_dev_remove+0x3c/0x90
  ...snip...

iommu_device_sysfs_remove() will set iommu->dev = NULL after tearing
down the corresponding sysfs entry. Then iommu_device_unregister() will
iterate over every endpoint device attached to the IOMMU and reference
the null iommu->dev pointer, specifically via call
sysfs_remove_link_from_group(&iommu->dev->kobj, ...).

Fixes: edcd69ab9a32 ("iommu: Add virtio-iommu driver")
Reviewed-by: Niklas Schnelle <schnelle@linux.ibm.com>
Signed-off-by: Cam Miller <cam@linux.ibm.com>
---
 drivers/iommu/virtio-iommu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index 587fc13197f1..a08474eeed58 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -1254,8 +1254,8 @@ static void viommu_remove(struct virtio_device *vdev)
 {
 	struct viommu_dev *viommu = vdev->priv;
 
-	iommu_device_sysfs_remove(&viommu->iommu);
 	iommu_device_unregister(&viommu->iommu);
+	iommu_device_sysfs_remove(&viommu->iommu);
 
 	/* Stop all virtqueues */
 	virtio_reset_device(vdev);
-- 
2.54.0

