Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155104;
	b=SAJ6vIuxWnFc57J4bP+ymTVVZGbdqT4QmT1Om6ctomKiElWxBB1OiQwRiXLrBTO4PXKP
	 /BNkyzGfIyxdQKkhbu2MjL+byCrbE2/gYLz5Wra4LkcAyl+a38URLKIGEKhWgqS/sFuQc
	 rG1TpLX9vcce+UJnoec0f6XdhqsyD+VcVnQ8mUruqA+ugrMyNHaw907wH5dfmLz7HaIYA
	 PFnE9xUaircbZzwBSlyp9mjfBKFP+YMgw3GMkgGjavyoW8oIm/DMyp7knR7FFr3AAowjs
	 OroXE5aVYq78Ve0U42NXChL2kiMS30pi18qwWJgVpdZ9Cv5moaOynWbmnBqLhnv90VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=;
	b=C+vStd10RTyyZDsrtrM4S4TkGmaV2B7/StRQw5w/dEuMqE6gGOAeq03pVGxPEtJFYV5K
	 sxzy7Zlbge45Udxz/PWXZtd3A9BerPpVVngLopPFZ3k4p+HYhBLWnZ1yzzAlW98sW85kn
	 /5gKwohltQwiULtsbB0vC7QA+HwXURJ8mD1i7hAAWvUGyrGRYmXnFMPq8lJQ3HFm56jOZ
	 bTJARHovW5ICRwRu2vjNd7mHEI6iWU+x5xka9m7QkgTah1kmV02NUFP9DtYt2YmNRQJkf
	 84KXioAStCA30idaHTVtDU25ijlSGLCM475HmxbWC1frakNOV10eoVosdF+69XgF0KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BB1vHj1d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUUWIYgv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE20606A326
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE20606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BB1vHj1d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUUWIYgv
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKlRl82524337
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=; b=BB1vHj1dk0OZvxHx
	DOg457qaDPpHaryngoxTm7QykLXulJ9RzGH70dhPBL2UWrh1RN2lgpexIH4iEX+p
	1E1oly8XAZEKW/dpoRRCVriTpC9G+S2UtTulVfElWXZtG5LyBrS7QufyRqCN2QKP
	1sgDsXnlwimKmhXEAf1s00vyvp5WSGl11LhnXypR9m8SJdhtp0zplqluI22dms1G
	QhKmgqduXbwDroQiIP36J0qqNt7mbF9W5CQAVTgcNJsppAD8g5irPTRbfUcnXlxp
	7iR70bjDLIIUvJphNouJxeX8AZaiWG2aJq5wTUtnf/l0HdKaDYhL3wt4VdOld5O/
	fTgBsQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamv9jb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9538d0fc59aso651744585a.1
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 15:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155102; x=1798759902; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=;
        b=GUUWIYgv9LhHupD6wJghdEMA8xglC1ohxHJERXv5Gm7spsonuVRQfxf/62eIZL34lc
         80OyYwIRrdp4ziGJQCc8UmSTaKRFCj/DyflOKr4fRM6MEc9+JVBc9zK66D77Tp0WaW0m
         MxBza4r0s4RJLCsA+9vRGBrI9DI3mV0RzQh9kud/3uZnV1hyWcsNtGfts6zs4hqHCs1h
         v2FDjMhhGhxwaWk4ZtQdfEDuf1+M3rT1S3RP5NKsvdBWapvmc3+zAghfKIwn0z71Q25h
         ATu1IUmb0oIpymXq7DBBydXSRxVb5phvc9jTkXsssgQP/GIFPsm6rWcIu7KUlageNTu4
         kQ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155102; x=1798759902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=;
        b=DfCWwhXt6m1MjSnTVOfcPq2aptR9bewITVVWoIlBg47FQMy3ePwBxxvGnEV2EYLtDE
         JHys8/I5LJe0mLz+7SKVmG1wPXnpz4PEV8q00zjytz77u9EHAbIaWV9ioLvTfSjGbzzG
         /HGddJQANm1W3w9L+jNi29wbBEDmZRMERP45vlaYsaY7OstWxxd7jaXuqCY8e7QzRrS2
         UqnlFiIQZUt0vqkq0Go7X0dApuLmcHTgGAW49v5iztU0cTLFNimVzus9bJTmqhH8y0JE
         uLg7CF7ymvtHPfmkxBzbN46hyXKc1ZUp6o9Xgv0s/wPzErAiv+Hwv2QsBm5fk7TkzM/H
         owfQ==
X-Gm-Message-State: AB4q+uH8TKxAYNrKw2Ml+/mBwEjhHUCbvwQusaKjPI61rHG/2VyTAWxg
	kdeCzuwLw9tTnKg6Is61DC2asAOaorL+VwzUHCEliru7YZyNGGLVFdXKORyhEl9fxXvYzewEngI
	eqGonWk6chVQ4dAeeYrGZbuUNx8Bu1WFPcdyxVJKuQ/khGMzXchziPt5akg==
X-Gm-Gg: AZFdTZds0tbDph7lGpyin6FnETbh65qKXyavjMQYMARAktDQmuQi+Uj0ul8wjW9VvG2
	XjLuZ1axA6mEW2D0MQZL5qpHrHhqqLWKLAtw/JG3tcl5tqahAUPb6nwJ83S070uNHXbYAHRfBDO
	1mJFl4zE8/KcSENN+g/y+bM5Uj+ce6JPMJ9g/EVNZnPrdL+PHu1Ao+AoKMna0PNdph4j8g3EcJq
	EW2P5rGH8VMjjSzOKeujUbjoYFAMcWrVEC+5PhYatqzETQcluxB7hbiHpqZCgrFSyBpq9+3ejU/
	31FDYa+cix7cGEd96GWg2Tey1SjSOMSJRBsyB/QY0QxYhkw4ODxCyqMV7du7Z4BLzvsSKf0GQqf
	PP5RbS1Uc9x+2UDtBfrFBjEDkmO4+4WTc7DRvcyPCvAGYn820azl8XhQezdZQw20mxrTvYi2F7G
	3PgXnqW0QJwX01PiKA+O6O7+xmDXkaX7M/iByfLf5P9LnEE7P4MIt0BpSKlySevV0Rr87TmDuB
X-Received: by 2002:a05:620a:31a4:b0:956:67d1:765 with SMTP id af79cd13be357-95667d1093amr1896402185a.42.1798155102376;
        Thu, 24 Dec 2026 15:31:42 -0800 (PST)
X-Received: by 2002:a05:620a:31a4:b0:956:67d1:765 with SMTP id af79cd13be357-95667d1093amr1896399785a.42.1798155101918;
        Thu, 24 Dec 2026 15:31:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:08 +0200
Subject: [PATCH v3 5/6] iommu/msm: unwind the attach path when programming
 a context fails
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
Message-Id: <20261225-fix-qcom-smmu-v3-5-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2651;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TClyWOgi04yrZJMghYFuuoZ5mDuecEgnYUszM+k1bWs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatFsiMHm4dl0kGFC83/ZDy4w+vhXzNNRAtRx
 P4P13i1FaSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRQAKCRCLPIo+Aiko
 1WhWCACN4MMB4TDj1U2pXcuojLEb+wGTnKPEQpbKQP6hU4rUcov3upnZm44if9WW8YqIdxBBjY8
 MyHV8267L9iRXDLPyR3141CzARTbP+6PThZmNjBBTcymHOVYBKWGYJV+6fijijVFB67CQNdyCBT
 DYB0ulBYizlQsmwaTBWc1X1XIou93ZJL9OIj38Gfebg4o29rrc1tSvW1AwBGgAsktd7iQ9jG7YH
 DCohOvjdxVboR1E5Bd5G0uNeaItCq1P6FH7Jf2PMSYgZkn04jo1nbulsAlX26pQrfcsPfW+zpdR
 RPZAwdpacZdiw/P+Xa9JwAJaSGbWgpTsiAoxhGBtCQKYE4P6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX2ZLm1+D8D8Y3
 H7UW9LiiEt1167X+n13lzP/msxaHVv6gbhJAyTeGJzufETYeGKVb0bZMIoUumXf4etfoPWMELU+
 XoMDyn1iECuhMs0LjU/CS5m1ZR8vpI4=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2dab5f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=AT4KFUPcHIxQAe9--scA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: ZsWpGH2hrid7A-pjmGODDZqzIJxmS0mw
X-Proofpoint-ORIG-GUID: ZsWpGH2hrid7A-pjmGODDZqzIJxmS0mw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX2yCdXLRsyNxQ
 p80NNf69xaJYYTOxsk7CvzqbB6PE5o3JgakquL6ZgKcJ3TPde3VkAk2ehpi2LS6GTZ3kJ3VPMIo
 +1g1n5B08GP5XnaTEf5vdjL7WVABPuC1rh1H9SVuTIFYyxxj+YHlerwb6H7UUR1uTqSliGrdIbB
 D0jDQk34Rt6+ZiYlGNofmIjDrIz/gG8vF/gkkQyNhokGDLXyfYRv28G4Ciyki03wQQMeYSd8yar
 Uhs4rFn36EPe49FPHzVvq2iVzpgcyzZJ0diNF15H24Cz9A00zhRha5AExLR/c1vpPsjpBLii8Tl
 cc+1GANuXpNYd5wyWLguMy/Q34oosa9RB2MwBquPlmsdEAGIIfKW9GI5+0Xs0fwiRPiLoUNNhxP
 HxrSnQdwE944Thwz4I/t4/ZpmejxuMXvPURVLU/BkrvE8JUOQgkpatE8pjYLJjyqg/yXk7l6Jg/
 jm8mef3QWOZiLzixcgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

msm_iommu_attach_dev() enables the IOMMU's clocks before it programs a
context bank and disables them again once the context is running, but
the two failures in between jump straight to the exit label, which only
drops the spinlock. The clocks stay enabled for as long as the driver
lives, and every retried attach enables them once more.

The allocation failure leaves state behind as well: the return value of
msm_iommu_alloc_ctx() is stored in master->num before it is checked, so
a master that failed to get a context bank keeps an error code where a
bank number belongs. The next attach reads it as "domain already
attached" and returns -EEXIST forever after.

Disable the clocks on the way out, and only publish the context bank
number once it is known to be valid. Report the error the allocator
returned while at it, -ENOSPC when the IOMMU has no free context bank
left, rather than turning it into -ENODEV.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 31eae65abdbf..dce9aa5475a6 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -422,6 +422,8 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
+		int num;
+
 		master = find_master_for_dev(iommu, dev);
 		if (!master)
 			continue;
@@ -433,15 +435,15 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 		if (master->num) {
 			dev_err(dev, "domain already attached");
 			ret = -EEXIST;
-			goto fail;
+			goto fail_disable;
 		}
 
-		master->num = msm_iommu_alloc_ctx(iommu->context_map,
-						  0, iommu->ncb);
-		if (IS_ERR_VALUE(master->num)) {
-			ret = -ENODEV;
-			goto fail;
+		num = msm_iommu_alloc_ctx(iommu->context_map, 0, iommu->ncb);
+		if (num < 0) {
+			ret = num;
+			goto fail_disable;
 		}
+		master->num = num;
 
 		config_mids(iommu, master);
 		__program_context(iommu->base, master->num, priv);
@@ -449,6 +451,12 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 		list_add(&iommu->dom_node, &priv->list_attached);
 	}
 
+	spin_unlock_irqrestore(&msm_iommu_lock, flags);
+
+	return 0;
+
+fail_disable:
+	__disable_clocks(iommu);
 fail:
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 

-- 
2.47.3

