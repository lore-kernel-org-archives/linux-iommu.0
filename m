Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198320;
	b=uJO4HgMwpaApYzAzBJWhnZjbQDWX3M9i6YZdG35rJ1PRh9KL1F/t253rdCqQ6Cf/NJ71
	 4LwmRzOKdUuyWRxYBDashDvgs7sd68BfenbotVaZojld+AefZRJXUEAT44QB/s20+KZyY
	 yWOazg+rc/tQAodLiscD4U0qQx+8bT0NQUw6x3fOaWONEQV1cyqqVH6GodFEKpuOX7asp
	 1vhFUSzGSA2jdHrtqBMlEPNs12jryAKcx6cuxrfMq21qM9ZnpV5rhvjAWLcbeO1y0yyFo
	 2xH0iaxv2PerpiIUO8QrP0zw2G2PZCJiwz5o0dayNwGqGD0mTSemxWW8WnACHlxHUVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K9GE5EqxXG5dSPh7D6jFDueWLhRzAd8DelVKAgzkI0Y=;
	b=C4RZy+8GU2JVu7ip3CAwqtz2oLshZlQcuke4E9stOJOTP8vstYS6wuSFifxeJl36OnBN
	 QbO3caBq213q+vZxEtHPZOJw7TXw4g6ia46I4Yt4+gv8JyHpzBrqpdLB6s4SjkfliYKML
	 Tn5Gai4vsM7M/26hCmOYqv81fN6Hd/F/S7hnb3z8+ZNn7D4NkWRri2QY5f1RSQnKnVpTG
	 VGHXJ7Cf1rS8W8p9UHmxdq4nRUnzQlULzH1hFPXgxUZR7hTHcSOGDKyR5KFWhkFCre9rg
	 /IQsL9BlklVeiPvoeSy89y7Eq9aLq2bzt+VMYEsjx99dHGkVyk9BlFcfpKld8OLSGQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnRopBL+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D35606A31A
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 07:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnRopBL+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJJs672436;
	Wed, 2 Dec 2026 07:58:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=K9GE5EqxXG5
	dSPh7D6jFDueWLhRzAd8DelVKAgzkI0Y=; b=RnRopBL+/c5gTGqNIpacXAHDVWi
	n6J2pQS9VBpdvBTWpmiHSm5r6raNGq3l2mxKIatJfpeC04AQ0mWSJQ/fJZoJiK9H
	ZA7EnJgjxR/IWAD8wmv1u90L7VHmpZQy3TlAxDMZMZSPlLAVLkpJORJp811GIuRy
	T5Q9WDNCs1aPIiwRUgHR5BJs8vHTYz6r/yhqEOQd0bavzu4uSff5/MiQSBobm4Oe
	qls2rdombMqa+3flhOj4HRKEgrEK4gAuM4moeOUsvxZ7asy9YBHcMKtAdzAKYif5
	dli1I+Wl4v0pSpphT/y6obwKMjS7H34j86YiWX8Ojf0muepARWH79s1tfiw==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2ef5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:58:28 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B27tD2X1879014;
	Wed, 2 Dec 2026 07:55:13 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-mohis-hyd.qualcomm.com [10.147.253.64])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B27tDxU1878996
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:55:13 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4840500)
	id 871466AE; Wed,  2 Dec 2026 13:25:12 +0530 (+0530)
From: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mark Brown <broonie@kernel.org>
Cc: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Joerg Roedel <joro@8bytes.org>, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Subject: [PATCH v2 3/4] arm64: dts: qcom: shikra: Add q6apm DAI compatible
Date: Wed,  2 Dec 2026 13:25:11 +0530
Message-Id: <20261202075512.3112173-4-mohit.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX9tmqxYlgmDfn
 aCnmwH+rrfR/S9rrQsW5e2w87kzY5jmnwX1hEoR/ddXGKcjEj2Mdn8s7g65/kkxBV9YbiBal0Sq
 7Q+0tcdaZTMiy+TCG4tiMG+IA9qxWqo=
X-Proofpoint-ORIG-GUID: TE-00znYajBLtkCcAX14xrDo-XLe0Ui3
X-Proofpoint-GUID: TE-00znYajBLtkCcAX14xrDo-XLe0Ui3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXwCw6xOp1dR+R
 xTB+qQgzZiqocAa8pariGyLP7212bWyPb7B99xuZGemt3V26rfekbnUQzdgM5tgH1L+F1Cp3pBD
 ufJNg5S45jPr9fCMVDxzKU2SLjtnEJxEmASJuooebne4exIXISR/q5yMvotCllUZNAK+YJ69233
 xJsVmCadn0LWzEJnXaJ8MBPbRV4W23Iu/ZZCf0AhhhT0LQ9TApsZQgAbK/pxJirBodgFcmbbR3m
 0aKbdfybSQ+qpFN3ScXEENViRUj3S7sd3rYJ+FcIs7hqC5JXqLVdOkC/CSA7OvEcLPHzwUS9MBD
 UrHnW7Vu3DyPZ6vIstOO66dsmdxtN6k/D/yjRZktP1ZAtKGiAduzX81d+UNX59/Yhn4Z8qN9imc
 3+4OahlzDdIRfT2wS4ZwjRHNGTxNx3DTLyLViJf3XIevs73O1OY2t8ptv1bi97C4C392izQXS2x
 Baq1SYp1BdWfdEImeZg==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fcfa4 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=5Lo-wh1e_jXiNIEOTl4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031

Add the Shikra-specific compatible to the q6apm DAI node while retaining
the generic fallback used by the ASoC driver.  The specific compatible
lets arm-smmu-qcom select the identity domain required by the firmware
ABI when the EL2 overlay describes this stream to the SMMU.

The EL2 stream description is part of the prerequisite Shikra EL2
overlay series.

Co-developed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 0a95ad5a5582..796d5225d161 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -2358,7 +2358,8 @@ q6apmbedai: bedais {
 						};
 
 						q6apmdai: dais {
-							compatible = "qcom,q6apm-dais";
+							compatible = "qcom,shikra-q6apm-dais",
+								     "qcom,q6apm-dais";
 							memory-region = <&audio_heap_mem
 									 &audio_mdsp_carveout_mem>;
 						};
-- 
2.34.1

