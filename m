Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139180;
	b=oasWnHSL/jrIPtfcOGNXfKJYERAqXZf22fAHT/0zP00Y3vh4NXsIBapjk6Bli6ISxGNb
	 IC1Co/n5eJW+VrT1UaC+w3f7vneHuC+tu6WVnTou+XBwaQpih0WNABj3rOcBbrqXbviYk
	 5gq2VKTo6wghWEjdu2mobRAAol+Z7ZPMBoZQUAeTwklVojNHNTSglqh0JaOIKJYI7Ris1
	 3+CLvjBbj7ct+Yvzc8GB40TtjWVXbAohLPEw9WAs/nDjVoEmlRIY3CnGXPxdeIq9DI6DY
	 XYpK063bk8Y/jnK2VUY/BBBuvJEIBHD4yEu+LCvp9WgOh1Bs8NMj3UpOGqHACEEYfFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
	b=KwZnBZ/3nIz2RoeybctcDARiaz43b2sfPvBzXk2/TD9fhK3zAGROGe3G9LLG/8nShJKW
	 pm7rjUEbBGcJ/aG5lKf/clkxcPIvAPl5BMGLUEi543k6OHdQHiFD2YE479PQhyGPhXtrl
	 rN6OKFjJzFQE44m04RuD6Q4RGjb4jQqY/KyjUjRc/ebmt5Tc1NSuAzfl4DgDcnhuqUEW9
	 J01bJ1mSzUaJ6YEME2kjvtVwo7kueg0au3koIlh/NNBt8ej0oUYKKAdL+oLdQhZ97TPvh
	 0+ZdSsf5L5NWfULzfDXc7CWdvc9jJJcHt0tAYWUbuLE9jJjO+qRQ+8W4X/H0zlrCfyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNM1dPl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ViSSa5PN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D162D606A329
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D162D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNM1dPl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ViSSa5PN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wdY1451535
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=; b=YKNM1dPlTtyxHj/F
	bJ4IAPlkaNWjkP4UAcW4q+KeDAFwnY5bgmhzz3mAtVX8d9NNZMVjYCTY7/UGDV7B
	m0ObREG90ArFrOjUd8AkKy9VNNUpGeYBO+MuFxmRNpZgOh+Xz1WV37sTBziG7WNf
	cd29GKROgRpXHyqgYEbCCu81AIPmWv7hs6OFE3UieRW9iR3LDdSlfEDmQ5aXZ+Od
	rdGl9frayyyBqrjCWQyB3jS7uRXBi0fjE+lSqMQFp3Y7KGoRbe7BBpchWZByckhT
	6ZTzWpaMR49yT6r9+BLitLJV6RKRPqzjx6XRMhpB5Pyi3dYr+VnZuCtJTkwljCY8
	IMSqbA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2q73-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:32:59 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386177b0516so4262764eec.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139178; x=1796743978; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
        b=ViSSa5PN7hb3o+KnkuVTf5jg/4lT1OVYnXgqRV/ltq56i91sOe4fPYEQX+rmPxkAec
         WQVrVp0X/wFpzPpu3c34dSDgi1d3NFGT6tD1a4hTbL2/Y7ORs8LCh7L0Se9WT0TGXVpL
         g7WJAQCxwSWm7AqyCmvEBzZy4G4huB+Pn8bfKifek8Gp6S5MLXJCKedISybc51zSWZWl
         iAEGwvG3QaljmxSOPI++wprrof5GnMUgeMrOBufb01itIWYbPNyiA6xdmHLIVen+8mMc
         vspB+UFwkDgBU7OKfwOjJbTZ9aZe2fuU1CWWwIEGjBGXeVY6H4IxLuKuVd/8pk0+dvag
         3nVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139178; x=1796743978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
        b=P+UtgfZnVDM1b/MF4UTbIlE1zq8fxb+tvrAC+cCkXxY7fdelHNxxPrPqfNbrPqBxs6
         9hccZ4sYV/OosZzIXNWeXAz2/Amf5qD7aTP7QquF7oCLs5Ba+D4cby6WLa7k5R56ADSr
         05NRR0XBrLzd6HO1vUoovFSuU59hwOVIMyycVPwp5nrTUV6YA4WqHY2bFiIu4FRNboXm
         Qgykx7+uTmZzrReuekY/EFFpXZ/lcTcuFoawlSYbPuxu4mFyHwAGOOlzkECJgcsLUULF
         JeG1klolc0LaLb/E30liylf5OTeK9IHfHrcIE8YgyXXzbld+U01wy66Cqy+G+RAGomsa
         5Obw==
X-Forwarded-Encrypted: i=1; AL+hErGUeRXVBf8UnuoA0Fqpx4oPG35c6JIA41Ky3yWusDrk0gcTZBCF01skCeg4ZF09PcS96AEayA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Tpad9ZWZzC/ZvgNJjWhVam9ksWOS2/AYSvrTq28ryK6lueHK2
	/LwF37fPkHGGqGAmhn5QDTb/Qrus91KjeVLlzcvrYYf6MhHEpYdeqkka+cT9AicYLkPlDJIOxcV
	pCCQX1caQtqSvMhyRMG1LPpBqTyO/1d3Z6lhioiZPhMrpNe9v9HnT1mCzr68WuARdzg==
X-Gm-Gg: AZFdTZeqCoPcraAfxSUqAEU4UT/Ur5ghMTL0YgC+3X8Xzd3SBW4HQ3f+2o9EqCUnb70
	UfRjN9QVMq/SPzwtAwvyoz9a9MyWGNIH+SP3V0V5azH5G1uQnLEf8UgKNiZnnSsG27UWcS983f8
	Nk5TMQtTkc/Qphkp1YzhakgpZSpXtUnL8TxPG1igGw8VnFDlYAkRErjJBqacq/Q/t/wJUQHu1bY
	1Zy2koUK+Uc9m7s/sch81OLcsAMhAyeKihTOlTDaPE084WZ+JGtRmNLxVZf65dUtPhG0O3Xu76g
	yDE4Gyfj47reGZXq3cnhDX0atIQu0DWPRA/hqOho7CFEWurKosNbKAuuwMD+dXNUQY3/X5tGs42
	eCECYiyDrsXgCHS8MMXtzCWry+duMF58zIqSEpTcA9PcmTw74ad+jt6GQhQ92BEN4ERRu4VLZzu
	MliK//
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr38520823eec.6.1796139178193;
        Tue, 01 Dec 2026 07:32:58 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr38520788eec.6.1796139177556;
        Tue, 01 Dec 2026 07:32:57 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:57 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:39 +0530
Subject: [PATCH v5 09/21] arm64: dts: qcom: sm8350: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-9-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1154;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=NiURCZ8454KXc2nKDjvK6T3N9nTd/a9jlqXXlGdIBb4=;
 b=ZjhTU+e6gYUxktf2fF/tSzfmsLMesdVvFiwh66GC6qkOyauHS4KlWdg5JZwtBXEctNgsbgPCO
 HPcFPS+ZZTEAYuv+QKJrlLO7cEqmkhH8XWlgTKc9677X1xMD3ogFC+4
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6oXFEg6igueW
 JC0/Vx1aN4+fmvcyLBN5PWu736V2pwm2lsvVBbr+Hfpo/NiCOTCaRlvkxQM6DD1rABKiZ8awEAi
 xzwVD437eC4fr1vtlkgLG/3/Zblf60BJuM6qKATf8Cn06U/Uzb6iCzFdp+7kEhyUvo9phWbcw3c
 ZPNzSuzamsRBe8NCVQQzeH1BiV2mx1chHkT3cMfSiw3uaJq+p+Iu7wEWvu3I9yH7eDQqLJsf9No
 mUNjPcle3swdumWaZVYF/74tFwhuU6zNr67Z8N1nEu0YaITZKRkXiPmwkaKcmoKCWhbyjbOamyZ
 mSehTK/eXCxeGOlbQXfyzzCm5EEMX8YNe9sJMzUSM6lmR/7ZdEHju7bRxzgkztHpt028RE1Zb08
 9xabW3YVokVYik9yNGl6WTq2sS2lyCmot5nNR6rTZxFMzKzb3uMcYkojgpewjscldS8joh9nQoq
 pxNlaCZwWJGyOUim64g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7Gekw4yJm0dC
 VfifA7suLLO2nHZp5sdlUP4Ppc5RAzC68w5uSTj1ItQsjAP1k0sZZe/NU2YpjsD6bx13OGZd+qh
 NTMDewYwDN9JAUndcaDfgDpoLi9qIcA=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee8ab cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=tc1TWAvYerzeY2VvnAsA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: P1QVuCrh1vYo0fQV7e6T96dBi5g2Rl2p
X-Proofpoint-GUID: P1QVuCrh1vYo0fQV7e6T96dBi5g2Rl2p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8350 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index 7b9966e8fd4d..4edcb06dbae8 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -2566,6 +2566,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		lpass_ag_noc: interconnect@3c40000 {

-- 
2.34.1

