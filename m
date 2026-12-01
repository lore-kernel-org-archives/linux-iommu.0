Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139197;
	b=DtaO/sktzNghn8N7qLvKuvl0bwuVULxVD/qQn8KPuNPnlydcd8A+sZO3Z6gLVFy6ORbB
	 F/7OVRxURwOFMyhI6stlLCSQIlxpuNiCuPTwoC0paUFExlKhWAkhia6TEFeEUp8q7LpqS
	 9kaYRK9HXC7/+yieJQMaoMP9qvQGFjAA5Io5ROG24CZSD2feYKuWEOMs6dPXfGTyMDRZ8
	 iuCEtQXZ4tiWIRxTtyLZ1/UNDTxIH6D/NszS5v0hdaENwG66UDuLR7Jw2Ch5enUtLTr3P
	 jYPD9mBM7rbRkyif8Q1BT6FajOWmbrYoA5/S9orCqANYwWPoL/QKalpbOuWL/IjfbLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
	b=tbGEXF0iNLnREGQ0RLZ8fczjVymsctgnLuPBx10MVUvgsZ/jj5qL1TMmn4RSwLSjPHRD
	 dE1f5cbS3D36rZmpH/dBIjqhRGikMvZDtPUCRktnUVGoXbmCQ2hPKmyskKHspuxuFy9p5
	 LdI7uUy7OYjQrdKWTpyuKAV4aIIAYgKEQ8RPTUo4+Ap7v9u0Eq+lrp35gTecjbS8t8Bmk
	 qSMbNJd83NHvu5j/QCrB+r914W07Eq5XTibW8rssvRklu/WnP5SD77JnLq7Hm0WiwEeaI
	 IzeM4sIo2jVtIpL+4/IT+1yFKxKnKie7Bin4R63XiYZ73dcgAw5fus+rGWtRSdphLcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9qaT1Nb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M7sRutB/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4694606A334
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4694606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9qaT1Nb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M7sRutB/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6o0b1996824
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:33:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=; b=f9qaT1NbMyUszmF7
	T69kxPzZPN+1WT4m2DQr3gfV5xFffD2Tr91/sW/x4fPbA/K3Og+VU31ibQIER6p5
	zIMpf2cGV80BlOS+SZcdfbBghczYp0k6MBHU3PoCPG0lS8Nwskocl9KffCq6SX+X
	FZpKYklvxJWIQyTHpiNGbpqdxWMwTkds1ClbkLMBLQH4QYWWTUjdDDgD4zAs4SeN
	EbATo/tbP0hhViUITiwNgBalgDIB+7B/3cwaVVpcHtBBSdo+9HT9u+5Yma66G+o3
	fEpA4lmjYCQGhHEPbojT94uI3lmWJOBLUj1+TwlCaaGSdPTSYePwWLJyRQmMtZO6
	lINQIQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm04n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:33:15 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so7563219eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139195; x=1796743995; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
        b=M7sRutB/33ue7EfCGsT3XEfTwlat1bLQhd+sn6ktegaCnVDgHd2NV9VPkMFeiyh7/y
         JKS2SvZiRxj7CYo5kH8FXHOb/R2yyGgnxuHfH1XyH+k/XkVGXBzfahtJikgLgMk40zTC
         NjddecmDOmsQyfolCu36p4I/LOL2yuucZWcKiaHDIANOBOa2p1XG3jskKSAAMd8lqVAu
         /5TECCXBijXBoEGuzjyCvltUQu5XgHppRn86ccQ8OGvnbREQhmCBRd0PrLakk1RdyjrI
         6RQS/K8ZF/a6NrcPIYSbyKJx47DJL8Gc+Ts+CfL8WWqsBq30kirjJaDlJ958LilTpU7g
         Lu9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139195; x=1796743995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
        b=EDK58cIUKYl/eqMwGzOreLo79QF4sUwdkUb4vdbjZAXr3rGFHQlxJJAARytsg1EHRd
         u4eC6iQx94D0SsC5T/4tf8dTEnW6dWatT3uQADV5/DTTiePqmgebt0qHROc1UM4o8AJE
         HPgcp6I8o8L/sOoGvIXh7yPIbDGe219adybXKrEN3epUFJmLwpIkFmL0IWuCKy5yroK6
         KXd54c2SjJNbXZeX41LHivt8mf6r90sKuaqMWorRdSKdiQczSbe1lIH9vuleWFYPzHog
         SD3/h2vUEuOVPd3Xz1ymce9WtQjtov90fGXE8RbuCyciJUMT/ozHbAaV/rK+jphHV0ch
         enyA==
X-Forwarded-Encrypted: i=1; AL+hErGDTGfRZQGc/hFwJ2zGkOU1vF735X8xBeSI+zhLn6+DGkWaBy6yNNH57njkfissZDZDH9N6iA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/ymQk5iw5VGfyHn9xwzgSzg1L49nHHvRzJS8df4JmkyXQkXjRD
	9Uok+oP99ZC6bE8i8YuTtYEIzSiS845mhJWvdKuHJdkYJ3s4EEiCKnVSTM1d20X31VsULExfBCv
	nzq1nTr9dePERbGRVniFkIeCXXK1rTLPKPp123SDTGkqvYUSBADa/AjrndUFDxy3o4g==
X-Gm-Gg: AZFdTZeZJOu16IgtsscMColVvq2/SKubWPWG8YXq+0BzcjmlSfuIgQ22w8AYPMAniic
	zwNsTcJjy+ei7FwhQ0Rj8smEjdJOiA3U9gOP3Yp5GmIx4bHfflnzpo/gWj0iKT26QNHhow3HAcs
	DRX6LpXXG0rDPcnaZa2ijfvRds9WazmlfmRariT+lqJZxDMh3CBPJDJY0dlGW3nJWGIXHvdyNnc
	Wx3IsgtUsZOaDzMMbsfDwycD65MK7oGSZ/MMjVIUmRmOeMagzIw2uTrl3rcGSpf7GtchEmUVC8a
	avbDyE42Vv92att0c+BWkO9TNRfYDlRBWfBTyL4fhLJK43OFqRjVbEk+ZQ0BEtn5vkbEH2k53zX
	+cl2ug9Gs/Lkk85YNoy5Az9YyNxSveajJyHo3pTOzKk/UJ+4AXfeCeIPTj4yHYx8oeW7N5/u7o/
	zokR+g
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr28884295eec.5.1796139194403;
        Tue, 01 Dec 2026 07:33:14 -0800 (PST)
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr28884243eec.5.1796139193693;
        Tue, 01 Dec 2026 07:33:13 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:13 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:41 +0530
Subject: [PATCH v5 11/21] arm64: dts: qcom: sc8280xp: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-11-4d22c4b85e30@oss.qualcomm.com>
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
 bh=0bx5H9jEw5Va8kQnIGRQh5k3xU3zKqE0kMtfKcSXGxo=;
 b=D2G1jXuU576NtZGpFVDs/kjpcDslZy5t3QL+I7oT/7VDffO5nW7QM5AH5xthSdEKcmF9n347i
 wX60rHAVT0jBaD6roATb+pERWdh2lso0AWuVRFSuMuZX21eUo2+CZs6
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ee8bb cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=gJkqCKp5Tu2al1pXNpwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+GcGoS+RMTYl
 AXkrVgPon6Kzsm/F4faT1N4AgnAZSAdc6LlNmxs1qHBq1mRGWYiwW3Tze1er30sLd3RUqEArY4c
 OptX83e4r1MR4n6vNcpI71T4PufozC4=
X-Proofpoint-GUID: Uz_mbVNgcjwlbFb8jpH2KgYUJ0UobFk7
X-Proofpoint-ORIG-GUID: Uz_mbVNgcjwlbFb8jpH2KgYUJ0UobFk7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6Erg/cDeGT+j
 zkcJfN3YgeU3SZmkwEzJ50rOSA/cJh5MepZEy6huc6h0GmRQrp5sWkc9FBjoOYVdijQfYxrjz0+
 4CuvsB+fvRPD4PxYJ0YgLCOOQLwF7/KlQUZ+Ztgi3682fqbaF83k4sLO7cB8TpvfExnRTdgmZs3
 yujmOPEmxHyMfDitlqxt0KihTNoXaLu9VWsjdKyD1obf90wcvp//oX62+H0e3c0usTjQBYtVvah
 nxdP1zQA5fciem5pjFK2DF7UwKnUIgc0D09R0K8yClScY9GAN0h+ZPoGjrXgZn9yC+HhXNmhms2
 I5ZAKZdpNEtILvNt5Sd+EKKbza9UoHCcqCGQ6ENPE77oU9VgFWvxYAZRNxJQyli3RtlF9Uv0cAd
 GvvgwykQfXaR68nYBkocRdhnBsFweWW9wUKxAWtEXE7H6NrDpvQ6PYBo2C8sj7S1ZYf8xSTls14
 o30RlUSGvFhJ+UznXgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SC8280xp the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 703b4f4e2059..74c53e70f0ba 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -3564,6 +3564,8 @@ gpu_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		sdc2: mmc@8804000 {

-- 
2.34.1

