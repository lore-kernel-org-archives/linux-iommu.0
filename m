Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139203;
	b=LsDo02a4UV1tE94JapgZ1dNfXnJRLO57vQOHJtW3EPvDZd5isMT1+7x+CP4kFr1F5ojF
	 VdnNpPK8EmRTNLaIfVjZ3HMX74BqlhTl9JAVEzeLIDIBKCAeRC1qMPYQj4oOhAGulLjh/
	 giGf/HnbMrnk3hhU6RIoo++HFJqmZMtt/j4xGwgoM5piueuL6E7uxrmTwOsc1y1bnfXiC
	 SS62qlNcq6t39jjSjKdDyf5AiUsIJoOx2HUf1G3i154kAHHQveSoN9dvSJHguBEEHQLsO
	 Zp92Bk1cMUgdi7OYArBZB9qLYpykxl8FdwuSOxhVBLaU36MrYHImmF5WM2o8pM7DhQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139203;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
	b=NQ/jSlPqz2z6DRlqXLzgsk6Pf0v2F9rMHskZ5g8WzL5ihSN1vriz8hXcEyezHi260XDq
	 U3nb56oxYjEmKM52o9N303+AjWWFNlOBXD3aIkkg70cSgTP3M+bEGr9wXNZiecRgZ3Xhz
	 sRNbPTO9lf7NVxq2hwuMnacbLMYWqmrUXnJ8eYGXTC0MlD+y1ewkc4WRCnsC4VIKmWUAR
	 dSIsYsE7PcLL9NDJZALubtqxtijczKSELwo/Wc9Ix0e7ZQy0J5EjVUiBO822m19vSR5IK
	 oBv9REbmNYY6IlfCOyD2PptYodueyg8i1xzXEyfg9eYQ7KOTNxro+5+g+yM5kPsfXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yt6uAlfB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WgK5Z/9R";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58620606A320
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58620606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yt6uAlfB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WgK5Z/9R
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6pL01079492
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:33:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=; b=Yt6uAlfBbclejbaD
	5U5qJI4wgWiDiIOSm154UaRdp4WX7dL7YcIGeW+1c9cy0VFj8ti+Md5ZuY9xwi/X
	3bHU1Z+NNzWVMwIHsFAJdJ/hjU9WanwZOQC9Nw3tWzk4xaVCy//+X9BghsGeg6HM
	/mnL30rU+yVw5suvNCKNiF+GwKqG2n7tdpVCzxGBcCJ73+tCUCmsy9v65cJXXqEG
	v8eJMwxCVSKkcP0jrDwH8iAl9acgnLf3Y6qZD/hmHnmBU/sVDHecp91zm7RkXM91
	maLoJxEOhWA87VCZYxFH4mf4ULqVAjtr+ZoYLipSI7sfQ0auFWwXNfYiTZ84kZqP
	cUtGsw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2gus-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:33:21 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso13882975eec.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139201; x=1796744001; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
        b=WgK5Z/9Rz8QzMN8OIIa1ICnGdejVDFtCNmE4ImhgJZacLZDyW8BNctCODdokTLEtQ4
         euaTRD5ZNkd4FlKXtQvXMON6cT25m6INT9570PUBBTEZ4serGUiO7xlJdndX1V0pV/Gy
         legLaJ4rKChhqTVJqOEACTxRd7dDVzIol/pDgmK27T5/toutjvMuAJD+9QV64Y6kiefS
         Orwm98QOI45/StQ7UPIZsY9xh939wEeOQEXM3KKT7J2lleULhj/TgXmtQqzjmXQaQJLm
         Oshb9P8od3Bpnv9hzhCi6ls1RAs9HFiMpUXoSnlvpFWt8SIIcnBcIqSbgTlPS9WgpufL
         lVRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139201; x=1796744001;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
        b=GfnnY3FsaKZYRPstWEMt02GHyDmQU/ogPrb0NTosqNXolqdLVCjkTJ0qlLjqdLg+Aw
         nlyjAAVwHoy88aXoII9xJOm2dQ1VYv60U+J064nCYaL72DK2CrSl0w2txMMLPt6UOnH8
         tcHW3ARwb1L/1t8pwTKcJ/Ehh3JQ0Iw9n6S2DbkXAMk7hblhdsredKZ1b5b7kEoFq8by
         5yUsMcWHaYm8PvvZ8dj0ZnvAit16hn4kBpMbgpyxtNBHlUbsIez95QP3mlV2KW4VpUV0
         ASt5rrSTnK+Y/pqCu073U/av1ydWx5GMheVImw/WOyvfgHIxNVK2jttdUxXTgEihXmJ+
         gJSA==
X-Forwarded-Encrypted: i=1; AL+hErGUm4rwbAZIMoCrD9Y+Q7iVLBql4dxTZA43ce5ZEmdBzMiyzqirw2c+Q9arVdFPwafwzabBWA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Sg4b01uwduYA59qRASW38Zwbc42tedVG9uZdsjnHz80v6TGpY
	RPZvZl7yALGd4MZJHYxAmPwTy0nLwG0t2okikj2dnOmDqEnmshbd+M3Ovmfb+WLUX9tmPdAepXP
	xaWlub5fIKP0ShDMV5lZW5UbkSsdJ4tAAWV5JuEQ07pon5OrQvk10ZghAYxK3CEMdbQ==
X-Gm-Gg: AZFdTZfbgwafVIQT1wXOlOTKwIlKqYRllfiGONNs4UasiRUPltFmv1eR5M1fO2J5b2L
	WOxDNUvUAdOJHcHfNaWlu3xwTPsgkxW/zKZsv380YP943kELhGVJmjNrslARXo8eq0GW8Y7kN9k
	qmZFXLrFgq8iLzq47vbPF57JYWCdD9dd1VMKtmTDMh3KQ4WCcWJGJCn5WR7bvN4KIfXe49OYRdh
	V1xOMkWI/7kALUgx+IurHLRHbLzGYdbbaz7+TAF0/yRzyWbKLMhT4lsHE1u3hcKug5efVfJiLn0
	1RqBbr50nMbLInkMFjW5iH8fh0d7FCeKF1O6gPJHmbIa8tgGOtRtyH6UFtLQkl37mJzWviIVAn9
	/VLrD1K7mznqAK8nkt6xL9yKG+7gB3rKkgb375X9qCvXDV+jVLCqIPdIolYYB7PTEFfoFrQN2yB
	htS77+
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id 5a478bee46e88-3856fb6a672mr41528883eec.14.1796139200760;
        Tue, 01 Dec 2026 07:33:20 -0800 (PST)
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id 5a478bee46e88-3856fb6a672mr41528859eec.14.1796139200170;
        Tue, 01 Dec 2026 07:33:20 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:19 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:42 +0530
Subject: [PATCH v5 12/21] arm64: dts: qcom: sm8450: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-12-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1160;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+WRYxc+6EkGOgAYxMa4V8qcIFDHlHQNmK3ntCNNeI9U=;
 b=GA4Nl8++lUGz0+ECswr5WDxHvxhI58RaN9zVnGc9+tpnXxduBdcQ+oKPDtKPNTUiZyII0iYpG
 vEaLL+kh2amCRJMPEcByJxm72ORREgKEnTfOphAXGfXQ87CpWGTyOy3
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: XvtmZJyjm6iX7jpnVNO0zU3_qm9lQNpJ
X-Proofpoint-GUID: XvtmZJyjm6iX7jpnVNO0zU3_qm9lQNpJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0pQLzynShJ07
 +Z5PBtUr9lV9t6WnejhbEMxhYfEh296JDxAglriTwmiD1uzqMtLKxaAHhB9QV2rAH2GVGdITuUa
 VECzXrUmicL98F36QTxdQSRAeTuyfGo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXyhieTyde3PfY
 nO2rhCJRt9S0WNM7vKaJ0lo4N3DzMvwnkD/LwZZM3xZRHjB22u3pChPjK5S+5myuZJMAro6c0Oa
 tUboj+wx2IxefttXmxY+qCtE4az4Cbz/Y6aEGqjGwSPP/L0TDBo7ZMJRFz3CxZ6eMQACZA/VliK
 UjL4ohuFOcdkECIrHPtGrt2/CcLNGcoJ50jA3accguEKL4lpxCHc0cQHSZy5KWIADX7EERV1mOa
 41iE/LpAR2+kN1cnjNEmOlTYX/quZM+V3mjzxnFOQfm2WwtGHOGENOMWK6bmCXss3B/AEpWe/9X
 7eF8pUFna+rDQJQM2ZLJxAx87QpftE1I35k1nVK+Uanqv5gF/KAnx72/X8HwbBUvrUc/+tHwYV/
 d4jpI8DFu42U0Eyd8lCyU01amEyhx2BR3MW4gaCsMuCy4E0yFazCC3sUh/qmN67G720lgYQPUk4
 y9kgbFJXZXAjDoPGA1A==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee8c1 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=fzENmhSgVi5qTvzIpAsA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SM8450 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450.dtsi b/arch/arm64/boot/dts/qcom/sm8450.dtsi
index 8f84668169fd..f7dab346cc70 100644
--- a/arch/arm64/boot/dts/qcom/sm8450.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8450.dtsi
@@ -2619,6 +2619,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		usb_1_hsphy: phy@88e3000 {

-- 
2.34.1

