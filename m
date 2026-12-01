Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139161;
	b=5UWAFsEJYVZzaU5fs3RS7oE2Zd1iiFu98psukbrLHP7COqaXJPd+/1lqNWyxgH7cbXIH
	 O6dJeWkhJfdPN1y8ekg/5UNgVEEWKBPMuRNcr5Zksx6gfrM7m82gkxsohd38WHoRgVc07
	 Znz4JrzCE1m6hyLxRz2MQvPH74ZmL59OICwpQorjPzefnK4DjsagvXFVW8nJ1k9Es/C/s
	 Laf8pZOJs4u0Xz2QTek8UeFfFFfZAMneKijruRA2o8AhNI6vlMJNY8fARbuKkBZWM5/NC
	 1Q40rhSsm6Q3veB104d9F7weI/DzTJwKwbcHXAmaNdIlgMYKTuwjFrCl1PtwxMTAG+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
	b=vxHy4uFWAaQdWRz98ezGw9QdFUxI0u5Q/LDHaJftONMtejfKAV7gcDBPuimU3blnYAWu
	 nfyTFkmroHbdCM3hClyWojsC08Rd/Vs866/Yd0zzNMSEqCUUXGis3bM64552vFJ5al024
	 tFWFJBCOorjrZwEJuQLVOwb2VMWQcampAYMT1zNhTBTU14SW362+joiuqij/n0xNGBTsp
	 GMuX7vzqC3NmmzItZBCoRMWhIXkC3O6dEF1OusW8mxD/D9cxOItkKs46iVBzJk0ufO+8s
	 fU1UZczB0nhEKVOaEWyF8DTZPUBUdlc7dwyWyAFn/b6ErM2lOSsyfUwLd208pVVMnGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtLm8mmd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQdPqems;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801A1606A33C
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801A1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtLm8mmd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQdPqems
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6uO72101045
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:32:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=; b=VtLm8mmd/yZXl8xW
	l+vIXQd1mQl/m7ziMc3VA8ZXv8IjzvOt0K3Dtzm1wltjxa9939AHYtwQJMIoc3ns
	xLbujzZdpSb7vFGfzzmB2DXjBypQKUu02aUEW9PiceeKbilvlG/xWE3TPUJpzxXr
	DrrS84npmm81LtNqiTWl4IJa3wk3Tq34BUgs7ABNY0Xd5MSloYsPIsfokkS0hZpy
	pgmnsecgG5UPv9Fq0XnPlDHWJVOcmdBMmONqBJi/OVrl1aI4gQ++0M3GTWUkPAiL
	WSV9dp4TMu/qMC/O47PgsmvvbKhdTB990a/TYwfJTzUpH3J9n3giqrpOtaKQJ6ce
	yoXRtA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4thrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:32:39 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so11006912eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139158; x=1796743958; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
        b=GQdPqemsd7pKu5lYcr0Pz/i+CdAYytj2FxvtXolTjmGZTU57gsB40m2pMnYrApzG0C
         XjTpyUxq7mz9mujKFg/MkitUzpy8HVdvurnjvN9jEZb+yzWVxlR0EYpLiZmHuS7MB012
         avA4wDthReY8ZI5sZdyqPBFh5EJL83eYx1qr+sMw1Jnlpx71CEu1WkbpfjBz24Ja34H0
         Rx1MvceOSgOrLXUpVkcaQsFtVCGCBwI8di6pM4KGvpelAdbtVoqKKwPZXdoFIwf9AIIb
         E7SmuXCdM4zneXPVf+CZO3S79NX28+Y35vSuziBv+/LzkYYrY96z39J2iZyNcbRUY7Yg
         839g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139158; x=1796743958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
        b=auNk29X+rAwu5QyTOhDR5tnJ5ttMQPBk1lEW0/2h4IHQ2LOULHzZkFmoYp5JqmJplO
         7SqTvvXatznLZRWwFkrQ0499ULkY2vwKPbiL4iZSO5P28clSGyliDtZjgVBm4Hhg78P7
         lVsFcz/1erRpWW26DGdPHGuvN1U2+nbpkhiyNAvm7jywdHkjo5sINgIQHSOJb2VRgT2H
         duS/YPEx7Syq91Q/ENqHKZge+HlIJrBwME115bOscTN5vV//Peq8LFCXA/tQ3cSJy2CN
         JQDKqV3LNJe5uW3aST61uYkiU3209wkarhO85R2iK2/+kccfCduKH75Mh9KZH4ypEecc
         Mqnw==
X-Forwarded-Encrypted: i=1; AL+hErFJ3vMhP37Ktgi7m5SSFXq9X1t64pKn1f5LXo0o0rmznI55qGzOk0/MxEMKzFhkcK1bSrmPiQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+KTSu6pSOl4+wBhnFUBEgI3J4oBxRO+4qF0KHz7/SmKE7Yuayn
	Mc3linCf3mF50dKlHcj2QdaYnbOWFQgGPoc52/WvgVD0jl8uDgtjXRgdjmTSTF+IXL7aw8i35pS
	UcfbTc0hZmlqTIhg5Hvg81PcgaTRABwgk22knKk6lO3sq8QBPl4W6hGnwtMkQPi13uw==
X-Gm-Gg: AZFdTZdBe0hezJ5N+24v3dsSJt9/B1JUwHJdoBHHzE+JqiT/KbHRnSSUcp5ALb/FlRW
	T/9kONfhDkK1YXKRYEoWKLDRdcT+hmVt1EBPI52nL04pksjkiJ3fZ64LgVGLBwYLNxmmuAiSv8s
	Swwl65jrdEu0EjfNOIPk/wEL/cz2TzkeOdt3SfK7iQzE4tqsKHL5rLguqzx4Z0dEgvKztWCbAo/
	Vtt7rIlDTxzo4+RMTYHSDW7uh9GpEuo5F99QlPqwjG4bOfMbxYRTd6YVD8skRg9uzmJ68GMuSEt
	iMiAJ80H2gCQZsfCTx7FjPPCNSWbhAS3/wcwGPKs4fO7JeQOH1hLgg3+CgjgXBqeszqFlG5aBJ+
	YHoHXYqivrTD42dTKpOrXUJd6gAn/sqFBxkROC/W12YCu5g+51i1oouLdzqEBIErF4ZJLW2UepQ
	qXyVmm
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr24609974eec.5.1796139158149;
        Tue, 01 Dec 2026 07:32:38 -0800 (PST)
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr24609921eec.5.1796139157305;
        Tue, 01 Dec 2026 07:32:37 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:36 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:36 +0530
Subject: [PATCH v5 06/21] arm64: dts: qcom: talos: Add GEM_NOC interconnect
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
Message-Id: <20261201-smmu_interconnect_addition-v5-6-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1106;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=HByyKfcaaRXBSAVBtt2SOKU60GUFkd8eClhCxo7H5eU=;
 b=gPA1BWGMZu/jYVVr2zFLmsMNj7d3OYmM27nXVf6RocvR2XN1MkTZ82ojtfTzyFDox3mft8pcq
 SA0gX9g9KdwAY+vzj18scRVpE6pVGerhvaaAUpyS+6HAFwle4+37DCo
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwKQTKTLIvAsG
 vDGTiR4ewkwOm0D9sC5bqg4axAHmzdVU6KrzCkUjGKVKOOOBkMe7rQ1dlMulxTjnqBSwUHgg0tu
 Y/7PAzEXCGWkoiGSUoRMcrb9TsgWUG3vBWJMaX3dRjS6m9IX7d8avlenYrPdKsYCg2FDbrZG3Hr
 NODYPz9lvLOsW5ZkAaLHo4pOoSEWjrxtQt7DGu6b4gygCoOj5RSoNmTszQIsr4+FXWncrB3W1QX
 Wlm8tvfIa3tdYi540NWiowQrWNdoH2V3ohvJ6XdSUsVnVYlleJFop5f2tAkmkXOYR7T6ctFdg4a
 8lCi4gGkQ3hIDxfUbWL2MYIoeMTNbWL/e0yfNlqYTVGOrT3Adecn9V9EKZOS74Z6g0QjRSxIAie
 32Zi3eXf9JYuyRIjb55FuCHiII0kNRrv3ln5yVDmhLFz2OYGTBU5PkmFFoW8LzyQIsKigkko6aI
 Oix8Z4d6nAGV6HRFkCA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee897 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=55tFDwK73Rs-p4iooc0A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3eOdqIFnFzvZ
 vssM3vbynD97QZ7wTOJwoQa4Fo8u2GytlbkOHs4d1MLWZnF6QW1jZGn2R6vh2UXvHqCpszOoBRa
 E20i+lt6uJzahwOT1dfEqnc0mEPDnRI=
X-Proofpoint-GUID: 5kRfDAvNvr3q5n1H91yMAf_lPP7aPhjR
X-Proofpoint-ORIG-GUID: 5kRfDAvNvr3q5n1H91yMAf_lPP7aPhjR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On Talos platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..f022a44ae5c8 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -2102,6 +2102,8 @@ adreno_smmu: iommu@50a0000 {
 				      "iface";
 			power-domains = <&gpucc CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		stm@6002000 {

-- 
2.34.1

