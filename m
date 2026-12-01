Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139249;
	b=C+/QLTbav3tZY0DptkjOfFzsCHzROPjFc9JYpkcXBryGx3gZQmb9xwBM6E4s9VJnusJy
	 mhM1UTYEfJiKzwQsy4Mfd6U624WqBpfrT+hRIFJgZIvZlwDWVCmqCj0mISWGkFYnP1vg7
	 s1X967aB+t9vOjXOZ9JRxNQlz+bRpB0F9+nvogN03PvqcvwUcfCaaYvHEq5MCrYj7CXZC
	 2bU8DykQB1FDs3Og64zAkohVlMpjawAQ0x8JhxLtg16ERj8BHRRsFwZJmjXQLDQnZk+gA
	 EBEfJ4khJnli1hkso+nv1MUpOmWEohV+/e/nnZ3AFGCEuAMgQ0+giMrbWdyybc9Mmig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
	b=nVI2ygNwX58L9SvBubrGvhNNb4twrlvEg2e3T0I/AijucDVhGXfvtwuY9rFgX0vGLHze
	 FW6JeDiRQ/97HpIhNbOha6VEaRXEoB7I0KVR06QXrxh7/suXBfQjHqD8kAQd97TmWiUrW
	 qK+DtyfO/lOZ6NBfH/9R3/Fw2rSQcjS/ikCvVvtWwoDtiuz75dVtZjhugzHLodjmIIe+U
	 V+XhPTRQZU60/dcU5Z8LNlDBm3LXU6lM3kDbJFgwnL24HnVay5ak637Bm8p2H2CxmxcGG
	 Lc/rU6fQDeH4ZnR/M6soV+JpVeqcWXFWfGPnvc8QSjURN0J+4gd4G4m6yK/JxQIglow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MP7MInUg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVEXdxwx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D78606A325
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D78606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MP7MInUg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVEXdxwx
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Abe2749755
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:34:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=; b=MP7MInUgOwrYCV9T
	Dg8lmohkDBndHalJu/arsVHDMDEhH7rAbS5oxtiUisOdv8ElsbHk3xLbnEti6mmj
	8fTu1Y49EhsrxCtM9yoSdzvcszyiVQ3RfYg42VDsGk5qNVpJ59SYTpYdhb7R0SjO
	p20La4u+dNVBkkHoHJNtBCI8XKEuRBtX+3Oh2QLkR2jWRif6SkK6hGl+Ar6kMIKV
	g85KYdnmSorXJ0SBh6f/gdg2xVu/Nx0Rhjh+IGbTeYjsCc6yWuPWyp5y7npEv1G1
	qwKVPInLicbP3JpCwN0+fbK8CQOv24JDHWOdWUemGqxCazAz2rL7QsG+e2PTJMwz
	4gmFYA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33ex8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:34:07 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c78aa0dbso14570256eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139247; x=1796744047; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
        b=iVEXdxwx0enuHIWl2M/aTk2xyoLP05wlwNRn0Dy+gpWigLMv0fxAesssgYKsYcmOn4
         TddpfwO+fyhz6U+k2CcE+m/xvn8GLfVWCJZu/x/myIOalQV2CmyO3mXQR87V+Q1UI2dI
         /aCemVWqCh8taA0sNOro4UP9XZtnEykumUXpjR1fAmkllT+GMVpKESwxhm7e5i8LefL8
         XlVIznhJe1rel7FOz7AWan1DhnCnzf0KHwZCo0pPAT/JLkdGYsykV5W7+4qGMSdNN26K
         wqS9zMqQnkk7CsVZXZlgxUb7oHG6529tRwAD9AeX8XWyjDXcNOnTOLvXrk8cRlcqn1CC
         F/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139247; x=1796744047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
        b=2M3j4vnVLoBvZ6+x+uz8+tvUaBI9nSl+HEqZOIm2suBa3BY1H1tBRWGt8DbP+t/5Gg
         UU8KGoXy4hW0YboiiFy2m3glyrRHofgXhfvpKHOTfrfJLtqrNL86maaRPs11CxnlDsDB
         UvVDgBh4yNlgyC6j7cCklC3RH52XwMvmkJ9z/0FKakbI4BLjJQfX43sOsSPLd1RkIWos
         ziss8IaatM32CjaXnT+I4vh0W1QKSIEOYR5IGkpe2i3uq/n2qa+S/KGzQ7tBu0jr6OMa
         31F13r3pGB9HtKEK/TaFERS45RcQj+zhXpD98hrJwGDjux6DAiC8JhDRSJbz87ZkJxm1
         FJjA==
X-Forwarded-Encrypted: i=1; AL+hErEVezL7jCBMroTwtvRqjagi/E8wb3WFCFjTKTeXI73EGnb3iCR6zjfdYM3vyBZhWfBp/k9o5A==@lists.linux.dev
X-Gm-Message-State: APuU4Z8omEdPe6mqSLZywOsFf4R6p1U4J1wuj1uRCNZV5T6lUW2u45GE
	XL/pDDnhM+MShTTYjE9RGJFpbUV59usRVvH1qRGvqAArwUeleV7fXDoAEgp5nObPhczh247SA9E
	dKMBQ2cJ4mONn3MlbvVlWQxu81UNa0eQSvLuOG7U6ucvdNOZkYBVwmqn6EZW1ytCRwg==
X-Gm-Gg: AZFdTZefhNPMikMpbtKcLUpNoWWqr9ph49fXs4BeVFUKcOsi1dLhMD7UKu1YEycSdZ6
	rTWbxLYp78DlEf97oDn94hqMl9xuRs6bXthFFrgnJCMLFElzaaFsMM1avx8vd/Antfd8h97IYQ9
	eeJAUPdipxqO7tV9xGH8BySELc82UCLHA3xRacDw5BsIHVdvQOct5IrW6pDBwbwsVf4V44iaOWe
	HTFdvj7qcqCYGwqixA8FyQAgmqPjdO1PTfaovQTpaCxmVuF5JHtmFEbtxvOq171iEvUETY1xA2c
	kMGRFglvAP23OlvbBsgcX0GZey3FtNkmmgDKUMt/omZPZc8hvhbLT0MeiMHhkSliCtL1gy+WM48
	RghX93h4qHmiednyySAeUxClih3vO9+dpseH/lp5wXbMgWzMbWUbWJIGQWZKEmxiTABel4K+JDl
	DkG8Bg
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr34625087eec.24.1796139246279;
        Tue, 01 Dec 2026 07:34:06 -0800 (PST)
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr34625037eec.24.1796139245559;
        Tue, 01 Dec 2026 07:34:05 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:05 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:49 +0530
Subject: [PATCH v5 19/21] arm64: dts: qcom: hawi: Add GEM_NOC interconnect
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
Message-Id: <20261201-smmu_interconnect_addition-v5-19-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1170;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+3q0zpQCX0OCulygMnCjiAmA03HVgSonjDLXCxw0iOk=;
 b=OUk+XyYE0tJoiSoHcunPqH+2ZlWhZOWAYUABKjIUJKZWT+9uSX+K0bDpJKoMbBMQu3bbNjv5k
 VVtF+uItymUDO68KtCQeWLdVVT6qYxDJeMwWGPkscGZzXKUJQU1t9qa
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: jexdxvcewMJMICGbEq9v1MMxrNhGKs-i
X-Proofpoint-GUID: jexdxvcewMJMICGbEq9v1MMxrNhGKs-i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXxnsG6UzX0dCD
 5V/3JFC5uwwZ3twViWTGGkmokcK8oz4FSF2vc8WbKNMV2vwHQzwv1DV+Cv8JafHMquhojcOHRBG
 daDWkyUYRXXdwZVbzOTk9I302kZUs4FIszkvvK5EIqDTZBSchFJuwUSjvec90BIajPgYzZrQp9M
 DEmhcUeLwHQBYA6/RRhqPjjSsbNKI9h1YwgUUV6l14ZmKVMsR4wfVosFFgvfxA7nMkkh2PFv6U3
 nuik3ed8j5/Tye604Iw7dJgI0ZUCjm8T7GT9Wv3+eZEBtjWzGT50LNDkgw4yA8JO81fCJ1vTZYL
 eUVZcCAA9bKkshrvDlj7GpjcbtnvWR2xaqRin53bC7Seld/Dwz2K4Oj832PYhjVykreOuuiOf3y
 lqc2Bo5l8ZD6hAzO63n7YJn3lxGDfYuHUELn9xk5e9Q3UCJArsCVxnSBqIZrYiOUsF1vuTmnBKE
 9m9+JK7+MQhIpWwSEgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwgUqNhDT3DSi
 iGxU6wi6YG6mM8yJxRThUwuyw2ikaJcUOquANGywEYHNol0K+l0rou4rXtmDnzfGtIhaWAubAIl
 DMfLIqn0OiMgx+13BYdXrDVb5PjqOdk=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ee8ef cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=-u0lSa1b7RXV9CCC13MA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..bb60ed9384c6 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3685,6 +3685,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		remoteproc_mpss: remoteproc@4000000 {

-- 
2.34.1

