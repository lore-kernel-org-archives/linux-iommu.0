Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139154;
	b=Sbi78nuEtf5dmK3mfPcwO0tCKjsGnuWobb7g5Wb0CQkkvD65WYSvbHuytcgyQ3Ay4KLs
	 ZcNeIc9Rjy8CMythX9+TTqz6E5yUf6vkwnHV4JJwz4VR5N1kl5Xpdrd4c9mJtS2XQImnd
	 8jiyzRjeSOJsW92ks1OVpB+IShMbvhK2XqefaWkmEpa5f//2GF8X/uXt8FchV6VdgezRw
	 BIQ25AbZs7eZ8etVLLHv2DGKb04L1b41SsPp0SYx9DfK8zKzHHNLBI8UMXH3s1Xi93A9+
	 2ZMlUhZRZWSNdiTCFn4X3MtM2EP93rVis4ajJnIsijWaNjTBl0cFWle33O71yD72lhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
	b=iIpFa9Aru9CR3q/aGAT2x13/QWcbRZFYdPATTbo2dqeNLyDNuLJXVC7Z1D3516eXY9vM
	 sU0OVWf2HHWTP0RzKyv1EyOjCg1Q+lIUAKc2xxZvD0cioBj+//FSAV3x2gsE1mde2lAJZ
	 k4Pw2gTjgqnuBt8u3Usx83z8ceRBz9lzJT3EowJNW98OrcHCOKz62NtnqHNbUQ6X7rdgh
	 yqFGItyhpDWHmharcfMJsDpzZnAq7Vwz5m4JNd55txHtJfyOrEWH0K8LM+IOZI3sXdUWn
	 Dx8WTruTvHW+ztoSU071TCBmKHdbDT4m94bhv0t/K20Apkx7gXMpaQ61VPEhegVhvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKQFD6Ee;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YaogDbTJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F12E606A32C
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F12E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKQFD6Ee;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YaogDbTJ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7m843650814
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=; b=mKQFD6EePPC5QlTp
	q/+pbTkYUpeJs+Gn5bsybVtehiYVTj+Bxx3c94qrf7o7t0b+MOM5FRP86WAe0k8h
	wykIy3qkFhVTvhJ70eQ/XslZ9Awj14qB7h4jUwoUU/dmNsGU8Olxs95GzezuNOlP
	X0lhiDzbPOUCzw0tixDEBYQE0FKjX/NMfeLmPSTP4Ze5DushjPWVpYRkLOBCiPxH
	gwMYVPipJxTNJXtNttxmtbaYLaWXq6QqJFIusXNQZQf6B1om6Vsp3yeqx51vcLHN
	AdsrqlmvMMfS8RdAlsOgzf+FA+57am0erDaJNCsnjmcQQD0/JWN+aC/CUezgjIG7
	JlMn4A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1htny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:32:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c78aa0dbso14564847eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139152; x=1796743952; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
        b=YaogDbTJYgwie2u/vUukzX8jw4IfjOckl/qE2u6SNaY4Ew6SyV7rrXkJ/yNihPO+DG
         ofoXS1Y7qIL/UxUSeIC3wk6rsAs9ni7iDKvy0Ym1775F9VF2kCiJPKoWLYkqeAGiQ9l8
         D/FWHW0Wk+MxHENmNuuPFthCDzoNaOYQ5gXsYASm10KEqra9vLaw+iitIikgUgQlLYy2
         bW9sT+Eo2WJ5KVZefmxvWMAYTMvgtJ3+b7aCGx1a604GM6yLzrFOnro2knMwW6w4guKm
         EFNP8pgsmH5TgSzdLfH2SIVB7daQ/WV5V63EgF4yjzwet7Bd81V1M2/gwxTyBM+PevUh
         71xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139152; x=1796743952;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
        b=HSlo/vN79J3PB0l87ZgfrghaqiNpDoyPLgq2HfSCgQrQOVRZfu1ttVQCK5QbKgBe1B
         ezUtlYAFdoNKnLC3kbkLn0V/xinFGAMQ3OsxWLZJMt26c7HrRnGtwUL1wT5o8P48/6nd
         4AM1mkdd1VMRsFqDkisQ77pXrTBXwL0kcHx1xIEGr0GHtf3+/HvfbZNTUrVpMwLCS9XS
         dVlDz+iPHqmmDOUiRT5hl/k/zSB3UrDkHth4lk6QXVSjVJ3NngsYy3Wm0PAF3O8qbRoE
         tLwh5Ks4HRTBM0SVnpq0V2W3AcgxOBnNtQUPT53IlqhIoyma86GVzO5A3McSk2suluRu
         fWBQ==
X-Forwarded-Encrypted: i=1; AL+hErHDn2gt/2sybHXLRjhf9i/Z8Rlt2Y93LOFC6fADfaZKGg+ZJKt62HswkIr5U8sicOWze/C7Mg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/R4KSiEhOLK5Cc1z7Duu0FGLfXq7uv5MMlxy7mbYJ/T4Y32b6D
	6iy4AwhiiAb1xthNLnmwpDmdJ8xbRrvtT/nzbK49hf1crr76DoXcksTOLGH0PTpDXOA39RjmlMF
	8SnD8iftnqU5e0lF8s5mCXrWLMZxki+30IsPzPi8vZmPuOWHNKd45NEA/EaIjmpbdiQ==
X-Gm-Gg: AZFdTZc1ScVcCgtU0W/rVbutenuVx0yZRAwBS1jKgoxcEAiczst/U7ai6tahvwrxQ3M
	arHtRKFmp1gVWTrbOSMnFFXjRXpsiKoc4bv049i8EX3hQG10FWALI1wYGfnirMqcqb/jjLl3Fi2
	lKmnzMAWRYKfnDWfsMl8CXpINMj+68Wv6KsDeFf5F8siI8QNNoidRBoc+o0CZiSpdRIaIA30r8x
	G+enTc2HGNhON9wRe2G7gpKLrV5Gr3u1YvN6MBIqIwXc67e1H6vygTVgogQQBq9rl4klNHfdfLI
	mqdTGg0lBSSrFsYkxZjeGixMXdc2Y3MuO8SsDeeCDwUqmecXKyN9S6vZjafonFM187+0CvBTbgZ
	o/iSww9okK/3+Uyff+Qhc+kVRYFF+tfAkIFgGcTl0bjaFxjYi+0ON07Z3TgtcDkAdDMuz/9Tq4J
	Mi0JB1
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr28678677eec.11.1796139151604;
        Tue, 01 Dec 2026 07:32:31 -0800 (PST)
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr28678607eec.11.1796139150561;
        Tue, 01 Dec 2026 07:32:30 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:29 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:35 +0530
Subject: [PATCH v5 05/21] arm64: dts: qcom: monaco: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-5-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1132;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=3LI0tNgS2HRpXGaYqI5/XtulUI7reck8jxOfAKcEdvQ=;
 b=f1URGPe/tAeEPTHFg6VqR3DofIYe/YR7Iql7n9xKYVLAi4odHfDFu7WYEK/K5KSQ4QMK+jxAI
 yeK3gA1rMIXB5Oa5Ro6F1clMdPsaCT+oV1OLAdKpSYJoWj/ssTgELpa
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: 2tef9ZMCqVrzC945vAFrL9NuyhmOURxe
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ee890 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=EzTgQT2ADBj4VUy-sZYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzIO/WaPoMaW7
 P+qT661ndFqVWzTT7bgC0EJF31q2D28ETBr9nryFVChg4+RwXCt4oDz7QDUCDj9hhIV3GMeA/1v
 Ej0C722t6E0+/UuQ88H92r9GL42MfSs=
X-Proofpoint-GUID: 2tef9ZMCqVrzC945vAFrL9NuyhmOURxe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwJUklbFq/atV
 anPWvFkNiiQxCmF50vb5Kx7dpRobv8Actuu8r+djXgWpCx9LkLLqJU7d71SINpYfqbxwoDC2a/7
 SVfZv5Vqx729m0UQDobzbrby4zaQoNx1uSEdWsabtgfjeUCFT8ydn2LGA4ZkjAzPOcMEH39kvgb
 j68rwfHyS13zKG81xHgJ61weh+tIvHr3sHe6O+Oes5fEJ+vekE3Qatda4bb69I2vW+pBVaHOysM
 M3QVBFi+ADfJ5ZHLqdUl/VD3tcXam8KWaUt/4uxUcwWfcHXpE7hbQ6RJSSAaNLuSlm6C53E7VJV
 IObG5zvcrGz2aQDRD6wKqNY3bO/BrXiyD875dHvYf5VY7PxkbNkEYLmyIub73b28mwIEQ0ryf7p
 e03v93ZaX3GeIHWVRcdc0Zb9u3VdXvFgq7enG55Yd3MGiot+N3DHPoExSrMcLlKSE3UTh5VcA0P
 xDJDRCtCtGI5xpN1WFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Monaco platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 3541313a79bf..13214aa77279 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -5113,6 +5113,8 @@ adreno_smmu: iommu@3da0000 {
 				      "gpu_cc_hub_aon_clk";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		pmu@9091000 {

-- 
2.34.1

