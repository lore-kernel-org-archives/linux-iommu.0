Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155100;
	b=MmvP7j7XyIM7fH6e7jVxNul+NLf4M/946d+v18idWppPkfPkOo0S/6vjgJlZxZgm5pAa
	 mjbVkR9Qc5m8Nv+bRz+9LRlAoH6G7uOaGXgH++99nsQHN9OuLCOj4aQER9EvWlwsveo64
	 JVYQQN3q3UVvTE+VnNYo+/4ImncZv6BAP0qOmGaqo1btJo7BOlo3TnFustnnG4bkqJ7Bi
	 tklw9pPxPfiWInhIyLwd01GoKr4jBmiVnoe+A5SX2MFZnxpCOnNl4fW1ZwPFw6TB+Rwxs
	 TuC/OSa8DlwsD1PstcNcVks5MB0vh6hT9boxgA6d3auZzk/CCTAHYn6OEbr9XLTPOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=;
	b=k1Q8508kP1hny1Bo9NQtANf8rYwZqKudp3MGbJkBMfnIq3GQfjhZzMhkH1vbxQ++vpfN
	 5nLOZcctGyI+SAWvgSfVhULtv31m0IrvwYg8f2bFTACZr6/pnKwon9s6FKstJrOmo+bSN
	 oxEoaj3jBkfe8Nvk5vbwcStU5Kn7bkq9szJpXlR8Khe91PxPFIDXrpbn8vyE1HV33/LYL
	 d084BfWlPBR/9T8OudZ6+eseN7bRXneoUsqBnv19bFfYe1qjAcFTjnIh4BgjEy4lQ0phi
	 ryv9w9mfUQ4ucVNZoMO/0WzBnPawtxbNXIHAIPcAB0PfyLNq9EbQZIcgWtagXQz++0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PeyUcmFW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4Sqagtz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68B6606A31F
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PeyUcmFW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4Sqagtz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKkmwD1534106
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=; b=PeyUcmFWUtTBme1I
	xB7qNKc3XAX1eBLLrY23vXf+4kkbRA0q4ym2Rxoy6IhrQbDTfUwwDbkbU2+gCK2r
	lmOnwuuGx9+1Pj2u3ZNMJi6oJpfmehLf+0qxdtV9PpNT94J4Es8l8XwZ6OwwTd20
	+QA+NxNjHtqLxRoxdpyDIuKwaEMhhJlbIoi4nGfVz2zDawTln7gINYnqcyBdB2/8
	hNjAZkzU5Rz2Y+jH2XWKxMZCiLDysC79KAlrQqDU4iC/XCkw5/Q6ayzuzKhrQra3
	sg3/zKeQwg7l9SyHh04jcEAW52cs5O56V+VZLNCnPe71HZMgqD7t/K8PmVkyq/8S
	Wh2fEQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g00ckk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:38 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so417387585a.2
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 15:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155098; x=1798759898; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=;
        b=V4SqagtzRnI0KPjSPH1A3A3oyQU3Wc96UxWggzZD5/Y5fVTi/ibSCuZBfZPCmdLcZz
         47ECbSpzRmg13WgSwwHL6eI84N+DR3eVIQ2sGU3FN6hE2/Se7Sfrhi6YMZ/A522c4i+0
         9/vCe1NVtONCjaYPjmXQbgkCL4uDk594uziGYPQaVY56/fMzZ1KJK7b87iFy5fGhmEQT
         KQEn0hKS5VnXVro9GBoZ5UnMcdo50LXQEzFbldW333Kq2xFMrws4DX4wIJ+tbmj0RXVB
         dsnZFtmtJc3hiU3HKgPbL3lT0NF/gVOTy3z8V0y0SHke1F2Jzvb87xsEz14U6b6coRfU
         C9KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155098; x=1798759898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=;
        b=z3MeukD5eECpde27JWFyA0IX/0AEBfcc73r/ih0922O7oIE+TOnskx3sgGwWMcDXHo
         ImWFK5dV7TurRBNEDR8n6hwytANsfcHUwZv+tpryth1woPtNuKZJ+d4amFPcfsJp5Hld
         p+vzw5etpfMj4mVI7M8oagcWFYI6NfxM3Vs/bYG72Nzb9XePUKTyyvMVH/GyowWs8b7T
         MKyO3L86+JFpdW075nBqy1Xt0XI4pqWX/FW6L/EFBn+dqvLJGul64H+iGOK24zEMbld7
         096EIF7O22+gLZJd+tY1QDTgngcGtkcL+OUXwuvYeFOnmiZZUCaK0dfq39t4YTw+ese8
         zW3w==
X-Gm-Message-State: AB4q+uFCN+KWHLddxjU0hVcyWdUMuIg30KJd5ESeZSE4E/HfNj3aiXUX
	b2rLTswRKu8xZfG+A3EoK5qw+drOUssZn4Fr2fXbWQWLHTLg1qX3HsfglkAAmSVcULwhPzzE9+5
	ZoKhlD77EVA5/JuceEWzZkBlShf56G9+lGoZ+LnY6YY7/JP3GMpIwqd0M0A==
X-Gm-Gg: AZFdTZekjSaXn4Kb/HJ38SkVkeCysjkA4pbHU8qNuqihou9Wxsrmn6A76/hjTtNQSzr
	cjxMYKkDiWv/vrsoRF3IGkq5P0lX/+pEWAAcfcN+tTnjYIhamso9jhuIWlBRwFF6hTySMs4ktWW
	dh+61gM/uF4zrYh+gbHZZX8D+WxIpf24jzFJvyFx019e0HI5h6p6/rlHeXxCa6nz4Y0EeS/j/lR
	wi8ndkc2LkTEwbHzh1guvTkfnb0wwuZnClEwhii98S6jnjKqXzvEQXIqqxZPAa5V4nkoNMA0ind
	bGAFMEq+kFzxGUwc7unnB/YhCSjNnjqK/4am+Yjchu5dHfSLX+Wh+/TyL6MM7ArqBmbcm0NcocZ
	Z3J5YBLwQBUMHHcAFMm0GsLbbWtB6JxSMsgIYhai4goZfNk2TfxppQOkF4F8ON2uQ+joCvmS9DH
	C3t176jvmtNuyBK80yJdPlrO5al1rDN8BHr6FkG4iMtA3nAfk+SpIo+Q9I93mUGjjyEyFh7ScO
X-Received: by 2002:a05:620a:4449:b0:953:422f:871b with SMTP id af79cd13be357-9562ba37f46mr1886660085a.30.1798155098067;
        Thu, 24 Dec 2026 15:31:38 -0800 (PST)
X-Received: by 2002:a05:620a:4449:b0:953:422f:871b with SMTP id af79cd13be357-9562ba37f46mr1886656285a.30.1798155097612;
        Thu, 24 Dec 2026 15:31:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:06 +0200
Subject: [PATCH v3 3/6] iommu/msm: use the IOMMU device for page table
 allocation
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
Message-Id: <20261225-fix-qcom-smmu-v3-3-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=VIS0R0EW2yb+wykcUg7sRv+J/G3XK9Z4kKONfF58Wg8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatDL0i8rD8u7pDtaDRYVqRLQSGDV1INviEBZ
 2+a7MjCLiCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rQwAKCRCLPIo+Aiko
 1fpqB/9Q+5eokMJ111qipHmjh3yj5Ja5BbuNV2FNPlVGueB/NhwbWePCpyjqdmOiTLcAbRphD9x
 /qkDlLAletYpKxTvLDj4nusvWXHOQnd4vdmpOUXTFlSmIkx6ys+9HpqQkWiuFXBrJcuKc444HKW
 5yp+0vlbIKEiHpqwyjwJvoHN2jz9i52Unkc+odPcrm5cubc7ssHSkJHo4KZqcle7cZ6SVpCLpEk
 ayUSqR9SR/CyxxTUgLV0BOLa0iWjWZCVzSNZU1v/G/41ByE4IFgPyjfH4I7pcpsd2Oq1jciz55z
 dvCWdVxwKv/AdGTpUZMD4+RybGQCISQJFZ24U/xXq/LATaW5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXxSLOWYfZ3rKA
 JMp6HuX6YvqvVE1YLeB5JR7//UDom54QJfR4uMYubMD6YjcosByco9fLo5VUEAIw7A34+jMTWVX
 REWaHyKhbl/Fw8JyXFo/cocNI9FFUP6zOdDYm+i/SlHGHCZVVB+3r9Dcz9us+IVGrdxGvmRo51J
 raFQ1ZOmjQPiKtoarzFLu6wH2dW5Vthz+TCfCkWveMryBiIWXxt32p/ux//hsryvfBnYZNCtDlK
 xB8jWGkjhHXgpGk9YqoRr8RgOKolvLelk8RAqtnNk7/D2wxZ7kVanKSRrIrI5q1a1mUOb3lSBEN
 GzZGk/GZ1EfDU6+9ktNnnRx9q55H3XSo8e/Z7SZvrIIz0N3zjKsF44B9YkjkYuJ4ObSbjTwvYVW
 CriaBbyhkaptglewv0bMA453himOpVW9OpKLus5u+o2/aYv25wvOFPFRu2oFSNCkCm1XSuaKINZ
 R5r1KZ7jpR9hTGiToQw==
X-Proofpoint-GUID: aKM-mKLYNf7AuXVJghCXJaLEDWWAEDXJ
X-Proofpoint-ORIG-GUID: aKM-mKLYNf7AuXVJghCXJaLEDWWAEDXJ
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2dab5a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=qBQ8OOdg5lpXHOzljU0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXxSakplH8E6Rl
 nV/9pR0Lx9D97IZver65UOAZdapVRr1Ul4XGbJI3z2mDuSrRH3gjQX+FM5iKO7Dy/GpkTCL9LI4
 iRfqyfJISZa1EXlD3/mNCEf6dk8hL9E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

io_pgtable_cfg.iommu_dev is "the device representing the DMA
configuration for the page table walker": io-pgtable-arm-v7s hands it to
the DMA API to allocate and sync the tables on behalf of the IOMMU's
table walker. msm_iommu_attach_dev() instead stores the client device in
priv->dev and passes that, so every page table is allocated and synced
through the DMA configuration of the device being attached rather than
through the IOMMU's own.

That is wrong on its own terms, and on ARM32 with
CONFIG_ARM_DMA_USE_IOMMU it is fatal. The client device carries a
dma_iommu_mapping, so the tables are mapped and unmapped through the very
IOMMU they describe. The mapping happens while the device still has the
direct DMA ops installed, because arm_iommu_attach_device() only swaps in
the IOMMU-aware ops after iommu_attach_device() has returned, so
dma_handle ends up being the physical address. By the time the tables are
freed the IOMMU-aware ops are in place and treat that physical address as
an IOVA: iommu_unmap() warns "region not mapped" and __free_iova() clears
bits in an unallocated bitmap extension, dereferencing NULL:

  __bitmap_clear from arm_iommu_unmap_phys
  arm_iommu_unmap_phys from dma_unmap_phys
  dma_unmap_phys from __arm_v7s_free_table
  __arm_v7s_free_table from arm_v7s_free_pgtable
  arm_v7s_free_pgtable from msm_iommu_identity_attach
  msm_iommu_identity_attach from __iommu_attach_device
  __iommu_attach_device from iommu_detach_device
  iommu_detach_device from arm_iommu_detach_device
  arm_iommu_detach_device from arch_teardown_dma_ops
  arch_teardown_dma_ops from device_unbind_cleanup

This is reached on apq8064 (ifc6410) when the adreno GPU probe fails and
its DMA ops are torn down.

Locate the IOMMU instance before configuring the domain and pass its
struct device to io-pgtable. priv->dev has no other user, so drop it.

Fixes: c9220fbd7741 ("iommu/msm: use generic ARMV7S short descriptor pagetable ops")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 70355384616d..ece7b2d4913e 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -43,7 +43,6 @@ struct msm_priv {
 	struct iommu_domain domain;
 	struct io_pgtable_cfg	cfg;
 	struct io_pgtable_ops	*iop;
-	struct device		*dev;
 	spinlock_t		pgtlock; /* pagetable lock */
 };
 
@@ -337,7 +336,8 @@ static void msm_iommu_domain_free(struct iommu_domain *domain)
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 }
 
-static int msm_iommu_domain_config(struct msm_priv *priv)
+static int msm_iommu_domain_config(struct msm_priv *priv,
+				   struct msm_iommu_dev *iommu)
 {
 	spin_lock_init(&priv->pgtlock);
 
@@ -346,12 +346,12 @@ static int msm_iommu_domain_config(struct msm_priv *priv)
 		.ias = 32,
 		.oas = 32,
 		.tlb = &msm_iommu_flush_ops,
-		.iommu_dev = priv->dev,
+		.iommu_dev = iommu->dev,
 	};
 
 	priv->iop = alloc_io_pgtable_ops(ARM_V7S, &priv->cfg, priv);
 	if (!priv->iop) {
-		dev_err(priv->dev, "Failed to allocate pgtable\n");
+		dev_err(iommu->dev, "Failed to allocate pgtable\n");
 		return -EINVAL;
 	}
 
@@ -407,8 +407,15 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 	struct msm_priv *priv = to_msm_priv(domain);
 	struct msm_iommu_ctx_dev *master;
 
-	priv->dev = dev;
-	msm_iommu_domain_config(priv);
+	spin_lock_irqsave(&msm_iommu_lock, flags);
+	iommu = find_iommu_for_dev(dev);
+	spin_unlock_irqrestore(&msm_iommu_lock, flags);
+	if (!iommu)
+		return -ENODEV;
+
+	ret = msm_iommu_domain_config(priv, iommu);
+	if (ret)
+		return ret;
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {

-- 
2.47.3

