Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536746;
	b=J1MfJtrnHa60aZuvyiLZwluhDP4ay9L0HvVXqJOLmScFWIyMWkT57grjU8JY1NU7RgK0
	 Oq1wUxqJjgBj5fzNqSbj6bu2yvSMIKGTIP1VX7NqPmdEInrg9FfGTN41ceCwXUm3tmG3d
	 5veVq2pjAdyazNCVwyua1kGx9F/8cm1ae/pwJLnts8fJz7yVfxU1kUbvnxz6RtpaS5jiK
	 S5r63UXxKyL4KsKLnZhwfUD21Gr4ihJEqRwWPuj+6BrFMD7NxO43yLzoZ5aTL4BCqXvSo
	 5GVJ+r4l3Uv9l+D4FcFu7vvjPDniBSg5cQAGCiBlx32CQFBnsPn+efyXB5ta/8eCmNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
	b=ZUkIBvcdW9Ekd627n0siiZ0JEb+13KSj9jwgnpdiAen1p7bbTWd49J73qBqV0Q9ES7es
	 mXvhmF3J6ySlaxiUtr+sAFwjdWU+p2kDsFJRH/q6jywHUtz+b2WkN5L1bgVBFZtEfbDXk
	 xlmUFHn6R7i9inaK0Ipy19zPBCyXMbPA2Y57HLDF6KPk+abQnhKt0xfUYZTLnVEsd8l72
	 zOm4wNNta4v51NFXwCvN7vtPJA5WelQ6zSSHZBhdcRrIbt3yAJ9lzAu3EddQFzlTqjBJb
	 Kab0b44fJQMMLs2IM/jz50AxsNntvF0E1E2QpeuKDCL83C5JmTg3DdqK8BfPE8eiV0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGBKk4eI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRlHErqK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D83C606A338
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D83C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGBKk4eI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRlHErqK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJaOmA1574468
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=; b=ZGBKk4eIixmCU7Av
	HPPOSuWPIQn/MidgBX9xoC3VtyZAWjqjp2jsFrV9DgRdtUD555SesBY72wO/i6vy
	lCA/ffMLpeOpcA+tyVAIzobq74cq0KR43luZYkaIqhZKKITq/K0ezl42X1WmQeKY
	DKtM4voibxF4Denw+xrq37ytZX/lrr+t0cvhhCw10KVC43KcvOt3ezPafyC8OEjI
	Cc4uOEn/rRrg2wsNaEiF0p9MAjAQ+S246Q+G2VIzCxo442PnVFxBJ+RY6q36iYo+
	iyn5jPGeS5Y57ObzarNxeWfaXvLK2ku8BbSOrWz6YXCwJwXVX8HiURY61LytL56V
	b3dEeg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310krc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94d50bd21f9so240835085a.1
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 11:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536743; x=1798141543; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
        b=jRlHErqKMQ9sh89rulkmdcvQ570iAFl6onCE+9YHvW3Ky2xy+x6FQDtl38CWV+EhQb
         DlzOujeGDXt8CXmVzYMpb5cF8YJuyAdqP/IVg07tiwh/+xQ7b9SpOFE6OYCg17FnZdeM
         8FMaRfitDmKoEJ7Q/9/mOID9Dh/3zP8j7uOTS71drryKBk7WPEFxh1E8O+PqOb5kPBYv
         nYzYCyAoIayN1Ebiv/ysGyrRCAbmB3Ggq7ij4W9crzO3uyLLoWkzgtoLvbEpAV+wRyVl
         lNwthTmFS98ovxCyIVFA/+wRAaJVQdHtgj+ymvvStrGsqoTJsixPksh0X5sURjFk44J0
         lk1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536743; x=1798141543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
        b=wyla5zU+iEWULTbSj0qIlECHoH+trVbRzjiRZPQUHexQj0iIfVhGPPMKavjmf55Mlq
         ym9TBeCcT4y7/JjvaXkEwfPwubrGY6mqw1oWZix7X/NgkJMQmipvamcoQ7XvLTUWgfHe
         ZOaAFWawF6SAJJSVZ2A0yXhdSKC06Z2IUtNfR03vCSb9o6GTPcHgqhMFkqrKbH9V3bcT
         cf5TzCrZp9HquPV+2qMexxaG+BZ4CW96RDiBdATksUoitJ7odBUDi7OVMkSxP38216xQ
         tEh6MsoGsJSAE45ddqdrS/yar5bCojpGgcyGWVcN+Pnhmupm0dpZ+708nvvEQi5+e1Ta
         rMng==
X-Forwarded-Encrypted: i=1; AL+hErHNG+9T5/hFSByJ8LqT8ZDqi5u03sxh9HSNvCYlFjigjgRgqTWxquiAnpJr2Rx+7u9/DODPkw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHonPEwxruIeFANMAG+CF5+0keIlDL2rvJa22EtokzChswZkiQL
	mSfi8CscCxi3T/QlFqmq2rzbRx+1XgYZ8Q1C39qv+rmqUbVxZjfGPpOIVYA+bnN8P7tNFufMQ78
	GhNNlComNfWps/CQDlM0/zHW3ciNsua4MnPFaQe+kQ8aUMwklHNZMmvBqRg==
X-Gm-Gg: AZFdTZcm6tAcPr/3t1RwEbM3HojM20bIwoFJhWkz1OWVZJvVSeSIzhfKxLyODo6FMTo
	7JBilhpdda1vXIqblFUUyrHizMjjtU6Q+6QonqQiafqBEyFP5Ej8g8DHLitITidjPVPwhLIu8Kz
	Zucbw8xAoHI83HGEr1Fb/VyO7m5w3e8MRmG4nshjkmHqbzr/Q08LViRe6+OGhYbKoG7+k7CZ/hT
	x7x4oyviPKMpwbeL6fMCfUZTURd4Q9cR+m7uL86Nzm1zzyN0wJvRcaaq12hY3Tbvutr9PNWH5KZ
	roExFRpEdQ+CYu2E5FeTfBfXLa/bm6fLwOJCdwGwMfkr2V3jh4NzBX8xW9WIQ9IDFWXegX4CFxX
	qIagZSntNgOU6d0iTx1D37ZNSAOAesGkLxi8umz1uy2hMd4j31wvlIsAXltHc8YIRcWsVDf/B8d
	Qe58KQsZnKZkklBBUs+o+fo2eTVw21V9L5IIgJIl/bY21OWANgjeB7tfgZ+e4apDW0MQAEROLs
X-Received: by 2002:a05:620a:a88d:20b0:93f:365b:42bc with SMTP id af79cd13be357-94f125d1caemr378414285a.52.1797536743386;
        Thu, 17 Dec 2026 11:45:43 -0800 (PST)
X-Received: by 2002:a05:620a:a88d:20b0:93f:365b:42bc with SMTP id af79cd13be357-94f125d1caemr378409385a.52.1797536742890;
        Thu, 17 Dec 2026 11:45:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:30 +0200
Subject: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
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
Message-Id: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2460;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dcVZ1dxFnHeREUHTdDMi9qwpf5NPTonHHTh5uSai3k4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvenqg21FV2mtETgrYkCe4MRmu4lFTMS/gLJ
 wye1ob3TSWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73gAKCRCLPIo+Aiko
 1bc4CACBZkREWAlP9h4Y8cbiQ/4O1bSbFXK8nc/W7rPiuOnI4SEJrJV4qQuP7g00h2oNTOy42hD
 E/sR1TANxR+9PaioIaJd4sYmEatLZnk/2yGwVlY0pSRjgCaihoudNw+jyMmxx27lSQFC2X4IYtt
 CdQpPT7XwT7ZPnIGXrQuykUUDvgLw/k6vvH//3hDyg8tlSfm6jNUtUwBcDgTInxRIZwg2z2iOYM
 PD1P9hsuRxKPA8x9Q5f3YQ77Ssu25ewtJPIzxGKgz27dvLkw65P5cipkNSEGO3auGwZhMl5WG02
 9ff+Pgxap/Pr2BGqd5SsjiHIy8V7ktsLdXkdYJDm8yibX/rY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXxVR92wX6NP6G
 /SXAYJ9DgE1TL7fA/asjRxJh7g6dzXlhKe+Yvh8Y/HYrC23OVuo47D/v0NrgvOwFWezUijpd+bt
 GAvsZ93hOxk+NM5swDUls6Z3ejDZ91Y=
X-Proofpoint-GUID: S__jShTIo9u6MzvX1IxwB-5pS1nN-Kx5
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b243be8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=JfUZoNbBAleZG-fsya8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX3QKt2BB3lvrb
 +BFSIoMoEBVJD1/4VPc8g/HfD1sPhvz4/xAuL0EjqzPCjyURFXFFQSqvatGrSEbzC1E97ci6z92
 iEEe4eySP/1ahGauatmlGY+xwmOVQmCfptSW/8sXkAUnjaI0lffPNm3AQFkh4ZtJDQkcMzSi/rT
 RD0Fa8dYnhax1gohvt8vKNL6s75Jdi9IBzYRTIspDATExt+qj84gI3oB6mkQ+3SCaUYZwULA6zc
 PAXE3Ff7/wvZS+6TRipUQLurxW8U9kB5X8xtXsJ4nf2L0BxrXXMlErf0kLdmDudxtWh/nYkP+oF
 hpdcpHLOQvt3z662wRFEidTDRSe/2Z6Y0tcnPLnHeGEy0qdnKVoEO3mM1C6ZmdEUl7Lncl3jcZf
 EVvFLW5ajIcEgljzVMmG+9zeIsV8MTpBJR4LVLF9osSJsFx9ncQ1nv0shRHIaZKYSA8L42AD9sq
 nWg5n424K2J1uASfsxA==
X-Proofpoint-ORIG-GUID: S__jShTIo9u6MzvX1IxwB-5pS1nN-Kx5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

The fastrpc driver uses the reserved pool only for session 0, so drop
it together with the VMIDs it was shared with, instead of handing 16 MiB
to the remote VMs for nothing.

This depends on the SMMU driver offsetting the SLPI stream IOVAs.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
SDM845 and SM8150"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index c69fe753fabe..564211174bfd 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -898,14 +898,6 @@ mdata_mem: mpss-metadata {
 			size = <0 0x4000>;
 			no-map;
 		};
-
-		fastrpc_mem: fastrpc {
-			compatible = "shared-dma-pool";
-			alloc-ranges = <0x0 0x00000000 0x0 0xffffffff>;
-			alignment = <0x0 0x400000>;
-			size = <0x0 0x1000000>;
-			reusable;
-		};
 	};
 
 	adsp_pas: remoteproc-adsp {
@@ -3519,15 +3511,25 @@ fastrpc {
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "sdsp";
 					qcom,non-secure-domain;
-					qcom,vmids = <QCOM_SCM_VMID_HLOS QCOM_SCM_VMID_MSS_MSA
-						      QCOM_SCM_VMID_SSC_Q6 QCOM_SCM_VMID_ADSP_Q6>;
-					memory-region = <&fastrpc_mem>;
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3

