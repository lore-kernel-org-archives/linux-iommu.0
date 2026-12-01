Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139145;
	b=cORwVYtWoTBFYPRKkf0GKSa2jnNDqXfYOcUf4W7aE55At/sWnSCX90jxtrB6M1ReRziU
	 DV39+hhUjyglSW98zDJ+vVJIqHyUAey0TzLTna8H3udyTrVybwVdQiylb5ddqFab9Llji
	 +KgCiHfPq4rvFl6YB/j9kK1dsoKDE8REJsc9JuFklGYGlxLspECsDhqLCt084NrLKP58Z
	 7LvMN9FFtt6pP817HRBfYU3ilhCcugbHDAyq0iCeGG2mcHwMc2vtmzll6CoSSPL14x6Cz
	 5PyNpMD0i4m6dYRimcoezebavICYZTnkZS7NOnZobPgu0TJRXGSIKIHLhZiNWcWyQWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
	b=IBy9IYMtoNoLxvt4X9rCtbDVGmKB1rfq0Ky7xOuVStmnwh2Cwuaz8q+S7yO9NX6ZynU4
	 W7MtOHHOIKlmlnK1E+haxDKkJoGebZhZNTpntyCVYj9m+Tn8xcFW5661LHPD63rCBxOZm
	 qkEUY3+530xJiWhRQ/apylK9o35rSshUichhBDyUqmRdq1/6KmRYGb2t0DZGjQd78Eizi
	 VJwdE2GGAEdxhIT0gojIKoK93hOPFfHKS2JwtlJqvVMieAh3cSckhy8ACUP0JkZqn5oEo
	 CX8ljLjZQ5AE35HNKvYgm4uyz+zr8jcGOgVSUSJxSJVy2OVJn2NAghoz3QhVXQMgu0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l31PINjX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EenRZIe7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F50606A32C
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F50606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l31PINjX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EenRZIe7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wka1451515
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:32:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=; b=l31PINjXrvo+lxQB
	0ouMtVgbZwWMpBSvUPYNyD4w09lNGT4rz/KgRfucXWY7M6CsMTA8W6ZVo/AV1HhV
	HTZ5y0p59VwlPtx78EiHe7TPukmZ5US+x8DZogroV9nQ6EEM9LkkBP1tBoVWYCj+
	6aWFqb66t/iMkv4N0cKfwYIt4Jm77h0LrmH+22DfqH4T6jXm6rtq/RMJGHEllg2o
	qVIn7pjGxMPxx2wDcWsJ9pXI2q2YpBMWVxkY51H+/ZVwIbK16akJlQ0QAZf0HDC1
	GEjYqOEH7u2C9jdA7VEI0qagwB/pABQbTVarX/Vi07xmoiB9wGEDfCrmajCvSOBD
	S5nfNg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2q2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:32:24 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so7280419eec.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139144; x=1796743944; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
        b=EenRZIe7OIJNZmyZ6llF6Rga69xegtlsErC6tqjvNAIhZvH0MFfMIuIYWfjPWQETBk
         RmFOlE4xC6uDHnZAgPYypeBlAtWxN5m1W1V2dE5sWVXd8cokUFhmbQQW7M+spvHjxdkI
         17TUQm/C4ST/UulfXfHUTPpMHq2QKKPSJD1a0U3eH7u9hqL5OYFgALerIGFyQxlr+8U5
         yw4Eq1pmPOZ/ylTLWvlumEi3DgUHsuWil33WULL82jvEvbPuzg0pgy7Mwd880K7b1Xx/
         CwZoCeDypYZjyl0Nz9fyNwuvgYRoIpfUcsujGX/kVJYWsP3K2b+AM/tLNYVhdaF+BD2v
         VK3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139144; x=1796743944;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
        b=dhFKzzDkDYADY/9TBs30odPVSu7H8KVnkPosu3RzYM2OLXeG9bauMTNQZMVW6i3F0n
         9Vihcj7fmhkAJ/Hh8wUnYu0m3OkZCzfs3pE0wKLnsw8Iv4cMXhP2k3UpXA/hXHqpibYo
         kea2K7AyTVV4iF6A/pT8HjvXFD+x43GUNsMMzdW9lKx85di6ZiILGCXmppo8eCIrVdnf
         3O3zZkGfaKTI6+s1yTJhhi311PET6Mvi0zsUcoOgRTfIAvQIFPBQUpiQ3zADKVGTyCP4
         rPwwOjJKbLyMa8oiDFo3MPHwE3V+D7Eby9KMwxZFFrpb73bLRkKndjSXyP3aK78Ew3Gy
         iuDQ==
X-Forwarded-Encrypted: i=1; AL+hErGmJkUEQj8lbILdUyAJ2Y2FGRFk2Pl8S+yfe5JzzNAWks7a6Jmx0SGR1yX1dIhoeBcxwcSlWw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+wtZ7GT+yDarnZIpo++6tbMQ3X7fKYV/DmV0kJPtZu1bm3VhZW
	mi151iZxw2EeYIZS/SUJHvrAb9lhMKQKBtpUM9Vt77F6NX1HpaMR/aXH9aYrm8wTPAcLS9Z9iu8
	I/5TpoY2yCLHcaMnu0E7HTTMQn07s7qSYSIFkxK4qIF9WNH6u+HpVBEG+8bx+wmN8fA==
X-Gm-Gg: AZFdTZc08TQxymYVWah63PcMm7a9O3QHsrjy4pwhzCcqBnrSiM6yzqffiBfLIxntLNA
	gTXDnu3yY5NDwLqxknVuPCJszgHKUhGmKu5E8lOrA3oBwZNk4bJnoYFrsfR+qaoOi2/uN1yAzfq
	2HxGaNzJlSdx2PaTnlqo69NQ4g6fMgnpDJcMiK0jMa2EW44VC/iWBVdR+YUc5D5Z961usN6x3z6
	wgWQvLcxaGgJiOusGQ25L8kcsVrQT1hoMAqxBynCZN+4XD4v6mxcHabhJI1AEWTtSQq606cewTf
	btWzoGHGyFsk9rGEGEg28Qpw6km/UBL9EGVMTAB7drvnGIoEtAdJRcVpLfBHxv2tK+cldUdvhDb
	dqk1umqbXF6IXEtxyRFTIzCst/apr9zK7n+mdK2p+P8i++U2BuacJU1Jdt+XJlIBxwzMiSJdl7a
	pbPrK/
X-Received: by 2002:a05:693c:414f:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-386cf0c8763mr24999030eec.24.1796139143753;
        Tue, 01 Dec 2026 07:32:23 -0800 (PST)
X-Received: by 2002:a05:693c:414f:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-386cf0c8763mr24999007eec.24.1796139143166;
        Tue, 01 Dec 2026 07:32:23 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:22 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:34 +0530
Subject: [PATCH v5 04/21] arm64: dts: qcom: lemans: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-4-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1147;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+VSfsHUa4M+hcSSIPwiIITvqJV3UFKf+ur2cPyenzrQ=;
 b=m7cPA+B7NnIizkphO5MF/S65NvCk/xXxAMaD78FUSDEPcOjF67h0iaXfdPRZs/vuOUDrad9z3
 TWfFw/ivsOGAeJXKoltVc8tvmra0eDzxoMKLXAUX+TlLnfctNMihBBt
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXxjdTPEj+hlED
 QHrkE2ZVieZW1N4OIP4O8WMqLmJyK4Oj8FBhrVH9sQ90E21XcdHaZ7d/AlbHG2nNyayaSLxd90x
 1ck+iGvcIkjB+KNDnl/JsHk+O9yzj/zxlnpyNnedR4EndzZ4J4mtiBmfc6QJswjZyfg6c6ob2s8
 1cFXXMhsSrOANIeFnmeh5Iw7Ek0ugXxPbN16IUsamN+0J0us6JQZwVmJU7ipxwsuiakmBMXF5mH
 7HXje0kcD5XkOASeqmVpOc+zwH41mR6Aw4duz1VrHM6raPzacb10PoLzx4XLqVLa3FAKNg2CMX6
 JMAlfgTdYOXhJ6Qcj2PMWg8exiJd+macq3MFrcKELh7VlJxEQxwJrUExfyxcM7NNmXrOgh99JBt
 NjDtfzztxp/CQwoD+bG9Gc/JQfWARbdhMQAebUZYaxpryAQhVJy7xuFfproSvh171v2E07SyNSM
 +Zu1rBY+b1jd6QjTV6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1JUw7tOw+Zgn
 AXP7UESGIaLR4xoszPcEq/ya09zXX72lp4tYecCCmx3ZccWSNUsPrPiBfnrfL8308sAChj2G7KR
 rLr9M7jhpBS6gerMb1SQdwgaMECW2io=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee888 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=l7aLko46fz8fKmaV_eoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: vRpSPrwN6b_hzXHbkRPgbJExxJPup_8X
X-Proofpoint-GUID: vRpSPrwN6b_hzXHbkRPgbJExxJPup_8X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Lemans platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..18505d60eae5 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -239,6 +239,8 @@ &adreno_smmu {
 		      "gpu_cc_cx_gmu_clk",
 		      "gpu_cc_hub_cx_int_clk",
 		      "gpu_cc_hub_aon_clk";
+	interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 };
 
 &camss {

-- 
2.34.1

