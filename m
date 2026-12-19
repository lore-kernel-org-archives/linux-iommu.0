Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680981;
	b=jF68xMTb0id4nyq/+KXSOXyJbrFIAW+OJF5GsaoI0QNzdt19FQTuJEaVjIOjqe1ELIY4
	 xu5iToF8R3qShxxC0Q3ojwQRpsSGchsz/KkCyS2+/mqWcSIITHadtbtwTZUxtuSFfFOi7
	 bs2hZaFl8JFXw8Hv/1NtHlz6nTt6RDbytECrWgJq1/boFy26rEHh8GUSqyXF9QfDFBbD+
	 7iN8Q2TjdB9f9uulk38sFVR5IEY+OyHc4+3xa7wuSeiXtQp2cYwtLRQggBvZYM/8mfSXI
	 ujTb1yPWXrTDVYrm0vk7rnk1HXWAigOroueKiWu9THM02pGYVmAz26tNouGcj1Hhgog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
	b=Vu3jQ+MxoaIqYX6dvN8y6imrFyL5t8/xPqGqB/mAWSoJJsXQWXlaHz5G5M4uk7uKeq9e
	 4ZjOsjANLMTGw2oVQdX9mf7rHSOTXlFygwAH+LJvCSbwHUFblUw8sGpt539hYoLM++7pP
	 MYBGroh09AecxvTgKXK3lU8GkqSEZo72JK/TSLrGaoxTIKTipW1JRIebKyQlbp8FwgrfA
	 p18b/TzUeIxzXqkOj7CG/J8ZYz6mDAKPW1zFMx6LSnXeDSike9Ekg4EBVNf8D5K4UwPtg
	 q/Uu1em8JPr9kf8xwKiDR8qmonTNl3KSDQY9ucDf4Edcw9o123ig8QeuP2wgpFKoVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kziA6Wwb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hFgVPB2G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6402606A32F
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6402606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kziA6Wwb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hFgVPB2G
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uBxs802491
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=; b=kziA6Wwbhw4UXh9z
	n2NCvpzr+pVsOaUkda3n4gSxODGNG9pBnUsQXyFpxpGKShVIPr3x/27KxadkVl0B
	EQODYNwKTtBFwaJy94QAD41QwnZHNT0NCnH7rZIulsGvi+57vrghvcREoiDe2RM2
	xpOgkAG6JGYP9W7d5nZThrJ0xd0l4ilrmQaEDy1Ue1MEA2LCPPePC3bUNWb7eN1l
	dnqdkQfFtqI/Eo+UNPNn3xNPGQipoZSPsJdaqDSbFuY33fyOEwp23G38VLVBOYGM
	hrGanU8OLdefh0oeh8xYO2b99qEsiDZUO6ZuZtXrQT7Cw9YtyhE72wCmQ+7gkemi
	XmvcgQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6h092-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso516605985a.1
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680979; x=1798285779; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
        b=hFgVPB2GpoenkyN6HQANMepQdqyVRD+LbOTBFAu1W5br8I7cagjy6M3V+q8vEoqeOj
         C1iuy+GWMGa7TKYwl2UtxWYNGSxRSB/kXyK581eOEHCz/7bPX/w3Cf0/1Q4uAuMjjwqw
         5eNbNG4AvQUtqKivJZ2aEs2iewubBpv8fjh987QGtKRGmEUBwxkonSS8f0z2rtuxj9R8
         clCc+2HolIM2uQ0WcedeqM/7AwRdr+G4+mb5f+1zubaD28Qc7Ur9JCtw8Pp2Nr/kMZ8m
         pOCbQK6R8SD8ILCTmkbn5J+fOYJj0LTypeJ4uV4dFdW1+SyfB563GopBOZkuWkbB3jQN
         /a+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680979; x=1798285779;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
        b=k0RdWfIGj1OB55ZOVQvXn8yT5QKcddpra8Isp5geFhtoHPDg3G7+mO3aXAgoTyhDHQ
         lErNMTpTQJX+oJID8zuVvzYQ6Ds/phMtpIuBrY1mPYy9QZhpjUyL+278CdhW4uZ97Dpx
         AIFKBtMNG3sU/5xJgIXlCpFLRLk7AYhoUcCJesPIv4PXqvH7ToYP8hl+VtSlApNF+zVv
         FnR21B6/d0YDvUXZ6a0/fQ0JHC3UJsv3ATJ/dmAoDZrYJDiffrTfn4YGOLyHNWftmWpo
         7WrltQPuYRfnxBFwaafbWbR/fy6pB8RWwkNAhVq+ndKQyw8/jYU/pLUbhi7xQjYNZMtH
         HFbQ==
X-Gm-Message-State: AB4q+uHZmi+c/077s/x7aFaBwscX1KL4nkPRpOFkRb/rjYIXsGIjNV7S
	YkfNbC/55d3QR18JgO0wuc3MbmcjsWzxRJp4QdewyUlqKUD8J8kvjgrehmEmPxvWQFql+wz60Kh
	/k6tbcKjH+AKSYn9dLr0/cpQc9dbyVFS/ijblT8NTPLC88Hxx9xxyh8A9WA==
X-Gm-Gg: AZFdTZdejP1vzebXFO4V2b3Ou58Ws/Bv6Vnkcu/yEJltqD5kAwR3RQyVW/UcdxEVc8q
	Q65k5Joy4C8mzRRKPNHAg/UqdGX95VKnXgPq+SgqTdxmp8FgHhZk02YZ87iu/e9YGtrqcG8IYbO
	u/TTUoTDm3spYTwa+wTqO1yUKdAWuWjjbdLBJ33OACozK6yhBrspakJRjnWEPGLalM94Ou15b81
	GoLoBigLenN6T9WX4smZb/2fBZUTpSgIRefhxzab9nJ39o7YHHTa5cAozX6Q7nHLZliFwi7PjTr
	et7EJbfdCPjzu+24yg9TBv3iuWynhScSnO+bofUpquIGZFJVftJgDuCU0MvSppqXEsmNiRailSU
	xWl5n2FGpQdFGoV+JwyvUTg+cc0Tv57QvaZ9Gs+F/7wuRjHf0ThEIP7G1ILAIxoSGUKaS0MgcZ2
	Tvg2VRYVpe0v1rJiu3yEK1Hw0doLM/SLjCEiwzIDQtvpeppfFnDsgyO1+m5t4n63AOalLFDiVp
X-Received: by 2002:a05:620a:4002:b0:939:fde0:a71b with SMTP id af79cd13be357-951d779bdf3mr271552185a.0.1797680978761;
        Sat, 19 Dec 2026 03:49:38 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:939:fde0:a71b with SMTP id af79cd13be357-951d779bdf3mr271548885a.0.1797680978294;
        Sat, 19 Dec 2026 03:49:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:01 +0200
Subject: [PATCH v2 14/18] iommu/qcom: program BFP (prefetch) settings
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-14-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2362;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GBgTdSba1+Ma1fwLHoykLKG4WC+jlDGEa82OK2sjHXM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8ufW4Oc3QOgqb6f1FgTPqdcxKfG3uwJKopH
 llnd7KC4caJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLgAKCRCLPIo+Aiko
 1QG1B/41RkEieUQkwkO92wWeA/TaA6hYIpr2EbaF7W2aPWdbjn6sZWZkdCIYvwy6xfrhmyDCUyL
 EHERZ1vBvjC2v5xKu/rvWS/A7JjyhKXiPyEmUBnIo2Jmb8QcICTsDB/Ef/jRQ/W7cB75OJAotwa
 zU6AtN4c4dYWiF9O+jLPPEqu8kE/C3v+2xjOPOinT9eXEzpDie9Naa6eqFoS+yhCl1gr9kFwNGR
 5OL78DvlJ8N/xsGqwxE4/+33nxcfQVjHR7oa/tZLoakigqXV5uSQxBJ9r4St1F8bd/bSxQ0oERN
 a4CdlUkITamSbNhRaZg9zWD4BrKF7fLyps2qYylp5P4x+5Wy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX3s6fXmGe+BkD
 mMnIY3YGozgZ4dijSYQAWL/sbOsK/Wq3DQDIaIXaf/DqLhTNl9uMRaC4xz85th1OFrBhzCIPwzS
 RFWcLPHUoaJf16kU2BDYJjqHBGAIOJ5qJKchZYD9sDeFcw3HPukovMVuwxsNNT2T55M2YG8pAVM
 bfwiP/7eSiYPX2vALhgqMhZsl7p8hxLDZfsTcBL+f+XyOzmgzNQC1oZK9CDxSjbS47DMUvXBKF3
 XjLdXc/2VTq8RSG62wKh7bsYf/c9JxiPpJOG9gx01oXL7E75RMCzskqyf/dVau3EtaOY0VLDvvz
 iXkZWSWtnp46fVHeNSUMNT+qt5LksyhOwnvMWtUgrwwKOaAZWJiPOaANSfBlaz10Jr7txRlCMZh
 iI7LxwQoDt8ebhMJtuW3FBony3E8kn25L3bG7Ghf6faBo1s5dl/vt0xebhZ0sQ+5FF5k0+D7fuN
 qvWtZrz9o0qu8LD/elQ==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b266f53 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=kMVu1NuzAXraACmdzHoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: K4p2k2YDc_rjigxB5fJ6kF6pK5-ekZJz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX83ySmKwQq8KH
 dAsVPAwYtJQzpZllX4Mrp4jazV+dSYcByPlnAMXNllbh0jPw1iV2MkppbOZUKG3soyC1g9Ci/CI
 PHH3v3G4q3k1lhmJgVfdGC2QO2AJDZ0=
X-Proofpoint-ORIG-GUID: K4p2k2YDc_rjigxB5fJ6kF6pK5-ekZJz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

MSM8974 QSMMU instances require additional programming of the prefetch
settings in the instance-specific space, with the tables being specific
to a particular instance (rather than the SoC). Implement support for
programming BFB tables.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 5000899053d3..640e8d4e3952 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -52,6 +52,11 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+struct qcom_iommu_bfb_reg {
+	u32			 offset;
+	u32			 value;
+};
+
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
@@ -63,6 +68,8 @@ struct qcom_iommu_cfg {
 	bool				 halt;
 	/* faulting transactions must terminate rather than stall */
 	bool				 no_stall;
+	const struct qcom_iommu_bfb_reg	*bfb;
+	unsigned int			 num_bfb;
 };
 
 struct qcom_iommu_dev {
@@ -263,6 +270,25 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_bfb_setup(struct qcom_iommu_dev *qcom_iommu)
+{
+	const struct qcom_iommu_cfg *cfg = qcom_iommu->cfg;
+	unsigned int i;
+
+	if (!cfg)
+		return;
+
+	/* The BFB registers sit in the implementation-defined space */
+	for (i = 0; i < cfg->num_bfb; i++) {
+		if (WARN_ON_ONCE(cfg->bfb[i].offset >= SZ_4K))
+			continue;
+
+		writel_relaxed(cfg->bfb[i].value,
+			       qcom_iommu->global_base + QCOM_IOMMU_IMPL_DEF +
+			       cfg->bfb[i].offset);
+	}
+}
+
 /*
  * Halting the micro-MMU quiesces the translation front-end: it stops new
  * client transactions being accepted and waits for the outstanding ones to
@@ -1071,6 +1097,8 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 		}
 	}
 
+	qcom_iommu_bfb_setup(qcom_iommu);
+
 	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
 		/* Restore context banks lost over power collapse */
 		for (i = 0; i <= qcom_iommu->max_asid; i++) {

-- 
2.47.3

