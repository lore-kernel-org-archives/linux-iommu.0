Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985062;
	b=j/zq0I6rJO63TB+AzFH9Gc5skOAkVbkC0faC+nvCMcVPxdHK1zLrlrdKXuXb57CKKz5l
	 jtJ74+GZMFPkv7QoCtXO07S5oKP1oGk2S7zVXK7zEKMFclag2uK1IERWzPEAFjxOOEcRY
	 GvdN3GvDd/XP5J3IT9+82k8z+x+e5XfzlC4WNrVoQyi1WfyiUGekZU7zeLCtuXYlQNGFR
	 vQx+HVE6U/sco8ieioQFNhdACkSW87xMjUYhRkZtu8b9X6UY83cHBiffwyX9KeRryU77o
	 8vCItP9HAzpgRKWMKm4cDE1AlldSZNlmXL4OirL+L6riAYzUy23B58z7c5qmGPwFsww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
	b=SM3kw5kDKhd+zwsAtKhYgrzf3Qt7UU3cg6oyVD9UxU0umOrzu1RdevIqktlS2LOIDBid
	 DzDk8OjKSgPzyeEusO/y7jbozOBIEKa8JyB7h+Q3pcJ2zZGmdKV8SrzxSMI2EvXseJoG4
	 xY+lHk2XDceLU7vn9644IClBQlVgSIpCkU2XRwuKl1r74jEcwsTUqxK9UltKH9jbxytEK
	 AI2WVZ4FMyLpZgEsyjbFhi8JTTlYTru/XHBHBQPNFLoEJ9g+qinlnRAJcnsxjFJwDKbBi
	 3oYolYNQIP0YOQ/BcccHwvKqb2UQkDcoMqfFqImjwzRshlanctC7JRcyeDMElExOKGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuThoKl0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W83iRFjA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92074606A333
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92074606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuThoKl0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W83iRFjA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaJrw666124
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=; b=LuThoKl0mbIrVu0P
	2+rpZPwepdLaCunYhPUGRUjXnetB8zKT77nvoVhM2gOKbS4hz2LuzexZbhaclnIK
	cHYB0Y09EgroshQkZO5K4YmSpI8/k83A/t92wA7i9R9/PMV1smPu1beLeYXr7N5N
	vpck8p2Po67ls6YVmr8huR/QSruB0PqE+05zsnT3954jrFSAmoMMqUXO1iaeT7bS
	o4cUf5ZftZojWmpgXWwBygxfLqgIZzlMQs5O/iFOeGMV87MAZdanDcgtrtZS7U2+
	BQ4610QUwuxYa/C3fmfkBnswnrqQ0VKhxMlI9g3AkhTsq1NDClSD6JWjOigYPJLy
	UJUVNg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rc3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e09c4d687so194728685a.0
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985060; x=1798589860; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
        b=W83iRFjAUFRN2ilh2ZNVPKdLhHf0UFSjiCF9Z0xpbCUjA6xgOBsv2R1ABDB49fe6p5
         MEyUd+UHSsyr8+gZSm0i0XTmXfaWKsm5CaaN6CCnrruodd/XUFFbYvZHwGMqFV8apeaV
         dFoNSAVquOPCMBUNZApYO2od65FJfbzK00ic9ol+pNkm9CkGM9RitekoCejgn1AqiWFF
         MSGXKnV693mirqbmLW4+PJ9kG6uWHSq7k6+XN2o/C+MMbsHXdRZ8ePcyMs9PGtxexu1Z
         fM+0VQnIPXKqa7NAeNK6z/ATc5dmNGSzwdxTo+0bpiY/Mrj5ZSyQOiZJcygiNQocrFD/
         fDIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985060; x=1798589860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
        b=z1kCG93/iYfQgb60y0tHqTTw6TUwoKskuVieDvxbzCr6m04iVkHERwZNVSYNokRekD
         mHl570EcbwUWf2IQn2RKvQ+JuUwVEbZ9I6pRowj9yvOjUtgn0DEQibcwq2+JuNKhxIE0
         l1jxtryKwOcGheYDyp4ctUoK2dw1RniV0uuLJJXEFQrMF2PjtE93IZmY8c/HVwJXa5ZV
         bAms6ffTywaPV43SXmc4fhlPvorRjqhdhVmrM01MH3mhD5qPF3LTte5HsN6a9EbJACKH
         TuuSIOwrabqgpeXIGstu9NAnZLoJzGNevoFABtHoM5rjg0ZAvYTWVARYdlEWdO1Laqkw
         bWxQ==
X-Gm-Message-State: AB4q+uFyjGwTA1/SlGBKhGX5AuM3sm6SXiTPflxhdyH07Nck5+b/kqzc
	WlBd2wYdFU5SI4IuELmuOaD+uGjGpVtKGb6DERSTa3MVjXlQLX7Xp1viVsWdetf2pKp6VsB96Hk
	btzw5/wIQJTx5ot95TFNO7Rpm0Xm5u8v9fgsh/nEa9BFGoAgp4CiO9sAfiA==
X-Gm-Gg: AZFdTZckw3jVtGRuGMdmolzU9OCYGI9upHLhtcoZSqYjPXquuIW13z0GrXI4jhaEpPZ
	mM9yAQMI5THLfxbvGLoTeaW9J0Kn0LvidK6saevikmj+3QGur4orH6j67pMK3A2kOh3jriGs/WE
	VF8X+U774/YhubqS0ng3Bpto5aewLC3iTNZy7am/bb5kRHeOGAjAIcOJQCOAHNcCRujhM/PNAjl
	zQ5ctKy0+dkj4LE4kv7heG6IrFE2fSUCbWU477q463m+C4UzbPvKLORGSMtQYEB7PDV9gQgX/1P
	1vAotoS4esrScokbcmc8imQ6A0n4vaj3aa2xWZIrcDUJ70XF/ohPelmPkyHTYy3tQ8z/sCoc8Hh
	Y6o/C2JoBdC7v+7aLI1OOegp1RuaOW0unZURH0OzVWsHtuYG0Ql22EYOLqvst99FA0s1y1ozF/b
	ABb9C0mTgTlKFta9SVONaQNYLNjOH89aGMbsXlIdWyCtdxLbZ9e06j7PlovUMX7FGJNZEDGgEr
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr733433285a.61.1797985059929;
        Tue, 22 Dec 2026 16:17:39 -0800 (PST)
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr733425885a.61.1797985059340;
        Tue, 22 Dec 2026 16:17:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:59 +0200
Subject: [PATCH v3 05/19] iommu/qcom: don't touch suspended context banks
 from the shared IRQ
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-5-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3768;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uVg/8gzmtSOygKBOqyc6ccgd7vDDd/NHizb34RN+tzg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL/4ny/eOJXfc07/7s/RG+9RXzJIpWB9JTi6
 CroKCH/y22JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/wAKCRCLPIo+Aiko
 1WARCACaK+oSXfaULoZxKxSLXgXV0YDzfUZhCvqGAkLzNHgm/BKDADmXvnOKBtnwly6LAWK1/CJ
 FRMX7J0cCEZuPbKJKEE5M9FLFI5cNaUP5KvHdfGjVbz6cn4BhK2kzM5yZvhI4l88+d5gVvLVSUk
 aSLDBADXXO9gLZM8py5xQDmWbzNN+cc1vt6hqumiuyBvXBgCN9uGoB2EpfMDq1LJCBaUGxxhukt
 xat66x5aIKyz0AM2cM5Bd12VhHlPgninNul4c8/vIOafduNAooKv6jl3Xw5AbHKDYBEd+G9iEIj
 ofBhi3WxdZIYUCbl310KesETjnja7StpjqpeG9bE7oPSb0cY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1324 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=MoXYhBvdWetROAcPBqQA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: nFcjNvOvKDIJvX1UiKkF81p1TFQkV1M5
X-Proofpoint-ORIG-GUID: nFcjNvOvKDIJvX1UiKkF81p1TFQkV1M5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX4oZHh+8fLlw5
 SJ5DoScBYifiibo1WLelEoluJ8G0F1xdRe7HpEsUlAedcTvwXzDDbOhBjuacuHJaDta/YZKCnx0
 /+YdcSfHQJFPVl1FllSPu0AhwB5fHs4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX5VDMXbqyAJHl
 3qTp4UW8FMUZ2CNnqKHl9IbDC7BbE4tedsm7Sj99mbZqtXFWB+5q9wInIyCuh57zWs9gwBGhDwg
 6Zp2fcFvOGwnHyy6JxdS0Ea+8fPIzFoakm82y6tK3/L4u3316n5+2VZKVon10mdisGJaBZJdZSA
 MgdBJpi+lsdY4b2z65uRi91mthVLIXSEARnA1/xNIQYEgmBCrtNvJG2jdiTUjfI4WTHRwsTz9/h
 BQPKH83jZUOoBG4ho32DL3FhHk/3cHCk7oFizTEe4tKGGBko0Ft3v++aDaOSpV6IHBUrwvitN2h
 Fh003aswegrt7pefbcffbvO4FzTJueEQ4dv/xNUpmqcQoPkzp8TUoqdlEPoIPLobbDrFEh4E4f9
 zbSyJxGg5C/NDO1P3mWL9eb8k6sll0+GN7uFCvIaDDOmvYf4uYs31NE8McM0zTvRnh5kCoeT0hw
 hydBKK4EZ5j7a3Tjt5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The context fault interrupt is requested with IRQF_SHARED, so the
handler can run because of another device on the same line while the
IOMMU is runtime suspended. It then reads the FSR with the clocks off
and possibly the power domain collapsed, which on Qualcomm platforms
ends in a bus error rather than a harmless read. Nothing orders the
handler against runtime suspend either, so a running handler can also
have the clocks pulled from under it.

Track whether the IOMMU is powered under a spinlock which the handler
holds while it accesses the registers, set once runtime resume has
enabled the clocks and cleared before runtime suspend disables them.

Runtime suspend does not handle a fault that is still pending when it
clears the flag: that would mean reading the FSR of every context bank
with interrupts disabled, and on MSM8974 that read on the Venus IOMMU
sometimes never completes, wedging the CPU at boot. A fault left pending
there is cleared when the context bank is next programmed.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 32dfbb04b002..2277ab8263fa 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -51,6 +51,9 @@ struct qcom_iommu_dev {
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
+	/* protects powered against the shared fault IRQ */
+	spinlock_t		 pm_lock;
+	bool			 powered;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
@@ -189,9 +192,8 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 	.tlb_add_page	= qcom_iommu_tlb_add_page,
 };
 
-static irqreturn_t qcom_iommu_fault(int irq, void *dev)
+static irqreturn_t qcom_iommu_handle_fault(struct qcom_iommu_ctx *ctx)
 {
-	struct qcom_iommu_ctx *ctx = dev;
 	struct iommu_domain *domain;
 	u32 fsr, fsynr;
 	u64 iova;
@@ -218,6 +220,20 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t qcom_iommu_fault(int irq, void *dev)
+{
+	struct qcom_iommu_ctx *ctx = dev;
+	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(ctx->dev->parent);
+	irqreturn_t ret = IRQ_NONE;
+
+	spin_lock(&qcom_iommu->pm_lock);
+	if (qcom_iommu->powered)
+		ret = qcom_iommu_handle_fault(ctx);
+	spin_unlock(&qcom_iommu->pm_lock);
+
+	return ret;
+}
+
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
 				  struct device *dev)
@@ -827,6 +843,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	if (!qcom_iommu)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
+	spin_lock_init(&qcom_iommu->pm_lock);
 	qcom_iommu->dev = dev;
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -939,6 +956,12 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
 	}
 
+	if (!ret) {
+		spin_lock_irq(&qcom_iommu->pm_lock);
+		qcom_iommu->powered = true;
+		spin_unlock_irq(&qcom_iommu->pm_lock);
+	}
+
 	return ret;
 }
 
@@ -946,6 +969,10 @@ static int __maybe_unused qcom_iommu_suspend(struct device *dev)
 {
 	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(dev);
 
+	spin_lock_irq(&qcom_iommu->pm_lock);
+	qcom_iommu->powered = false;
+	spin_unlock_irq(&qcom_iommu->pm_lock);
+
 	clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
 
 	return 0;

-- 
2.47.3

