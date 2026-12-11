Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969190;
	b=JUmk7WgDgHZb4vpM9VyGbBu9sLWg7LMtnt3ArS1sFIXQKw8+RSQwjTKRjAu7KSPe9EbX
	 hM74MGRFUgY7iy4Ki7nPaIT2lT7D263DL2FZ4Z0+uccveWyzwSoKGaCl6/4ztC862Tcvy
	 CVfWoNTWOe8zXauQy6e6pPqfTqQH4qZMGXg/Q6Mu6SNLONt8MQf49hEtwCkTqzdbg8cPA
	 y6LRIkOXSJviyadOnU3Z25p7gLzjOsUMQsXH6p4rLG8caivwvtmeBOR+ENyqJSNX//iZD
	 zZBcdmmAe4FECZW+en8MxuoxzUSTHZ3GVJpcIy+xTgA97o0OCcPSQ9YbOjJIR3Tp8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1OihrjE/7A=;
	b=Oo0O0gnAUvw473cWPHHzTZYySxVlzoyg57ofs7tBKphm9YQY3TeeGKkqc0LCDsf9tJOR
	 lVk1U8uu4ymiX3YeNoMYTwNcq8wXiadk5H4IBcMSmUGGcWEpjpazYGeYvMWJ2Pe/nybEr
	 yZOeF7TS1jxFhUXHcgIpKXKsaTc4z24neezTvq6XuHV1sv/Od0qGD733TVVLUoWn3xWPe
	 a29u4daTxpDGbd5jWDoi1zwmyblO79Qh7vfm9naip0MepQJID/yajGDYVDBg8QospEJyJ
	 2i0c6SOYngz84hhwpeWaRysUhIh9o43VrAK4DnjaQZFah7/9C00yIh1P1Yi7zkUx0zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RF2n9J8T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="STv/Su3Q";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1387606A31D
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 06:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1387606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RF2n9J8T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=STv/Su3Q
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u4t02870638
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 06:06:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1O
	ihrjE/7A=; b=RF2n9J8TokEsajfW1SVrNzHAgZCUjqvXIa4H4EYCgGWRUzB4ZsF
	6iBn2k/NQmdMSAx05nXO+x78waRCD+DCNdKttdPPaMficciAXU2Z6brlQTDuDNDA
	GRpZte7rmsXOiZ0bLOHzE8y7EgHwK1AU/RMX09YVGEftuuGNui6oz6LZPbZY2ZgM
	MvixosXjEafN70KtKn6tUa4yAjSg2OaraxNNupovZCOByhMGS6/CXjJRehJ4zTrx
	G/wLVY/8nNZrkhinLngt8rz+I8ouY6hMGqSpDpxJ8MrA0WPjZmHkGOZp8Q+9hJXJ
	M96aWjwmaGTvgTcalWSuHaJHjZaC00X9PBg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb95vd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 06:06:29 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso327595b3a.0
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 22:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796969188; x=1797573988; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1OihrjE/7A=;
        b=STv/Su3QZSmH4BmeycNZtgaDpJ81t0f88FxHjtLWlD/MDUpykX4xC/O6Mg7J9l8X9Y
         npiVu4OdT3iAMBRD3sIUKa9/3J0xw1BuFg41Z4eAOLGfChjtDmpCMZ4VyC45hgNuDwCi
         DGZYNjT+YCNDxgeegDHdZx/9mR9XDgx+7lnt2cNrEApEoMpMljf7g2Z23O1pxfFVmv3L
         tCCAM+YWE5g3xwQ7hnkW2Wg1G8ewMKGE/OPsqzQg7mxZNYI4EkPV+oWM/0oe6fJgs0wp
         Tol/5PdeOhI+bJfOShAWyylt6BclGXEJ5y0CqOKwabSrxTBmuVJqlF1f2mBBIUqC+kZt
         q8XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969188; x=1797573988;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1OihrjE/7A=;
        b=bMKQ7z1EfII0WBPVhuzwN0OiEkA/Wk9pqbpHZ/5EHQXy3eDIMyNL2Slkn96b5uJsAn
         riy6FfQjAVCu6Cdy5nPVgvNDI+MXczGw+xqasKv5lCNas6hsuaPzfEe8dEXLHaM0LpKO
         j6lo7qHuKaWH1x9dSs5MpaPXt7SHFRMJ2+100BkgcC0kWybP8/9wlq0CZf2uXyAPCzyI
         Vr0DgQAiaGWvme242WOaA6/f7Zh7qBxyHu0zQ7ouJABCnMjkZ/6z8Pk4tQRsp1QKt9g/
         ppePUDEOap9KH5gwpmX2IIhOdt+MlEqbcnURYeiM8tWsYUrNQSKUfZdZ6UKoBXUQuKeZ
         J5Hg==
X-Forwarded-Encrypted: i=1; AL+hErFWmNP5ywxBLc1c5zG2SfdzUZ9RN30xFVTBFR2tmGCIu01c9XyFdzyDNAyOKUhjgcuMrmf/jA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFgFfRKRuaz5DRSPrDqJMxFBwoLW3AzJeieeaOv/PE4MFQ0PfLn
	MB+WCW/K/LzwU1KqN37pASagzjAibPCAgrjcfMsQAY/oFkDczrmsldSZ4+L2cC+1uxJHSxO6W8C
	LJ1fiXavma2oFWjqSo+tjtguhFzAy0I0AInMyZaIJhJlwgNfcRbhHi3CJ4g==
X-Gm-Gg: AZFdTZedrZ6Fc0hIZk99gDQXMw2NvF1cCKcUKoz33zPNdlvlX/3IuD9X0/K4icWqOCX
	WeesOHqxjFgvlfj5kVz3KWFQtc3oDKvrCO0XqQ93viJE16cBNYDS+ge7xjM+C0XzeAFLVNh6c9T
	bm7IwnUOPoO4RDxG1wkr8rkUfVwTH8vhwlWyO6viOEBagq7Yny+Uuqxm/sGaQxY2RxFtPMPr5qD
	BS+0UHmzhwK/1Ozxd5jm9ieclvk7r9D7+pLOvL+NkjwCmxYMyOX7KTg+MsHcD4mrzrGALIN2a3l
	zNqOp0zSJY0+goM+UOvqDbrggYoxxXztzJoxJosGmKBBVWO7PKgMy54rNaZiPjVPX4I/13KaUXw
	7CycA1+29cq4zuzgayGvDXRxxPco4ZTG14p33qNCXMu/T84r+b32x/RNFaPHTAIXNEOzuyJGsjf
	QM1vs98OpkKmXtMvUC30WBTU04DNNLOQjfByDc
X-Received: by 2002:a05:6a00:14c9:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8e7c7ab888amr1684129b3a.30.1796969188476;
        Thu, 10 Dec 2026 22:06:28 -0800 (PST)
X-Received: by 2002:a05:6a00:14c9:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8e7c7ab888amr1684098b3a.30.1796969187980;
        Thu, 10 Dec 2026 22:06:27 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e92sm857259b3a.12.2026.12.10.22.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:06:27 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, will@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2] iommu/qcom: Invalidate the same range on every context bank
Date: Thu, 10 Dec 2026 22:06:24 -0800
Message-Id: <20261211060624.4095162-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-ORIG-GUID: J7oCKDEjKXmAt23FStGKs2X0LyHeNIOA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX0+QAor1yff/P
 K1P/1VE9yTXeagmzSwZi2qGNmpvNXSL+eZzf0pkN4s7ryhmqh7oAMKXHtil/xj9uZx/EbYfO5m9
 bwKr63n6ZH09HwRTbPd0AtRIZ0TGCBNulYa7pUoQ4UPW9aVFrA/QwFfcyOpAtGVV8WG8uXknRUj
 jXSenplU0yKePHrUoynPaLywF9brWj80UG7qEl4CAxcZx3r9frxeq3i0bXHFsM95mAHoq0s+7+y
 pcXjt2EfmSoQ+9JWGK2dAHTnCX5LtS4kiL7r26wWlvMAGOhUxttgoSRFQgQeiFMf8YViRrnzy0X
 Zw5Qu/rTdiVLj0Sjekr9zuCR9UReRFRsi89rymnRR4/9ZhONEbsndQvO9vFhHvRGeAd9Ic6AxAU
 7iMoYU3QK2/L2MtGVrnMt3Ig3OtrRhA9yv7VBa3JijgzRs+9Mrl0WGFRhgb9SGg3b9mV6JbKvW9
 0IcHL1BAv/n3LDCIRQw==
X-Proofpoint-GUID: J7oCKDEjKXmAt23FStGKs2X0LyHeNIOA
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b92e5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=WsxGCc7Tg8e2odjc1tkA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX48CfLXK3qaQP
 G9g7zLqVpbGdExpw3m26P6liTaydHYQBR8YwSOkciEhnJS0pd7Lwi9IPAVPN0lKEnplB2eiMyh6
 BWnW9yGmP1xQb0YOJDPxgX6oL8rQ91s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110024

qcom_iommu_tlb_inv_range_nosync() loops over the contexts of the
domain's fwspec, but updates its iova argument inside the loop: it ORs
the first context's ASID into it and advances it by the invalidated
size. The next context then starts from the end of the range with the
previous ASID masked off and re-ORed, so it invalidates
[iova + size, iova + 2 * size) instead of [iova, iova + size).

A master with more than one context bank therefore keeps stale TLB
entries for the unmapped range on every context but the first, which
allows DMA to reach memory that has already been unmapped.

Use a local address for each context.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Changes in v2:
- Send as a standalone patch instead of as part of a series, since it is
  independent of the other patches
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 96903cd9cfc2..c52e7a9f8233 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -156,12 +156,13 @@ static void qcom_iommu_tlb_inv_range_nosync(unsigned long iova, size_t size,
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 		size_t s = size;
+		unsigned long addr;
 
-		iova = (iova >> 12) << 12;
-		iova |= ctx->asid;
+		addr = (iova >> 12) << 12;
+		addr |= ctx->asid;
 		do {
-			iommu_writel(ctx, reg, iova);
-			iova += granule;
+			iommu_writel(ctx, reg, addr);
+			addr += granule;
 		} while (s -= granule);
 	}
 }
-- 
2.34.1

