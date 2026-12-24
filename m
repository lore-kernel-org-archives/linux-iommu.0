Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106405;
	b=Kq0sgdw/TEZ9/GnCK+uYoTw4WTdGi0gG18MM6jPwSvCeuuHo1bMAGf8qLolFjk4Q8I64
	 4X7NerOwSx+tdusoMtnSliN0rMLkNc2Tg+GzfpeQQ/ZYZUgdxL+5w3N4Ya9gXt/L+AmjJ
	 1A45i2T5SLpimbXDifJz04uy98fj3CZri7BYaxoQI3mXXrqhsjbRFo7migVc8zBSLpxfN
	 ET62xjzoB9vW20QX32Tbe0A7TQ9hmwBngjkbyKkuPoSXiRntGzw9P2UiqxpFQoDWm/Jgb
	 e05fxaxoxCqQLdWoBlMaQWEHyVsdrpHPUGVaL7u3ESKqgf4LzJ3bU/wUp1f+rtPenEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EHS4Xx6hbuc22/tAtcLmUwStaI9vfiMr1CE4og4e/Ew=;
	b=3DeRBJk/33tQcjTy3pN4zCLJavJwmjGGHDKoijnnFEL9Q0159w6KscdBLRPFE3Uy2gOd
	 +Mq0ve5cpPXwePdVwd38prGf9/5a0mXDA5jSsKP1r9MGtiHDek/E//uk7qvdLzE7UlIJ6
	 HX7AO+Uzfs11hYIvjoREmi0pWVcRj1pCOqE5NbsJOqkT7ySVFjmh/F8wKGBqg0nkoy+7y
	 34A9coxa+wABns5G/SJTh1vAdUBxwygINvrK1HOXJLYUQ+uFCoSMtjPKMLft15Qv5xWPj
	 20RHMopKd5BfA8HaSIqXQKRHHOQyrF8nb2TFQ22CKAULLNVOuGNYz8zKq8zCawo6fuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ijCgPZnZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZ9pdzNl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AE8606A31A
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 10:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23AE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ijCgPZnZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZ9pdzNl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93O0Q1000209
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 10:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=EHS4Xx6hbuc22/tAtcLmUw
	StaI9vfiMr1CE4og4e/Ew=; b=ijCgPZnZfQKpRL9REmrIrNBoJDdGdkcAbePTFd
	txI+BcUpT2db3w3zHps7AwY6foMKKssorJ5qg4RcdXavnPH/slr7Tm4WFX6e1yLX
	otJmLHg4jiZm5cdePjc2GTNsW5+LEeLgJVS1co+VYGzFuvHH/9b380rbCAi/Touo
	+ZAiZ+VsEw4fI9IusIHwa63uKT4VL0H6MrHloSJ7XAPtxL5d5HLVJqKG08BIu4c+
	cqC0yr8EdMOFI3K3xO9JWlQ5RLYLLio/saigIOLEhtoqOwoN5yz5Q9njP1xyIQc/
	rxmNFhhlMpPs6+LIOCW0P8GpexcZT+U3MEM3w4G0+LVbuU7g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamtb5q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 10:00:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f77ed2aefcso25266355ad.0
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 02:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106402; x=1798711202; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EHS4Xx6hbuc22/tAtcLmUwStaI9vfiMr1CE4og4e/Ew=;
        b=PZ9pdzNl2x/vNaVKRwZ37/x+JkZY6SaMav47vYz+/qdH9BoAELtuIsQaBJpgD1sT3E
         TAUDcJZ11imS1EFM8+4BvR0JLyI4myaKhfJCH5gOYM5/jSb951geRf5NnPplLue1m509
         yA0mNeY3h0+64HDHAQcMZLzqRhc0uKvkrYlhDAElaIL7915XVeq1wy5J7q5UA7X5zkP/
         hF2AmhPjb85AMrCiHls362UkO7qzUnN7WAnZqgV2AQIO4B32U+f1oG4oLJ88kPe6DB9G
         RQQIBuRZHjo52xUmaJT9i0zHjurpw/2sKOxfx56FCr/FeLWGrnrAo2uu49VEzf4DPVQy
         8WBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106402; x=1798711202;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EHS4Xx6hbuc22/tAtcLmUwStaI9vfiMr1CE4og4e/Ew=;
        b=a83YonBSZfZvnskPHYhnlzJiWyyZpeCemGUCd5K8Si6Q+oOeAExTXkQfeYXhF1GonL
         hhOmOhnWQYVWDKMaNoX3Th8RjL/ydw0FbNcerQwaruzxXwiTsVBLga3UhJwqEvTIMioy
         C58w9IqbJTDoBuakKebDS03zxLlBq22pC/6xaft7f+4RH7g9Y9EpJH91yLzQV69eMGDz
         4I3ySmjN40qbQmghJeVMusu0TDV5QsN3q6z7LlF3q1wUZzAubfHUXNWO3f/Nlbetca9o
         OlpaShRlHaB91M+C/OjogmywmaCrWf22ZcXsVCEA4u2YReZ7Achr0yg3NBzDD2UblDb1
         o+qQ==
X-Gm-Message-State: AB4q+uGkf+dW2N/ORlR+yuoMdt7y9yJkuyTUnzJWfE6hcnYExq9HuIBZ
	47tFMKZ9rOckfytpk8oWkuYJllhDesc9x+Z80DkSE37PGlkRI+VsSO0jUVnaMnLbCJolaY5MGoN
	3GceKjVMvcoFnXw8c4dm/2a1foIx51G20AeHjNRagCWxnvpxq1uI/YxbajQ==
X-Gm-Gg: AZFdTZcIdRd8m8eyVoW8dEy2lCc6KwZh79hLOZ9bmhJlV/FMG08D0Z1G0w7rLK1LKRq
	8HKVrvCxsOQgYFa0rV7po/w05E2WCD15ca+0k7dUqZC8nUFiwwPi3oSekWhvgD1cFvotzTPQk4w
	QTfmRKOx45jl7Ymb16VQhX7uIG8s9a2MpRoQf6lj+gv3kt0hU7lAdUSfma4dJHmNJmwbYg1xQHI
	X0oFHiJbqdo1MXYQJilBJ7M+N3egQw6kfc/9wCEfV6scSsMzxaQ8ceeGzlFlgbQFJ+evuxEG3Fu
	Ld2ttHARMzqLVwHo+QzVqIQ1xHI3njijLG76yobSaMIuF27kGtfT3K5UxWNYQ8jVSl1EYP5a6v9
	PzNHKIas4njj48vxd6kxBobA/H5wWxe9B4dYgnB3GsfN6Yy+aBAvDJq8rdG5Z2NblUqkcUjYuj/
	4OiJAUR+wTWcCBHVcNEwDETGfXMWgAkCGU9FqGfuNLjU7M2pC6k1Do8p3m
X-Received: by 2002:a17:903:32cc:b0:2f7:4b45:29a3 with SMTP id d9443c01a7336-2f771d44002mr67367765ad.6.1798106402040;
        Thu, 24 Dec 2026 02:00:02 -0800 (PST)
X-Received: by 2002:a17:903:32cc:b0:2f7:4b45:29a3 with SMTP id d9443c01a7336-2f771d44002mr67367465ad.6.1798106401376;
        Thu, 24 Dec 2026 02:00:01 -0800 (PST)
Received: from yijiyang-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm42240215ad.33.2026.12.24.01.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:00:01 -0800 (PST)
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:59:43 +0800
Subject: [PATCH] iommu/qcom: program the context banks on every attach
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-qcom-iommu-reattach-v1-1-1b0459c6c65d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAA/tLGsC/yWMyw7CIBBFf6WZtZNQYuvjV4yLAUcZI2CBGpKm/
 27R5bm55yyQOQlnOHcLJP5Ilhg26HcdWEfhwSi3jUErPfZa73Gy0aNE72dMTKWQdXgayNI4KFK
 HI2zmO/Fd6q96uf45z+bJtrRUexjKjCZRsK5NLwlzxcC1wLp+Abxmhu6UAAAA
X-Change-ID: 20261224-qcom-iommu-reattach-95aca650a078
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Joerg Roedel <jroedel@suse.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Yijie Yang <yijie.yang@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798106398; l=2297;
 i=yijie.yang@oss.qualcomm.com; s=20240408; h=from:subject:message-id;
 bh=Mv2SRciBFQ34Jwv+WCJI2g01btn7G+ZL//YsNtx2GL0=;
 b=b9K3FhPrTATRClYdbZHQ6lgSzMrfEYlOl9DVe+JhHGkTPt0W42tVoRmKOOWVN87n4wDmWHjJH
 QcqMjI7UmHjDBJL6+bvPJwhXllqErqWtbnJNz7NpiuebDXu44LdCvGq
X-Developer-Key: i=yijie.yang@oss.qualcomm.com; a=ed25519;
 pk=XvMv0rxjrXLYFdBXoFjTdOdAwDT5SPbQ5uAKGESDihk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX39ATZVg1Y5Ob
 yZKv4CQyqKROx0mqPenOZILGn1FQf0fu6byjcEP113ZOXKRReTdc/bSsn3XwYjJOn8OK4OTrOsd
 lripQGK9C9Td09RFY3sAVT4M9+HNOrQ=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2ced23 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=6Buy2JwQzMim_DPXD5oA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: nb2WUixltH6z27BWe75_qFVNAwJLtKAe
X-Proofpoint-ORIG-GUID: nb2WUixltH6z27BWe75_qFVNAwJLtKAe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfXwYV6jbAVpTCz
 CHhCZqXvYdP/Q6sx6e+2vYnccFtpeeQKGAq1sgkERX77rEW6Qq3AwLz2+/CS4zznGaWRV6bWumx
 EWsPImaeJuyULRSrin6wCH6q6C+hBcIn37b2DCMcL0CDt0VRfitTWZOnMwHM8NVq0P3+q/K3tET
 daNLdIg+ysO0x/y6AnrTCwSYfvNYynfgGXqTrIP7WjyocoOvE3YQrJA/DN5KMxkYpbe+8Q/lXpK
 EMF85hxOqDVd+5wv4K2L/Bsp1mxAgUMggMgC72kji3Irf8i9pTMVBfYFLys1YHzFq3hUGX6yN/n
 Tfp3e1/14YidfKhmL1RjSKEG/+dpsRbFtfjUtYekOIv1PKi/eQipkAUUDDvXdUy082YbUXsyfHh
 lFI8V9BFZQnkKx4oS+6sjlLUGyTaEa4v6mLFIVyHAnrphWYwx2fkQ2vjmDeIc9Yyb/sa8PXIDsd
 QxPrT+cb/wIv9kwY5Ng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240039

qcom_iommu_init_domain() returns early once a domain has been set up,
which also skips programming the context banks and updating
ctx->domain. When a device returns to a paging domain it used before,
for example to its DMA default domain after iommu_detach_device() of an
unmanaged domain, its context banks keep translating through the page
tables of the previous domain, and faults are reported to that domain,
even after it has been freed.

Allocate the page tables only on the first attach, and program the
context banks of the attaching device every time. Keep the early return
for a domain set up for another device or IOMMU instance.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e93e9824150 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -227,8 +227,19 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	u32 reg;
 
 	mutex_lock(&qcom_domain->init_mutex);
-	if (qcom_domain->iommu)
-		goto out_unlock;
+	if (qcom_domain->iommu) {
+		if (qcom_domain->iommu != qcom_iommu ||
+		    qcom_domain->fwspec != fwspec)
+			goto out_unlock;
+
+		/*
+		 * The context banks may have been switched to another domain
+		 * since this one was set up: program them again.
+		 */
+		pgtbl_ops = qcom_domain->pgtbl_ops;
+		pgtbl_cfg = io_pgtable_ops_to_pgtable(pgtbl_ops)->cfg;
+		goto program_ctx;
+	}
 
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
@@ -251,6 +262,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
 	domain->geometry.force_aperture = true;
 
+program_ctx:
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-qcom-iommu-reattach-95aca650a078

Best regards,
--  
Yijie Yang <yijie.yang@oss.qualcomm.com>

