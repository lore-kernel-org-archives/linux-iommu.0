Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139273;
	b=KQoLBeZYUJ7LxsUBGZXH83fUv7SzfnkWuO1QQeW7mrUZT4b0SEo3YbksfrtWpwu+YMY6
	 tATSQdzqi2bCnd3CXK63YoocVk67UqiZOvt+bWr34YeNXj9xeQVRXDeh6Y4fcHhJLvj6r
	 /GjO9Yb6qFP9ckEpW1Jv5UX/9xDAWtPWeDFq/uLuV3ISljVoNk89T2qXPDGTTf3yDkVVg
	 MYd29ouMvfbo02SGEeNhcg2qMw75Za5T+EXlK5m+QWLMjvhJrcaVYxa7j3yOFZKMXewyx
	 v9/G1cgzcR92jXbDoTibuH90n9N010ET0WX/TM5U/CJV2pmicMSP6yBx01m72dNnHsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=;
	b=QwmFMBwF0tF2LBFETHMPDjKtiXfNwgfm/yIyP09gJcAyrLLc7Eyh6HYaWv/eVGe43C0c
	 Nh371njRontgRAtBtQNJqOK+fju08jsjls3E0CqipWphYOBzNT3knk9K/LRR+BCRizUuu
	 ElNGZGeY6D06emq20OP+jtsfqV1Kyxv2qv19tdIoZWJ0Jwe1NX900zgiFsRn8a2hBO46w
	 WLrZtN5pfuXaK2GcoSEiGdE08HmRE74sHwZf/s3cXCyzAKcHxrVizvgWMlL3z8SVIv/t3
	 9TYPuzDOBsmYoq8RO6sqek/ofwqsu1aPRxm0zf2NS3+CMULc4K3BIvblfTTMkOi2pSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnCDIuK6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NjHTZF4R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9BD606A333
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F9BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnCDIuK6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NjHTZF4R
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7m8Y3650814
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=; b=hnCDIuK6/Z87sFvi
	5h0JXZMK56ctpUcKqcUtMwbwMdyL5cask+gzN2bh6lf5UkFgNuZlF8olIPGNwQGW
	2+UA7OjSX0W4LfiUcIvUwRFfiDRcYaveqP4k6FmX8ybUcnLTjRZ7+FtwGdcXun91
	Nm1mLDrzeE38qvKVXytgsh7AnW71QYQIHigSlwZmnXQSYE6eIIsnJHA1pjC5ebbn
	qt0kv9JfqUF1uuY4EmoJQ1pwbIo9s8rh49Y/Fqe6iUajqZHW1PPVl4pjyhfMrmTb
	oFo8qKOq1X484aA/ZJT6Y2LwyZVmpu07lqXA/gkC9mv8uvomEth+8z9KsW3NR3V/
	UPFe5Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hu0a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:34:30 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so17344731eec.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139241; x=1796744041; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=;
        b=NjHTZF4RxPzS9yrH3jtkpMO0C3OVVlldiCul+t2/drv286dk+GnTNMOqJuIQ/RbmTx
         QsXDbfHdV6bEFhPxsnAC64bQOpBeA6hEJ/IXcb0V9rS9bXzPZGNugGBZLFN2avWZkbcY
         /irnaREuJsnBdXQ4FqcPl2h3SSy/QS8GU7EPDj1fH5Wbw31Z4z6QgU6P0/wKyfmV8NSb
         h2GEdO7NDPpury2xa5yeuvEfYiaa+5RfJscYkK7WMbAYeR4isew5vpQv1gfYKzelXPPX
         qSFsq+aVxETEVcx4jYnjyid9UGEL3sn4LI09hw34PbIAKqM70X3P903DI3VXCgqVnMUi
         7u/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139241; x=1796744041;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=;
        b=MrPPmqZvYmdnA85EHe3g+h1FXeq88s9LIE6tyjptefa0z91+PPop5qV/05eY+Bt08G
         2lbu9PqQJKtaFAhlSaglksL8kom2086tKJqkczjMIvpvn2nM/9cHoPNOnGyCegNtVP5K
         2Rwj+80rOHyUMDkDDrdimgH5ZBtk5IKJO0AgXz73ivQfGSWObfJ71B0LVvD/byXpetXv
         AFjmj4m5zekzRiVutq0nyjLrnB66B0+Ym2P7qO5P+rFKw3MTxqoAmoBgEGpJlHPiu/+Z
         8LGgsQd6KHktpD1pZDFmbBPHdJxiJakZXdnROtl3OUz8sNFHt+3v8lbjYSmnDA78m1Q4
         yS6A==
X-Forwarded-Encrypted: i=1; AL+hErFKyGHdWbEIFAon549iuvxhxf7xmbBY1nKqAGVqEdU5Uk3bT8oPMJuJxFyaM8/gLteYnLrFAw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+C5Xi5IrnJmrl2Du7BpxUblnhcN4HSxBe1IHiwVAynIWeDdbSz
	WTZRKlQj3IdwGUwLpyygQRr74YJ3a4oR9M76i1Of4PE119+HkTyahs5jwIcJAS/QS2EfGYSPXz0
	VAupFi1L0yJ15Ppsp+TauXQYdiCFXPZcgKgWKSx40wijDnywqJt+HJodiuAddObxqpQ==
X-Gm-Gg: AZFdTZdd4N+o5zYHcXFvEpnt1jT0sJI7Dc9b098Y7NWT+WxtjGWiZ4KivbufYFlmhgP
	WeAf+ooDhlNym74Yk0oPDriYrRvox4u/a/64sdi4l7vqlgtHMs28n2a6vz9ZgzhuaI0voxt/ib/
	gOUZJ7Mb6WKPPVf7teC/KlEXm3/BbhXmQjB6pyNMcEiNbxdqI/nOF0ojRt3JzTXLhD4F1cWRS2l
	pHOMHnph3/LQneSpkOchJQvgetPHnM0me2vmytqZxJpFMOf91qchfPf7/6zuOltNij5jnNIOTJK
	07funijGIRA3/gNfFVeT9xji+/WrCOB9NU12uEVE8y/A1nqFz/u38wxmjQVHydgnjFPn+enE72k
	lnyd8RDjT4bjJnQGc8cK6cDA3yww0V13y+ktNpX1oF7LmdnGpHxVGp6fNZMHiwwmOcRF//05ATI
	pRBGfp
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr32833007eec.37.1796139240125;
        Tue, 01 Dec 2026 07:34:00 -0800 (PST)
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr32832960eec.37.1796139239048;
        Tue, 01 Dec 2026 07:33:59 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:58 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:48 +0530
Subject: [PATCH v5 18/21] arm64: dts: qcom: milos: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-18-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1149;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=cf1CPEmQqM5FYBqHfXhwmtWZwC7LAXicX/FhEgWg0oM=;
 b=/t8tnnFAk9Kkc6L9ualDfYAtVJRvBTM0hBvlXuKETLSCuFvU3tQ739Zpe5Dz9ju5l4K64IsVB
 MNC2+ZEaDzsCa94flsHwySIvZkMtGQ2GgUOFiziVDrHyeIxsljSo5AJ
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: vpqVIxIxvZic42pZbOhfaCNjC9YixH2K
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ee907 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=iSr-qRAn3DWi8jR0IaQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+GxkHFXhJiNZ
 5Z89fC+3Rbcm9Qt35AOu8iAXOPxfZ+iNvA0bjcYWPuT8SsY9ZvHmpklpGXVCC4yiNllp8bxtOwm
 ENPvxyr+jOiIG6aayzNb80ev7g5MxTU=
X-Proofpoint-GUID: vpqVIxIxvZic42pZbOhfaCNjC9YixH2K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3RUPF5kXDuRp
 i0kaF+OfkFsDZpmDho49KjEr07nsM7lfo4IsPJyUC0DFpCsc20wZlfvYX4BRU2pIxGsXTS9cb9s
 DZhxYQFieoyiW1Ej8iqIXhOeHRmP1pQOxtUopzoQ/7lGBsF/iX4ft6+zgG8LnXBhkaVqKEsghSB
 FVq1W5Fwc55kQmM4WI9x8zYa8Waf0dd5xjmFKQTUGKgHwdaedPR3YycDbaZNZfhwdq8hiKv2R7B
 2tRoga12jka0obIdAcEqy1nhA+eJQj/dRSPbEHr++J4xA216bNBeWdrBYLZ0KY79CgnC8wZ3fIH
 XbHrnxA6nPwU8+bspVB0J0G421XMXebOk5d8DIV01E4reyPq8yBWGk/WZ5uPT6jvVTyP9qqhKu5
 Vn9+oYKr9ULfV/rj+8wtjAoT8/vLcHReLbGrHLbXHgUudr9T0o7VLXJymktJE8Sg63hrpbFXYyT
 Bz04KBlSjfvvn5EoGpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Milos the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/milos.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/milos.dtsi b/arch/arm64/boot/dts/qcom/milos.dtsi
index 9cae93b6a610..49ea0a8759f3 100644
--- a/arch/arm64/boot/dts/qcom/milos.dtsi
+++ b/arch/arm64/boot/dts/qcom/milos.dtsi
@@ -1988,6 +1988,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1

