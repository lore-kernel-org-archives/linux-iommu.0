Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680969;
	b=iDMsFf1nHsz7HJqv1sfYrzU1d5MkfA1K2khFZTxJLY5AB3Kang+n/z2BhIxPtm+/6N4n
	 Hx8M5Dot+BtZ5JMI+t4Fe+OcFeyqn8mAp8yMLMecCYTwetWZEeNUuRFxKu/xHRLwZRnYH
	 woo8KEEPCei7wkRdU3h1A6tOupN2MqWEKLMR97TiZD6frlGxwIo+xOrqlzxuOzXuSWunw
	 MGba/2vvSFtppGkee6G6XXnM0x/WSEaWAOvMg0ZuVbXZqzYp6BqZ/eSxpjUEoG5+haGpt
	 7o/VuFnCkb4P90BsZcL2wEomNS89gldGVmLpKEZukei42znLZ2h5xMpWfYlFnFhycOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
	b=eW/aooWaG4dwrb4rHFWUDsWXkmLpCtMCSXzJIqkXBLl5Lx79SmPYZwjm2nas0zUUn+IV
	 hVDmL4GZuoTd7N+rLpuL/AgImRvhwzXwUJSJ3UIgqbk20eycuQkYnzOBva9r/cl4485Jz
	 Vf5OKSbc+/JhlEVJDpo3e3MowD1ZdS+gkkgsoQdL8BV57/XKWwkUmSaVuy3TnD2vzmJ1t
	 cEJmPX9UJuC293VL45i7R1SOAXcOP3plV4nre3jtyknP0os02PgR1Fbn2jFhWf9HQu3DT
	 dRMJqqni9at8XnmlPzNwtPLkV02HOW3itZSR8YuUFYSTLEs5ZgqA/HvVOXGhwW9iLkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9SUpRfx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j8I6CbGB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAB5606A339
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAB5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9SUpRfx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j8I6CbGB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tusU4061789
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=; b=F9SUpRfxwsbQKdVd
	zANyrQMnWjzi312+3HMPIG27xIjZYcK36NTs/5cSB8LatcT+VeFi2RGI/GOPnTgc
	8Ao7uuZtrh266iDUgR3NhffW/hSde1HbV2j4G7y1iAyHJGvGwYTEGofSkD4+NMQb
	qlBz2FtXTioAD8clpFdnNdomaVu+4jrwKC9Ocl/363fUJxw8TYA8xjJGaqvon/y1
	WD2NAVdu3bWSqBAsOz0n8aBktP++QTUDrqFscstNqHNP7U7qE2Xy4ybQnIzSGc3m
	CJKHz+np9aXxRCObJ9ZZxHRISvQMWtUX3eyxMJiFScYEMsLuogGAutPrQG8Kuahv
	mg9wVA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so676512685a.2
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680967; x=1798285767; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
        b=j8I6CbGB+IUr9h2ccn07WUii03WPPgJ3t+hb+7Isx4LLaaKG/IlKWxNuBXynao/8OE
         eANtVI5b6BgaGrKEUlOn3r0NW9INCDfyLTBoHhFetlkoNKQwSFn5G9KojTA59LmxsihO
         TZSha+WJ5FJsNuJNfVxjvmx1Rc+ZYjx6lVYuOZAgeXred4hTihhEe+3JMxuMeMmeQIDp
         Q4LjM043lLCayDjp+fHbOTl5V36AUlrjG1dq2Yy+29f/z+GLxyeD1ykup+2210/Xjt+n
         K5nFvEPopk0KrQXPOqpc57kBd53Xr8F2jhsikQ5wgZVZ4A37gOac4n0zPu2PZHSk5zY3
         XPjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680967; x=1798285767;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
        b=Cv6y4WAt9KT0MMgWlJRHTjcZHUX6lV0D23KARjRyyytsJFY1hmVJkqEeROLPhE00wT
         2CTOjwgwvKbvUF+K7V4V7GHhmAWTep8+qnVtHQ5b1EaR1RhApA63zOnLhUeJuG/rWFLo
         DptxS2Q8vbiWHTHiApD9C5l3iAYGFvaz5A2q2zYlARJzRIhmFOxdF1s9ukiQQ148frSY
         vOPRTerUSrsPM10SVGRjebsZXKKico6yNNUCKCg1dBr7FHoTPDsGhxkEgvP9+Jqvx4Np
         6mRZHMMAYRL0Q6OBtuWIL7SCLZq3aJmGty1UhjCJN79WGC1bEhqVojeCazNVaPoc5PYx
         gYEg==
X-Gm-Message-State: AB4q+uHXfPyyn5An4gpa+4PX63V6rtleZ1D+XPJFDQ3eY/4BTzCRahxW
	u4uxGTFbG85zyua6bCHbX0sqgkXwc+F9BHWqc4DTWWmEnLEp1FrN+sErHhCc3cGwbHm6LEply+U
	8aJu2FIHrLFs1Gzx/e4qMMCbEr4WususUW/qrWEUabNxZ+sfRrWBJrlMZjA==
X-Gm-Gg: AZFdTZd8+RdJ4j2vB/a2d3/zuE8KAvf08IZs5a2cTYDOXI/ZgaS1icZRGF/KCNVVNcg
	hcezPU1n436IF0muvKAlsZthB8PQTq+GlgHYcynsT/Hkpe9IgtPdV6wfyb8EFL9/k3gghJ4gnmg
	Qmt6OMpKQILCyhp8XMhhlmqk72X2Bms9P3E15pGX5dw8fgC1ZKU0MFpKgeBogJPk+KuwgLCuTHB
	/Qw6hjdv1y5MnekOH2RQKHuNNP3HdIjbCjw9LrpZ7uccyJW/PY+TJEFhk21wwugI6QIvN6mZfeN
	Vp9SjG9gsZssMgQE94xYgqgOwxOFP2qpfClp+FiNavmvAule2Wx5iXmrGaztGsxrMFRkQTbNMGs
	duGYRBPbOaHkXvLiVtbMJyk8nRxxhZt/xg6s4rPclltmUOsUDv/+1miEWr5DgJkdnqZ4cpYxo2s
	ToS+8fRYYYMxjLAK6WVq1Ybh1OzaoweSw+IXzwCSKEeIgPIX0pIcYDpTKU30/kZsYK8c4Ql+qZ
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr247147785a.3.1797680966848;
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr247143685a.3.1797680966408;
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:56 +0200
Subject: [PATCH v2 09/18] iommu/qcom: allow disabling the access flag check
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-9-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1704;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bHohydVGqKJ03ku8hHiI9hkF7Ylv2nqH6FPTpvcriTI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8rP7rX0ylpxUsyZTfduFqNW63ubxu7Vm4pG
 FcXdIKM6a2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKwAKCRCLPIo+Aiko
 1W9jB/9QIMFe/6JzkKFAlfQRNNyBIHIxApAMOMi91T57ch6rxyBxDq4dS7xrEDRbnmhgOivrEUj
 s1k3lNGimeoRRHmDiqzxfX9Hq29u2XLKSDUk53Va98m8IkCzznkQyjEGykVtAwIQAXkCrBaJVfu
 SwqjAs4U5J8Oo381jA6ao/4XO7b14Kf3VhQaDCtD6ckUO1SQ8/rgb9iC21lztkcBo0yXD6s+Bcc
 IFACLKcvMQBYV9hfqRx9zN3e+uV/dBRv6FGVe7MGKWoitmuhvD1amDNLXnNr8q2pfqFypPPnGo4
 cOcvWlu8phz3lAXGyOWIwuf2oravc2hUyKhOSUMmBpQkBQCl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX8LSESnFG9xiH
 H7U1CAzj2ep7+zVvVJwpMRQyzhmLCjhr3HOiQGEKwFIaLJR7o/Lviz8eEBLXmKb94Vb5eI+U6Ps
 LEL2n9+aR8k3Jair0MJz66ojPphrccx/ynbFDbj5AQPv+eAW55pmCLOW17uGEs9wr5pAAzIgcoM
 w8WwPDanQRJxHIvJS1ntHtDuTYJDS7eVLZFd6NlwtnGruZanR7mGAOSv87T2qopcaZG/Cugr24A
 2D+ebXGergN4vxoZAXsJz8YrOoHx1adHVAXEaN26SPBDL8XbSifSIFtIlQ1qZFNWc2xR8CSvnUY
 zZALWXbkdYyyPECx528LFWZJORMPcUcwCZFAntqhTj8SrMCweI4tUR8lvbW54KgfekmP+Dq0+7E
 f5eB6Du7UirUh0XC//e1UegTlgUuCtuGRjz2SJbpu/oAPFSd1AyRJ3Tr9KCd/Ew/CtUSeTuvjr2
 oc4wFYW9yV8JzKFMQRw==
X-Proofpoint-ORIG-GUID: hHj7-RKgWrdoVpMU1FxID4behvphcnH8
X-Proofpoint-GUID: hHj7-RKgWrdoVpMU1FxID4behvphcnH8
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f47 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=N8QGO60PzOrCKgfNF1IA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX0DNVioZQZHUL
 kBGE/tyF3AOe6rcQHmCUZBJdJkr5R5ZwzfhHo7UnzFTpK1A8RUFrwVxYd5tcITJZcCnihzkON45
 0jejFVTcNn9gGI6A+65QdoBm7mKlfTs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. With
the short-descriptor format the check can be turned off: clearing
SCTLR.AFE makes AP[0] a permission bit and removes the access flag.
With AFE set, both the display and the GPU instances fault on their
first fetch (FSR 0x4) on the APQ8074 DragonBoard.

Add a per-instance no_afe flag that keeps SCTLR.AFE clear, as the
downstream driver always does. Permission checks still work: with AFE
clear the full access permission model applies, and a write to a
read-only mapping still raises a permission fault.

No instance sets the flag yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 799a2c712d9d..38a4f493d290 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -47,6 +47,8 @@ struct qcom_iommu_ctx;
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
+	/* the walker faults on the AF bit despite it being set */
+	bool				 no_afe;
 };
 
 struct qcom_iommu_dev {
@@ -354,6 +356,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
+			reg &= ~ARM_SMMU_SCTLR_AFE;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

