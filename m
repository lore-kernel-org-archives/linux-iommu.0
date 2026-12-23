Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985054;
	b=32EbNNNmLbqRTGPUIMzJPAMn4fwQP1DZofsQ/jbmBzysbEJd2FARtFe9Cm3tGXsFsDLy
	 55ondgjSq1KjIp+6ddOO+9VPhCdOPoTKVbV0Anho6OLDuY6ihVPdlhHQTxXoQ3Mv9XVOp
	 hRIOoKNEtzc7XIvWNbSguFMGrnGB8rXgJLugO4k7pMD0hcACeFXdnS71Wl4mujiayHdtr
	 TfUeAq2X6Owldf9iqy6nNC2zHks/ONSU1ccBX2f6hHWHKfji0BzUM6UkHsKOxqU4uoA6p
	 eg/uTbqi7/chsd9OTTaE9hySJy5qkyQX/l26ht8x7/e3GzaFTINI5vbCunYpIjCQLLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
	b=1qo8xtjUBHI1x+Kd1EW3lGNh4AckYT5zYcSoaXulV76zMr1SGTcjoBCagfXyEbk9jksG
	 ObTuNLxzQTN69xLZEB+tA1D5R968Pho+vqA8A5f7C64VQdHiDDtH/N6KbMe6AroB+oMTO
	 FjxQ9geC6Ffis8SkfdIbcKb+o0bdaMWwH93OWqo3Ojnn7t9/O7rsEOFnYi6FD5dT3k2mV
	 1Hl535iEFKiQ3BAPcJD0lMbUs1pSUnwxrvFVoY7Q8/6xPgUwxu60bqAvRCDtPLzUI+GV/
	 uT41X2xKzIXbManZdeAB8ZQ3VnbqpcbJa7FveGjoDb2XTPkEq+MQsvh6ZGNQe6gQSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNHdPdnL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdaqjvQE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0DF606A31A
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNHdPdnL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdaqjvQE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKbFqw668863
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=; b=lNHdPdnLBqpmeVy3
	mVIv1Adj70XwJH00pnHdO/ZVx77m3Lkycna0hOkzdmoJelZyCH78BB6bOnrj7Cin
	KVKTaW0Jpz/QKPaCatxMKCj8N1g2jZUT2eiZtzunZUYbKYBLan9u7xiRNM25HxXl
	rRXAuOhMl5oP/BqwmYPinAmcENcXzpVvdZRLyw1qgFweMgdnLUZBKJAnvPRzTZlX
	Llmk7CTIWy5Wh4j/yboiOQyXpDY0iXhiL0B/c6DittUsIOVtC2FiAWj5mBC1lqNS
	7AElzFWDiV4JZZME0XmB199vB/j2KMLYTbFlCoArrhZF9strah5HUkjjwwgSe/Di
	kjlm5A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2raq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e09c4d687so194717685a.0
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985052; x=1798589852; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
        b=hdaqjvQE6Mwe9H0G1EV2EftJyjFc85V8jfxtH4xQpNl9qI011fVusr3hCr4/OvurMc
         Yy/o9vuMjGzymhPxu+jOdL1Y1GX5JmrfgqSM7AhUBuGHZsWqVvAk3SP9bL4bKMP4ldLK
         fEjIpiLSV8uAaw1ykcYj365krCNJpS8tUOjhdJdPSFA0JR/Q4dVfh+Q+UnVbN/c9So7Y
         Z/T2tCN0gdCCx6ne2jLQrY0L101zSpK5R0vV/zZFscuSXk63Wa4ZW5PSzGkur83YNq9l
         OHri64EtfPhkGFcKH6bR83tqQAlagnhQYqLWin9WmNmh1LBpuMbqrEecPP4D+gECnKKE
         LH8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985052; x=1798589852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
        b=VzZvet/Bg1Hv0fvnQstLSjayP3Ei3MJ28rxy32o6TKaYq9rT2mdoELRPWyIGDo9PQR
         2XOcK57QE9Q31qZpxP7rz/sjx8rypB+01wClbz0oyTAlm7Y7sKvTZ+S0UIo3XYVx00SC
         pdg2igsu4xpybaxW5C+MOptykv1x4uh3nrqWzB28odA1KyN8ETCY1/wAEhn7Y6X1QOuW
         D62HxAdBxI9ZC8lEeK27pANJGNlUzbls9V3Q4Sa2TCNhAc69TxtpBl7wUMMnpJH2QIJb
         5uYCTzXFF5WwQVtRn99QlZewoHab34GxcFKB/USGo9ILRQz92FqXZOSELKeB2v5RyKGb
         uo4g==
X-Gm-Message-State: AB4q+uF7xmQfk6yw3VC+Z39Gzx5uLdcs77B6L/0jqAmeYhqEvUep6Mfd
	ANO8HTJNxGDGDX81CDxVXeJyvHqyVwOUmMSKb0uCIl9A+X36GFayFG1m8HrDNk603Ab73w9r79K
	XYBfyIJ5QuHjWNNXRxNi4E1AHs41+Pbn8hdflpo3CBBh9axFq2fHzyXof3Q==
X-Gm-Gg: AZFdTZeyv5m9RI0EuAcGMoWxLTfmIxmxYjgFiYvQj89CDWhYCulFX6Ity8iN4iZOihf
	EjT7k/wTlLVnnjwFEQ1XhwOXP0Jfn4zbwgJ3/XOgtsOCSSuY0aGP7Q1l3Vv/nFmlPD9cbm/l5sF
	GoCG5xVZrAWk/xGRDBGS9ex+7co0NOM28++71ijAbzf0cedMEAesb+cgIa9CCY2GQ3HPQ5A2N+y
	McOOfAer+6MKsHwBgaQmKp9oN98AWBSb88wj7BiIo1PswYs0/whPQ+48SqKX4ft8D/Fc5ugoFme
	L9JfJWnzthB0y1prCUQr6LONh2zGaXvVQ5Tx7++Z9xEB9B+u6HP6cg39QlizIufavt+Vggrb+1c
	+uIOcDCM116CB8KtCPIAhXpoIdRO9lwQMdrWm/VEXgixqASLDUNH1WiRB7ai2JG+eGU9RTtPvfO
	Sp1luYOPwu/njdkrnaAKy5VlyNVgG84lWWoHGxWLc4nV+uUxMA5tdHunvpy9to5F4aD2lVooYD
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr677436985a.25.1797985052305;
        Tue, 22 Dec 2026 16:17:32 -0800 (PST)
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr677433185a.25.1797985051830;
        Tue, 22 Dec 2026 16:17:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:57 +0200
Subject: [PATCH v3 03/19] iommu/qcom: do the secure init before enabling
 any context bank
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-3-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/mPwe3Re7kjkt4Dgi5gME3Wcm4Fz83GxsMYGc+cbyHY=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsrEv7I/yL/wRoBor2Bki5+AP39Bt81sn5cc2Z9gaRJVyLH4
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrKxL+AAoJEIs8ij4CKSjV5lwH/j5j
 Jp3JW3vs4AXONGIWJePNJ3S7YS+sQGqQpM1g83A0S9bWouxeflghi1UTmm+bmNvtvZKzwiDwzsZ
 OfkUKM9seAp6V19aoQIw4bmBsCve3Wea8j1IASghz2DpsB+gOfc7fHQETzv1HUZUJmkie/Oghid
 Z1ZhejIKNKyO/CT6RSjmt7VmTfdi9LdIdCHP2O7cLPrkmxI4yE9UcR9IKg58AijgyKDq+2+uxAl
 Oej1fwkvUGIcTqCt0UgL/jYVo1EsA+/NkWjUQsOSl7I20cKFt7LrYlWSLifDhA4qS+HhJ0lyW+c
 XhOxAvXGJU2hn5Vjy//nfRZmiPQGeSu1iAoQnRQ=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b131d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=q-q68KgVEASYoFKMSU8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: u4TQpxxDJj1zcoBGAAOdSouwwJvz3vug
X-Proofpoint-ORIG-GUID: u4TQpxxDJj1zcoBGAAOdSouwwJvz3vug
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX30ukbcRhh2uI
 3mVbbQcwLSY0RtIevLQoDloGDwZuPHWrOrDaExIXohsBnxvmRNa46DD8i5Foly2UL28h9EAOBTr
 OxwCBUc7UdPDnwfjQo47aJhoUcLy+Mo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX3msc+K//X8ne
 GjoordeBiX2xJSkLtGMefv2vvgn0q2a9QxwCYyu585jBC7TujD+r7d+N+PW2vQyRL58DvzLkvXA
 4+SsRqxlX0t0Vndjo2Zt9O7ZgrR2CAPZnTa18yEtZkIjdN5ZyCGv9vcvDkDUy25ou8JhPfjclfM
 hAMkfJsBM8pEW22HLNcvfaBjLbWut50HfNKIWlvZm3itslm9azkELVOJwF7EFnXql3132qlkm4F
 jtAekBdVvf7ZBvgnOaZJZI7/Hjc++m/2R954TarLGSWjnnnp0+gARlIdcsa1f0bElKMFpHaNm7J
 GOi+yGmJ6d6V0ilXRdEF/LJUnoRNmruY4zdxyc4Q9DQs+sC3hOmsudD72dV78nK19ROzyHp/v3Y
 7MunJtZwPNyfl8a2JVDMqCrR3nCbePsysWdh74PIXlRt5wKmFQYlHfQw2XoPl16NOUQdadh1sIg
 VmkhP4RVot6z7F3zqmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

If qcom_scm_restore_sec_cfg() fails for one of the context banks of a
device, qcom_iommu_init_domain() frees the page tables, but the context
banks programmed by the earlier loop iterations are left enabled,
translating through the freed tables, with ctx->domain pointing at a
domain which the core is about to free. A fault on such a context bank
then passes the stale domain to report_iommu_fault().

Restore the secure configuration of all the context banks first, before
allocating the page tables and programming any of them, so that a
failure leaves no context bank enabled and no domain pointer published.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e2fb0fd22ff 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -238,6 +238,20 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		.iommu_dev	= qcom_iommu->dev,
 	};
 
+	for (i = 0; i < fwspec->num_ids; i++) {
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (ctx->secure_init)
+			continue;
+
+		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
+		if (ret) {
+			dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
+			goto out_unlock;
+		}
+		ctx->secure_init = true;
+	}
+
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
@@ -254,15 +268,6 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 
-		if (!ctx->secure_init) {
-			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
-			if (ret) {
-				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
-			}
-			ctx->secure_init = true;
-		}
-
 		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
 		if (ctx->secured_ctx) {
 			ctx->domain = domain;

-- 
2.47.3

