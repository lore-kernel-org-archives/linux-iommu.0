Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985058;
	b=rj85cisfasyDQ5h9rAgjxIUKXCeCyGElbznqX5/CRD6vQLserRl8zCM1T7tOsSGa+BSB
	 YIJ8EzscfnUyY6PD7BEqwQhBz8BiNXQKPFas35E/9JAeeK43e4i4FKzB9GEUrF0yDc0sn
	 XkaO9EwCXF3iO8UIOdE4FkFtPM59EABBfJo9xx19TdQmUTvNGOx47emHQNekgDVGp0Plb
	 GmdL+PaaFU3mwLJzCGUnBRRhuPkdXkejPKQTMAud1nA4tdv8f5lBHO7XJ3BEOoFH6XxpM
	 WEg3saRJzzshEaPULPJN6yBHh9LDxX4MkPZ5FwCi/qa2rCHwFv735aJCr2+euRXB1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
	b=wSUZuqaF7VDTap1CrUyU84nMOwzVAunAqx5g0rE4Jzrxcp3NdVA866/HtPH/DgFYAkWE
	 v/Wks3aivlsZd22d4Xms9uWTEgvuIXUFwQTUchgauUzZ+w7EkCdrWhA/sZZ5nq76Jcva5
	 wQSMdL7UWU2xTul3ZHJHEkxmQRCchZ/pfK5iaYKzL9S8H471yzwfJrDTFOXkRqCrqFTl6
	 IzLYNyUDppaUcqmo/OBQbbOBRcu9+dxksh7wKvi/MsRl1cJBQ9bg0o6YfMBnFhTrTOr3h
	 qfIEky93DSrcw4NQCzPSTYacGN5z+GAi+CVDgv2XC4vFJOrxW2s3Eeh9k+p8qSnLhVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RVV8aKxm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRuh+zPw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D924606A334
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D924606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RVV8aKxm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRuh+zPw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZwDG366903
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=; b=RVV8aKxmxVj0t7vj
	0hHipuy4OheKxaK6adG3lFT5IV00tHxvh/9+D5FNxWDH8i/oVgLM6mNmVOq4WKOj
	7Vc3aultEzmEgKBzpn77gmeGq5McEt2e8MLYt+Q/qvs8clrYQGEzVBOwNGFWdbcy
	Co3VElfiAVmdzcqZDxHftelAcRDVWpnaS6uHWnwMjK3gAtTWUAghJPQTQarDmS1T
	f0Y3DT8KIKyJt+NLRawjV7iIBd4u2mUHdRqkkeHX/QO1svjrCf/IlGJmUDNeuYmq
	l4A7EALV/waXLlQZWDfluCmdXQrGgPMgJZbc9btBRitFVkrVFVL4Z6quY2dnMWd3
	GKWk9A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg8jwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso269908885a.1
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985056; x=1798589856; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
        b=hRuh+zPwErXAVUCHq/x3zGNrF3Sar7JV0UdwPvq+0st6D3ncQMtS0HvWNkw2sbOioS
         mCnXb6CwStJw7fjAhgaCOdiyZFZqX3oK58VMzJoygjUFVdC4ih+EUPsaIp4YP+6sd4xt
         b83yejLCGD4w+M9l0d0oU2gUX41yx45CVqEPipbBBt7wM2I9jzWGbsfusxAlwlWzkJDM
         sCukj9o8v1BbxrjjOMyt8HojvJE7nKS7kRv8+nwzOEzlSfxQTk3Jqtody10b7KM5191R
         rv1XE2ioIRmm2ZrMBuoAU4LRajeb5xVG5uIYnV1T9izGAmkiAq0q0/csiCTf9ds2lIWo
         r34g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985056; x=1798589856;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+tu3vfV8pAIp3dC0Nn9E1QjrepyTZsOqQ38Y1baLDxA=;
        b=g0O+uQ5ZTdGBKiIj+xshunK6D412XHMp//o+IajK2fvUZ4DeS9GU23AjKGAfG0OO0i
         U/ARRjgjfzaiYMtq0Up197sokv4m1sLOPRcMTabeillrkytbEJ1MbMdg43mk5xkZP8+4
         sCzKGy5yKH4hQdlCOCFUL58DY/VyxbSF3UM6NwtLEXt2jNq2UPgLJyVkmO9Bj6mTHCHS
         buIu9WlsCgiAGRjVjPS6fh/aBhg1kz6wBQfwp23SkXu7Htqk1xa0ETkMQ5qE0cJtm6oI
         AnPHZl2ZvntdAg0cVjtSlWgWpItwr+TZU5OUGCQVs+GfC0gDxjNw0Fh30QhOt6iKuIT4
         Mjng==
X-Gm-Message-State: AB4q+uG8jgpyJ9FL6ajW6a3P6oqC/pgJcHJWcFTt/pYauTtkJZKDZcUJ
	eMLqpy8hQHhIvzwgycJ6TNJnKALhvAV+rpr99CCPSDZEM5/2Cx6miDJa9oUuV8GFPVdU2awRnGk
	597BpdCWTFuk/zX0ZYhXj9vYZseakz/lUtQ8s7ydJpRg0qXpVKprbuN85jQ==
X-Gm-Gg: AZFdTZcV4XnQABtwJI5DtRLrYu2kNVjBNZud9vBFUqsgQ8Rp094FwlJhHWyJDaIc0rd
	fUEsIv6pTjVmTRaTPPvrOsxYLOXQFu4walWAqb0omaH3+MDweI52w9UhNIOjvWATp12Gw4pFXhI
	q5d66G5WOAFWk063DufhHwurFwBBR2AxEzzt0fMc2xeBnOJmMmEsGZ01CF0GAlPxiOoiX5aqXOA
	Q7d7SKPTJzQihfbZYxv/pBUXa773tLOKSOXmXX776SOsCVR5lEgIKyiKb52CGhj68to7EMiHn7+
	1kbYgqsjNbtVY+/bvMSdlQLq+gVNbVx1aDiiN4IFbxW2kTXove3ff4oZWWeJAg3lHmQ6Xi+1FNP
	nS8X39uvciM6rwfKKvx2aaHDPwt72GZCoEBbGsdR6H8ARkV0c0yyOPkL4IrG2dhjcDKvmcC6wwl
	fUCVFnat/AQabnhzjVTgaiScpIIfrpas924XYJgKVM87ZARQvFffcLHMD+Jr3Fu/sqNrMqV6E2
X-Received: by 2002:a05:620a:541b:10b0:954:3482:d5ca with SMTP id af79cd13be357-955a1c82e6cmr737020285a.21.1797985055838;
        Tue, 22 Dec 2026 16:17:35 -0800 (PST)
X-Received: by 2002:a05:620a:541b:10b0:954:3482:d5ca with SMTP id af79cd13be357-955a1c82e6cmr737015985a.21.1797985055342;
        Tue, 22 Dec 2026 16:17:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:58 +0200
Subject: [PATCH v3 04/19] iommu/qcom: don't report faults on context banks
 without a domain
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-4-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3172;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Diec0FN16Zz06FBQAS4twfdqfyZScZvxh8xHgDYweRA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL+I/IKrLnA4Hr5JXUnLv6OxlGeSKVf1xGFd
 KmXO17XexyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/gAKCRCLPIo+Aiko
 1XY6CACMXUm0dGhLwl5tr7LHcEWirrYZNLfzzDquR78Ml2/6WyltqWh1qcw59f0PffCDexKg3HV
 2eqW0r62ByUU5fNhFbmzWTLtS+nll5MAERd9h2dJf/MSZX69zfxYC7BfzydbeIZotRT79dtZaml
 7dBLBxI6QxCA9sHUxaaMenOu3M/0wTxZqPf6pRs+6FGGDUFrwq6yJQQMo0g4y2nznDHCPttb8V6
 ztqeOqz7RFuZyDPsznUF2x+4IHIdgpc7H0++j47vSC/R8faHqbWVnLUwBk8HVXQ5E3GohsVdY5N
 WQGlny5vevQdsxW2CVox4dry0hQi2bW/d59huAtNIGkxDP5O
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: GaAzWdg88ReUAORed1x_XIMTOlU7-FUd
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b1320 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=bieYQG2z9jeEDpsVe9MA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: GaAzWdg88ReUAORed1x_XIMTOlU7-FUd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX0Ly2111/0o4D
 TEylqU6CMYutXz+Pj5xgjvrPXdKpdcsX3W3DD6ijeM7WfBAX9kmj6SUbJXEQC5oT2u8cso3C9Yv
 +PsKJ8kMrLolOc0d4B2snlKUhDniNQc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX2R2mD1Qvb+Z3
 nCDNF7pwDj6oXbfLzWmkstA/23p3Npaa6PoXwBWlmQ/NJ6Cau0u0kEjTOThN4Ei8XjEAEJjaYIs
 qkg07Al0s/HDyXurz5S3XLoGd+yprSslhUT3+wmar1+lfqqdZIEBJ74sLvLMU1oKDpJZL/3Un2b
 ZF4K0jad07GB0Tm6IWirw2vNT08uj0SbhBEurKtnUupRz2eeWt4COC9bGeorRyoCdZvO8IIsjV/
 km72UKiPssGw2Qrh+x93cR4uOcms5damRUfYFXOPTx2igDVlykTg3M+vE/kkMxorITVMan/himl
 STjPkKwrOvrgKSzuEexVzMIHyL/qV55VbtBydlT1LiELT2SVqT2cWILKz0awGjapN9X8cEBX8wP
 1HMWmPT56cmk9cmL5oSyT37wKtTBJK+Hizdxnx7MqJL9od3PDOoWRoZHa4oE9NWaUuL3AiXCx0B
 wiIsqo2N2sdl/haDBgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

A context bank can raise a fault before any domain has been attached to
it, for example if the bootloader left it enabled. The fault handler
passes ctx->domain to report_iommu_fault() unconditionally, which then
dereferences the NULL domain. Detaching the domain races with the
handler in the same way: nothing stops the handler from loading the
pointer before the detach clears it and using it after the core has
freed the domain.

Read the domain pointer once in the handler and only report the fault
if a domain is attached, log it otherwise. When detaching, wait for a
running handler to finish after clearing the pointer.

Fixes: 049541e178d5 ("iommu: qcom: wire up fault handler")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8e2fb0fd22ff..32dfbb04b002 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -61,6 +61,7 @@ struct qcom_iommu_ctx {
 	bool			 secure_init;
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
+	int			 irq;
 	struct iommu_domain	*domain;
 };
 
@@ -191,6 +192,7 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 {
 	struct qcom_iommu_ctx *ctx = dev;
+	struct iommu_domain *domain;
 	u32 fsr, fsynr;
 	u64 iova;
 
@@ -202,7 +204,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
 
-	if (report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
+	domain = READ_ONCE(ctx->domain);
+	if (!domain || report_iommu_fault(domain, ctx->dev, iova, 0)) {
 		dev_err_ratelimited(ctx->dev,
 				    "Unhandled context fault: fsr=0x%x, "
 				    "iova=0x%016llx, fsynr=0x%x, cb=%d\n",
@@ -270,7 +273,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 
 		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
 		if (ctx->secured_ctx) {
-			ctx->domain = domain;
+			WRITE_ONCE(ctx->domain, domain);
 			continue;
 		}
 
@@ -310,7 +313,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
 
-		ctx->domain = domain;
+		WRITE_ONCE(ctx->domain, domain);
 	}
 
 	/* Publish page table ops for map/unmap */
@@ -418,7 +421,8 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 		/* Disable the context bank: */
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
-		ctx->domain = NULL;
+		WRITE_ONCE(ctx->domain, NULL);
+		synchronize_irq(ctx->irq);
 	}
 	pm_runtime_put_sync(qcom_iommu->dev);
 	return 0;
@@ -727,6 +731,7 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	ctx->irq = irq;
 
 	if (of_device_is_compatible(dev->of_node, "qcom,msm-iommu-v2-sec"))
 		ctx->secured_ctx = true;

-- 
2.47.3

