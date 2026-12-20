Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811208;
	b=nGgjgCs3bybUHzz8Jgc0RxVN6oBfp3k0ZDjA/ddkxo0Ar7QnIqeOekfHxUEEWYO6nwxv
	 w0LfmV/E/Fpm1++UETM8BvuU1bJZDyJsttuMo/3tru+qsB/cM5zJ3jfMwisRLN7DPIMcw
	 SnAexOImM8bnY7hY7LXN3C5uoOjf8THDdt4fV7uvCwwWuVQGpyT5PaapAFsuaTSgdd7uA
	 FM//bYyLdzYUWsRFoP8mHg3gS4RYH2tQICcGyHhpOTN6qSZn5vP8EAjiwdHZSm2b+dwOX
	 C5+J9yZMctqeCCzaLGoIyXNpcPaWQhnY+Z41hhv30HsU2tqQTzQk+HgOkG24eoWPJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=;
	b=xdT6Ks67/FcWZWKOkuVeajTwyazAuW3BlURZVKn16Rzs+dPp83Tk4ZWvra5wNqGw4psZ
	 ocWXyDQ/32GZwuOTbUjGkhTjJ5PuC8xZUKOnW1WPdQOuyroLN9iSwDGdd0lIrbVHu5LCj
	 K4pkSiveYraFDxWqvbyS0w564aD8bXh1tuGxczQ+TeRxs78qSQPKLijEpI4qYAkJmJ7Nv
	 E727go6HN9LLExjHhcWxuWpzT5kuzNNz5o0UxtxUkSlV0USXfCkou6VXN2sHTq2m9sUow
	 wZHGQ6GoEIjuNTksQIpDKYzkjIzHns4pobY5vD3JG1OENK7Qi6GfcH+YJVZ6LIL5Rvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqUk3Fbu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XA3/bGJE";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0358606A332
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 00:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0358606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqUk3Fbu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XA3/bGJE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKMR0dl2340916
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 00:00:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=; b=NqUk3Fbug9P2LYQl
	HbgbAMUwpqF7uV8eF7jqS3oEM0ZFGGRf/ni7n/yez+AyOovqb7MBWnAhbtpyA4o/
	u4/CAf+8ea6fhWzeFON+PKdWCC53jmUmQeCZSV6Fm/wCTN4BEc2lCJAQx38drin3
	mqkW3reBTLXDDm6XNlg6AjKKOC1sWxuYtC3aH0B9SInYbWAh6D/96ts2pRH5/htr
	WinjfGON866tMzKDUHi+rFWyH4vrq7MsWNOPOzeUpHvf9MjH33/W5lyphE1ZdwVM
	bwQuaY0Phuy/nkcXZYZTVA9BJh2gglUmaVDdZfpleQ9CK6mmh6CMHjhUIS8Ra/hF
	WqE/9Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgym3pv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 00:00:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so908151685a.2
        for <iommu@lists.linux.dev>; Sun, 20 Dec 2026 16:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797811200; x=1798416000; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=;
        b=XA3/bGJEp9siAmhEjf+fFT5s+bFWMoSw+wyJVogWrXbePDEhaYJY/j6fF5xfjj2k/0
         rQI7pT2mil7hk36hhyCaSCJ7wiFbrF/yLeCx85Yb8ajFK24KyhtUgtRD81ObXDqulaR6
         PZUNiLSoVNO+gV/76baR7ZewIg/RyXmvuNnk0YsEwnxF1urMR9vgty+lSybY12cT75Hs
         P73lVEWgVgv0/toM0L40vVt48MKDasygY5y9d31Z9b2nO2veWT7831MxXgy6tnNWcuDF
         u8f8qR7uKYTS7f2wQxJtTOFloF2rnqlZMMSmAKnc9wwaD8KusHzY0D9apcjqQKeB6Y/1
         fYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811200; x=1798416000;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=;
        b=IY+j5r9Kqp7Y2YbiPZzjuBgEpyeob+tba6uLHCBaHNC7MiaiVPI03wRrbym7i9qQO8
         /J15Dr/opth7f45AcWtl59LUgEpGFpPumjjM/98n0YbQyItVUzFiwd58Y/jWBVyx+gQk
         fi79cGqrRI7eqGfUl9DaU0F4uRkHw4Ixxr+RwCIcj1jN14r8OvLOP0o3H/6E153+aVsa
         bMc5x4i7xh92ylPM9PZd2+U0bfKkZ+EFhncQHwO30UI3ELfOnQAJXMYeZstYB16yvgFA
         mfV4NMqNdjY7c/dGm00w5k3GB+5gjO/B4pLogWgo/ggDikqJbuf4qYL7ql/864VfOa1B
         aORw==
X-Gm-Message-State: AB4q+uF5pT+9nfOP63z4lu/JAX22APoCNKTYOeECHqzd32Y9MQ4hhGbq
	xXRhEdFqcrvTXsqzkV9V3mYzLEztuh8yLj0+7Rz7n8UCx3hbVg11v0DLxx+FIM2lPas12qwLvoA
	Pft+W0g7JWSwR1MCllFmiZ+UD4csTgQnkbKAwsNN0IISFGP8ZIH6K1apGTQ==
X-Gm-Gg: AZFdTZccaXozqB1JmRbJf8vepngusNwbdxfgJRvg5myKnVbVH2482k+dbud0C9XTOeo
	BkXrue6pbwyceq5eddOvmaVeD/pIMtfa9eeFHYI50CYCRjkXQ20Ad9MGau5xjGUo11bPInrK8Mw
	+QTKAJtxlkrqmfipK6vZOilO2Af0ahoTSM66+4KPSiOV5jzgTYMzf7VToBFzo+UA+lyxPRv2+IG
	/kx6YXMiONKf/WnzttqLt5ym380/ruFbkVb+XOWTPkEduQOvCXP9scrvB/nDCQ7/pZmByLrPoVL
	g5ExvUcikf2b7JbOO+zRDOssv1N6gg1L3a1BWmcZU/NFB6g3TS+517zZOtEp5+jYuZpUKsaQImR
	+hj83KJiMy/vYGy9iV95R1AuTF43SmXJxTgxfjbUO6IItkBQkKvbq6Sc9th1HyJfR6vewYaGYw6
	mX1JYOL040Tp3ZEiDv8PMsJr8s3IZyOn4LiMWGD8cxdDtGU0gr/p+3nItxs3WWWKl6BP0PvYuH
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr1093596585a.35.1797811200066;
        Sun, 20 Dec 2026 16:00:00 -0800 (PST)
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr1093594385a.35.1797811199579;
        Sun, 20 Dec 2026 15:59:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5b27sm1133675e87.35.2026.12.20.15.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:59:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
Subject: [PATCH v2 18/18] ARM: dts: qcom: msm8974: add the IOMMUs
Date: Mon, 21 Dec 2026 01:59:56 +0200
Message-ID: <20261219-msm8974-iommu-upstream-v2-18-12882002dc07@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RS26wH/cTtet5PWraTdbTnOFnS0yNR6n13kYbT+TtiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKGu/mx5bHU7TMylMZ/unEqwbsYsngrTvgs2j2
 fYlH0zFsFaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayhrvwAKCRCLPIo+Aiko
 1eRAB/sFcs7LTYK5/9b2HdGBe1/JBNzGrdsCVMdkJ/SuJe8Nbv8AXhH5s4koDkVBkVmddOWBiSP
 riFePA6Cc+YjDT55vuG4+VEfCeSy3EFsU7z0nKI0NbCaiLnB8ymhST0A6+3WBLdlxswycsot6au
 9XRNkCyOE+sJ2iHTxEnHgJ9Hgfvy3PYiHfdQwtj8IglKZya3nxyVcUyspAANMTtqM0MjsKR8Mfa
 0bJrNt68WjY7Ox0pvOdaraJAxs/jnSHPab/yP9/x7EzRhf6YWNOlLJhXObJZww4KOg8LFx6Ga5H
 RMsWa0YC713LNdjv77NKnziipAP+vkTXtbXRvgCgTMi3cYfK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA2OCBTYWx0ZWRfX5MmP3Fhjh/v4
 EDfp1Ah6Vx8uHiJ3m09VVPRtISvhwi11F5mEtu/mszaf/EDyCPlfr04WIqBMUeIB5SpxJkovINi
 sDPugXhq0qS+/ClqLVXM0DT6zAjlw9Q=
X-Proofpoint-GUID: C7tThih75jJSLu1AGpnNL7EwRfdDJsbY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA2OCBTYWx0ZWRfX0hObg8a5Haz4
 714TnPYSU5KpBBNVP8273uonz0yVGjIFg03+NfnWuGqF8t/0E0K3v9DpB+OkJryYaesx74s3hOr
 F8ZKgQLMI3VG1XXHtU4jicA+/Py0bV+xYYg7kdlRtBMr0XdGB6Af9HjdKvo2VVxmdnpkk0I6ma5
 dlzPZ+UKtKD2nplLAi+x8nKAYs6d+LgDDUVxvWTg9zLPg+5A/tkN3vo3vIQjHG82AOPoIOJlEfT
 PQ040svyJYXtR+cQjUD7Zy8pBH4q2SnfYCx09UVMwxyAx3KdoirdmOuWgwVmQqrp+m0mXtps6JB
 ++VaMpau19rCUUXpsH+yCFtktEFb2o7fz/kFjS/qLouSq3fRkpvaeYG9c98ZPQ6ybP27aDFzfLF
 hMY6qcR3NfGUrxdaNhcce1JXGyj/QtkEtqucCxtdsF/vTZmSMo1TM4Aei2Dx0R1P3vAtyUkkGzU
 00b5J6HMdlBYGWs/TBg==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b286c00 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=5oyyMpkzxQLgYe2Amf8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: C7tThih75jJSLu1AGpnNL7EwRfdDJsbY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200068

Since the switch to DRM_GPUVM the drm/msm driver can't work without the=0D
IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).=0D
=0D
Describe the IOMMU instances and point the GPU and the MDP at theirs.=0D
The display and Venus IOMMUs are TZ-secured and follow the MSM8916=0D
qcom_iommu convention: ranges points at the context bank array=0D
(base + 0x8000) so that context node offsets equal the context bank=0D
indices. The GPU SMMU is OS-managed and is described as an arm-smmu=0D
instance.=0D
=0D
Tested-by: Micha=C5=82 Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola=
 Moto X 2014 (MSM8974PRO-AC)=0D
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>=0D
---=0D
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 ++++++++++++++++++++++++++++=
+++-=0D
 1 file changed, 73 insertions(+), 1 deletion(-)=0D
=0D
diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/q=
com/qcom-msm8974.dtsi=0D
index e405cf754c57..6b50782b22d6 100644=0D
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi=0D
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi=0D
@@ -1969,6 +1969,8 @@ mdp: display-controller@fd900000 {=0D
 				interconnects =3D <&mmssnoc MNOC_MAS_MDP_PORT0 &bimc BIMC_SLV_EBI_CH0>=
;=0D
 				interconnect-names =3D "mdp0-mem";=0D
 =0D
+				iommus =3D <&mdp_iommu 0>;=0D
+=0D
 				ports {=0D
 					#address-cells =3D <1>;=0D
 					#size-cells =3D <0>;=0D
@@ -2136,6 +2138,28 @@ mdss_dsi1_phy: phy@fd923000 {=0D
 			};=0D
 		};=0D
 =0D
+		mdp_iommu: iommu@fd928000 {=0D
+			compatible =3D "qcom,msm8974-mdp-iommu";=0D
+			reg =3D <0xfd928000 0x2600>;=0D
+			#address-cells =3D <1>;=0D
+			#size-cells =3D <1>;=0D
+			#iommu-cells =3D <1>;=0D
+			ranges =3D <0 0xfd930000 0x1000>;=0D
+=0D
+			clocks =3D <&mmcc MDSS_AHB_CLK>,=0D
+				 <&mmcc MDSS_AXI_CLK>;=0D
+			clock-names =3D "iface", "bus";=0D
+			power-domains =3D <&mmcc MDSS_GDSC>;=0D
+			qcom,iommu-secure-id =3D <1>;=0D
+=0D
+			/* MDP_0 */=0D
+			iommu-ctx@0 {=0D
+				compatible =3D "qcom,msm-iommu-v1-ns";=0D
+				reg =3D <0x0 0x1000>;=0D
+				interrupts =3D <GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;=0D
+			};=0D
+		};=0D
+=0D
 		cci: cci@fda0c000 {=0D
 			compatible =3D "qcom,msm8974-cci";=0D
 			#address-cells =3D <1>;=0D
@@ -2191,7 +2215,7 @@ gpu: gpu@fdb00000 {=0D
 					<&ocmemnoc OCMEM_VNOC_MAS_GFX3D &ocmemnoc OCMEM_SLV_OCMEM>;=0D
 			interconnect-names =3D "gfx-mem", "ocmem";=0D
 =0D
-			// iommus =3D <&gpu_iommu 0>;=0D
+			iommus =3D <&gpu_iommu 0>;=0D
 =0D
 			status =3D "disabled";=0D
 =0D
@@ -2212,6 +2236,54 @@ opp-27000000 {=0D
 			};=0D
 		};=0D
 =0D
+		gpu_iommu: iommu@fdb10000 {=0D
+			compatible =3D "qcom,msm8974-gpu-smmu", "arm,smmu-v1";=0D
+			reg =3D <0xfdb10000 0x10000>;=0D
+			#iommu-cells =3D <1>;=0D
+			#global-interrupts =3D <2>;=0D
+			/* context faults are signalled on context interrupt 1 only */=0D
+			interrupts =3D <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,=0D
+				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,=0D
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,=0D
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;=0D
+=0D
+			clocks =3D <&mmcc OXILICX_AHB_CLK>,=0D
+				 <&mmcc OXILICX_AXI_CLK>,=0D
+				 <&mmcc OXILI_GFX3D_CLK>;=0D
+			clock-names =3D "iface", "bus", "tbu";=0D
+			power-domains =3D <&mmcc OXILICX_GDSC>;=0D
+		};=0D
+=0D
+		venus_iommu: iommu@fdc84000 {=0D
+			compatible =3D "qcom,msm8974-venus-iommu";=0D
+			reg =3D <0xfdc84000 0x2600>;=0D
+			#address-cells =3D <1>;=0D
+			#size-cells =3D <1>;=0D
+			#iommu-cells =3D <1>;=0D
+			ranges =3D <0 0xfdc8c000 0x3000>;=0D
+=0D
+			clocks =3D <&mmcc VENUS0_AHB_CLK>,=0D
+				 <&mmcc VENUS0_AXI_CLK>,=0D
+				 <&mmcc VENUS0_VCODEC0_CLK>;=0D
+			clock-names =3D "iface", "bus", "tbu";=0D
+			power-domains =3D <&mmcc VENUS0_GDSC>;=0D
+			qcom,iommu-secure-id =3D <0>;=0D
+=0D
+			/* VENUS_NS */=0D
+			iommu-ctx@0 {=0D
+				compatible =3D "qcom,msm-iommu-v1-ns";=0D
+				reg =3D <0x0 0x1000>;=0D
+				interrupts =3D <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;=0D
+			};=0D
+=0D
+			/* VENUS_FW */=0D
+			iommu-ctx@2000 {=0D
+				compatible =3D "qcom,msm-iommu-v1-sec";=0D
+				reg =3D <0x2000 0x1000>;=0D
+				interrupts =3D <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;=0D
+			};=0D
+		};=0D
+=0D
 		sram@fdd00000 {=0D
 			compatible =3D "qcom,msm8974-ocmem";=0D
 			reg =3D <0xfdd00000 0x2000>,=0D
=0D
-- =0D
2.47.3=0D
=0D
