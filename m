Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360317;
	b=DhptgwyyDnfNKwL141NSSFszilr4+/EjNPuKTF/oMM1hpyi1z3udkrB6hj5gzOOauGN8
	 uF+Xx91uLa8Gad4PeKKnmzoYlijHFgxoEAdm0Nc1oqatFffg9YbN4XRD/VUfW9h0uINJQ
	 zp5IOFUcaGg9w5L4kwZr3FDzs5fQ7FNEmBEVxqURSQyLmWs/fTbBNUitpVQqpdg7qYg1+
	 qBic8JbZdUYg7Y147TYnHlYoMyzPjRedJgw2Li1U+J71RMngBph1jFP76OJjYbtjaliLb
	 KdI3WUv4Lri5+uEOMSFrm4mVxG6OG3Acry18IgodjZzEsfGif9Sv4JjavKdFSMjs4ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
	b=KqndvDJukVY+5xfkEpkkcuspRHfCpbnLsv0hYo0DqI1EZQ/hs/qkFhIkH70R8vqdsn9t
	 l3bqBWLb02eAStWl/PvASWgydcgfo05JDc5XJxUzkyu/VUh281SubIVPlqHQqdb78LeuS
	 A58L+f6sfEYT56es35gC2M8Owa+jGMKqJ8H8b3sVknilYC/wHr1CMF6UjE1E4IevgNWZx
	 NjzdU9A1tpsuEleKuhwmKOgGMVfQkSUFH04yu/xybMfIrJCRVNaXohPaQli+9IWZxhihH
	 qagafId94U1njSF1+Cksj7eh9B0KueEdL3RjjBwZnRxyexFv0hrZ7k/erLoIZwITSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utj1iJO5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WAA/E0HV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95554606A31A
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95554606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utj1iJO5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WAA/E0HV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7uoHK571565
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=; b=Utj1iJO5JWqzBzdq
	1ZlgBDb9NzdQoG9EqdLzdzWFISop1uKZbbVg+fMh481ttp+DD4Z0dFFC1iU/l0Jn
	2kkEpIzqd7xvoN5AUtvj8jxuMuEeVKbdDMsSTpF94ZhTx0mxSNE/IRQZPyhe0oFW
	gaby9JNr2YRdLmB/G1wuccqdiZPwptnen71EB/WnIX8B3x9FbxB1PCCkbh2HB+y1
	ln3BZBeAkzNXIc6jI042gOGdSH1F/LPHpASnZWK4mAldx3qfX/tkVxXVXfgXaydM
	dkFfJjoOcfnNXlPtWZDBv1ClYxeyrXfI29tY0KQxyT0ABjq4oHV1g3xRK9iB5AAa
	dzyD5w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6a88k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso984966985a.1
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 00:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360315; x=1798965115; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
        b=WAA/E0HV4d7PhsQyhMLBZwLfL/UTAqA8Wv9yiEsnAvVJtI+f1qVRoPWvgFr24f+h0I
         qWAabNpO/owrVXXzpV3Gtm947of7DDSLua0wLxwz7gFQM7SRXsx8VBb5lvSPuYOpHhIh
         jzCd6aUwRVne3RPLDKpbG9tWpRz2v5JK61MCaCQKPIHbbiTJBDEGmXT5Z4nSTD/shpwE
         ZGJCDc6aFBfEo1USdr8GYeLZID/8atBvCfRqNoUf5p/30xWcEitxZZqcblJ5wbkayIoI
         lyO17UG9deXVoigL6A4OorlqMicxuZpKpYjRrUkbtGpaqVeZl7gvaRIsEsw7aZPt8pDz
         t08w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360315; x=1798965115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
        b=N7gdwA0jXNhEogJtNeOJgqzpK+Jex+IRefiZEc66hZ4pynhqbfuGBZ5YDIYISw+cKw
         auAEMBma0/rQlyxbvJZ4VIFZ1aAUy7LZmnGS3PtZ+THluhQvuD1gQT73+BAubiFOcoeV
         q0lB5dJ445X/92bN2OmXfHNnX4JPRlnT3NYHLB/Ui3virk4Kr1z5zTXDhr1spztWRLmG
         4rI91kIsCtEjmwoRSn/3A8gRvD15yifGRmZ2LbDMnca88+a4tQXDQsvgcM7Hv/LY5qMX
         FQHRaalCdAeDuKb0E/NXDr6zt4mzLOWglg0Ra6MyXCp0XSfosvYVs7AujQ7pxvDVU40G
         8qxg==
X-Forwarded-Encrypted: i=1; AL+hErHlIn8aW5d9ivw4mRl6BrSoESAYWUpKIyVX9W/OYF8oS7Fh8/34wsSwnLyOx83K0Gs4c4hfLA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHw4y72OeMjXahygV13pNHAnhGUWihHuFD8oRG0BZKRtF3ItO6J
	iw2E+OhVwXhabxndxKJAYlFMma1BK1d3rwNthDjsf6Jjbs24vMAXiSsgP0UsARA2XRgU03nIpxt
	/FWTzxpxJaugdjiEyujzW6ItIdFF1aWC6Z3MSzC8NG+fBI7x8uNcs65ZPcg==
X-Gm-Gg: AZFdTZdRJxYNb3fUTQS/foc0qWVYp7L0vr/QbPgAkjmZpbqTgR2Yz85jrgqSXtcDwkU
	dU7buKatUO4rY97fg/J0M1U7ap7gxBnG0zHAJFZJn7bdlqxA8KLcmUXYQ0vmtKBnhWbaMTWzih2
	89MZrl+liiXZokkL7wpBfk996lO5EPo8e1aJU8on4j5bCstrjA2R6lyPRH9xNPTNFnl2pZXfhJi
	D3ZZvlb26kx38odE0gln6tR8X+QLRI47xIh+McisL7UQRZNDuflN9xKvROXc7TMLeCZTqEArPwG
	wdI33UgxJ5G2yikVVHvIr5jlvHKyxLXQxkzam5sz2XbZMUYc4yuf7YqewvsHKVLT86j1pay85IS
	fgNkJmd7hWFmOYu6nYDO1Tn6ICMLF+c0bEfVADYLbPGDZ1Ei0Zq6Wvg0Q7o4yfSSZMurkKHLzm1
	cENtMuzYRDEJrWHJJUXMdhpJijRUv8GjDgv87QBgBL6rHIMcIZyGb6nxyN2Jd43446ErS94FQY
X-Received: by 2002:a05:620a:c41:b0:949:b99e:1d6f with SMTP id af79cd13be357-9559b2d28a7mr3014917785a.0.1798360315039;
        Sun, 27 Dec 2026 00:31:55 -0800 (PST)
X-Received: by 2002:a05:620a:c41:b0:949:b99e:1d6f with SMTP id af79cd13be357-9559b2d28a7mr3014915985a.0.1798360314586;
        Sun, 27 Dec 2026 00:31:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:22 +0200
Subject: [PATCH v3 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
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
Message-Id: <20261227-sdm845-slpi-v3-4-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3026;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dz/EVjN0UIQNbHu6kbJ3GeWtMRWd7yXjT3ytbPMwE+s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzfYMER639FU5jpdJOmSMrquzcC2NvJfnsOz
 9otMXESVeOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3wAKCRCLPIo+Aiko
 1Wn+CACuUcbpKJA1SIOzfg6JOkw/0NQJz+JjaPlZOnZtkAhvxAKf2930idorpbXhqUjkqwt97aT
 lJpxQeSGmfbEFPttQig7/rb5ztS37z9Ktredie4itTI7C7nLczkC9PJPtgalxLZn7lguwC5OCId
 2LPNgkhEmv21H/sO61IJN1bKH4af/R1qtHZ8LKynmg3Id9l76ESYy9f+LofopuUS4Lek/etxRSh
 2gab3L+xXtHUSE3iIX3/DGQwmYA5CWtNgPh+51GCOlS3ThKPRwld79KQ2jNea01TRPr09mLgBBx
 h6BCeGygJ/Ouz/9EmxPOiAxpZ1J6Nf4KQBfbaK4dU68wpOud
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: eN4HXaPUxAlIWoPAaUiPtB_CZLm1zxX8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX2sEo5LEXu6Xg
 MB+G4jbwR9NOd0/BbDImkx3IRslLWv8o4LHNtWslW0Qv4VvO5x0ZAV/NmQkWmt4rXUl+LRCdUeH
 /7LdOv7Sn5QzbEG80/8L0JKrXCxNoAc=
X-Proofpoint-GUID: eN4HXaPUxAlIWoPAaUiPtB_CZLm1zxX8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX1Xnwkq8Kj2IO
 KLurMQA/Xw1Tub7syBa1YFcTBwkcrepSEaKbVhPadTDdUFwFnxuR9R5EUJq3Qib04uUlht5Gr3P
 +IT449VIEcx3nwuOOYqdJ0j+LGyRLI51S6EB2L2RlhfRe3bzcaxrkovqRcwMqVcQOlmUeRSvHS7
 N3Ir4EEtK/EeUwnTJv91TboU/+x1fXet1S5QbWtjpaEQftbkxnmkdnFdd0STmgZQaT0LN0/i9IG
 ihYcf0VCVWWzqW8oKFYlZB1js/l8CnvZDGVDfa3oRBCxVu2i3SaEd32R5A1Qh1++RraMaZN9dpd
 V1XCdYfD2i8lKxkuQ5gLV8bq2naIpLHGBiOudw5o6Gz//xHYmBofPC+7cDpC4GQ33v56thL6K/5
 PBoEAU7jLCytJsbuoCy5uTTHXxr2HqAjddyvo7jqAMlMuBzFFDSMIZaU/vy0aIbp7QOuo9959ZC
 vLY3wUFZMk24W3nWQbg==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b30ccfb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=sO6z74UmM8PaZcTTbYUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270033

The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
which runs the sensors stack. Add its remoteproc node together with the
GLINK edge and fastrpc compute banks on streams 0x5a1-0x5a3, using the
SMP2P edge already present.

The address and the coherent compute banks follow the downstream
SC8180X and SM8150 DTs, which place the SLPI at 0x5c00000 and mark its
fastrpc sessions dma-coherent. qcom,non-secure-domain matches the other
SLPI fastrpc nodes: without it the driver only registers the secure
device, which the sensors daemon doesn't use.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 68 +++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a7485b62fe3d..536309f11fbb 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2525,6 +2525,74 @@ glink-edge {
 			};
 		};
 
+		remoteproc_slpi: remoteproc@5c00000 {
+			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
+			reg = <0x0 0x05c00000 0x0 0x4040>;
+
+			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC8180X_LCX>,
+					<&rpmhpd SC8180X_LMX>;
+			power-domain-names = "lcx",
+					     "lmx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&slpi_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 170 IRQ_TYPE_EDGE_RISING>;
+				label = "dsps";
+				qcom,remote-pid = <3>;
+				mboxes = <&apss_shared 24>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "sdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x5a1 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x5a2 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x5a3 0x0>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		remoteproc_cdsp: remoteproc@8300000 {
 			compatible = "qcom,sc8180x-cdsp-pas";
 			reg = <0x0 0x08300000 0x0 0x4040>;

-- 
2.47.3

