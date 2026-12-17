Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536751;
	b=3NTbLhpmKcrII9kwAtTi5JlAW94RvNxH7SXfj8zuXdq4bLSya5XzOqptai6YxJbhQqHW
	 9KspLqmPcOIqfoSzsxEok3AYp56yX+zys1pbrgaYrdWp+ftdw6OrTYqQ8E2HE6BXQin2h
	 MhSJKdCKm46epA8FQy7zXfeNQmw909K8FzuimG87rlGZ/wf6oSAigKl1hlbKZsp4c6qXW
	 AwUAoEyVfQVgYbjF2JPhE0Rw+MiRL1QMyHOoA1IZXSPTscptL6Q8Q+N9IewgDkR2c6LKq
	 Yyl4e16bFXfditJJBQ0bDpx+qbwGIjKQjxfvr0dPGulzH4r4DtMsfeGY2zXUfwdg6jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
	b=mLq0o4lypOJuwjS2Ok0kLkE3ipJCqui6C0FOjXFNFWcVGk3g/x1cwcW9stxkjTwQkXj4
	 FgzTN+BIYS3+l2KOCO2UpyA20rC5N9UzoWsraM1xWc9uyHV8wZZ13S+WDhewHjqrqt2AO
	 5iQhPIGMg58k39Xjj9AvmQp2a5/60l/VNJklyaiI0GdQV2Gbj/VrMp6OZ30orS5cgmitM
	 VtCdHW9icYUGkfnjvbvieoileW3JvIHNRXcQvjB8cSlJixYjl3S7seI+Hs6aAaX5iNsyL
	 t3W2iLOL9hGo+x6a9cwFxcH96xBJq2PCdNh2MDsWydjG2MNRnfnGDFoXr7RIpATsE1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XG8IzPU9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CUnbEMp3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC4A606A32F
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC4A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XG8IzPU9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CUnbEMp3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJbD1C392419
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=; b=XG8IzPU9ev5DQfCt
	iD/OrGC9ePSTeGopC7irIX+WNx80qsDuX639cEFNeV0B18WFYphBAQl586pPKFkw
	icXQWKO8U27rtiHti3NPidvFIDrfFxpXprGq8IeVUNfZG8B8u4ECmBSJ6ovEIk3a
	IJvIpvmydMS++2jYhJDPsOH2oAAk6Au1a8S2hT0bzU+RSrdTlk4hRW6o0SBp5M/o
	Pw5ppPShZ/q8YDVaIeFwUMw4/8w+UCbm4RZZDiTmp0NY8C3CjSkLXG+KxqMtLNMc
	LfjCnVedrQXyq1xN6Oy3inHBMmzPcqTjazv6W164Refb5ZgekF/aZYCjwohC4Ncc
	ZihGWQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgkwc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e82c0d587so183771685a.3
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 11:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536749; x=1798141549; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
        b=CUnbEMp3C2/sqlebOZgUU0TXqfuuokOkCteqgDG9oZL8SFxeUTOflDapWHUXXVtuVy
         oQJi1QRO4d1Q8v3ClYG81shxATE4B8thEAvJ0IeEOOxC9N6nY/ZaNIwvOnLLFUqhLsPR
         imPv/qWDyClYAEKwK3prQhc9lFP5Qok3BdH0eUt28IaZaH3rUFE5e/EvHXcTYUsnmFAb
         iIRhGgITzxksoWsMMPQM45TP0z170vAPw6rx3/+xjOLl73zlykzUTh2UNpfTfw5MLbWm
         HPJW1UgDYDo6W3jXocTOZuFpe1/XkV4+8h5zn9IyZ2tPo90S/uSMrg+N5Rq07Uys5/41
         BLtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536749; x=1798141549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
        b=qQ5gx4z6X2V0Pr24jO4IXLOr3NdBYqUmIEn/SsyFNkpYp8VHCwQMSYc205QvIexZ3f
         hNspKcR11PcaQ48oAdhiGbv8nFT6YbHOWzmpGN59yPSrc9TWurWWNJVMjSKg2B1buJix
         l+g/Qt56/2Fb1W4mNvujYy2mgwul4ndpBFfaAK/rAhkIlFnKsZEX8QnsPvowwrbBnZdR
         F+jfM2jpPD0lEWZJAWNoSjqw6VCU3dKvHqe6QTOZHCzss671CDRET9SVfHiFw4dC2r5m
         QWg5raFu9EoCbQyP+Hk6vqPcGYrShaibDBsR4l+KU0hcHLJHc8SiadaqMVWEGP6idcqs
         qlKQ==
X-Forwarded-Encrypted: i=1; AL+hErE0lsM94jwTQDtfME2ve+OPCjbB2I7b/4RkgUtDaQXBxCi2BW5aDaEq4gGh3Azbc1ifA0h1dw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF6M/cPLQHOpaosSBnMWQab5/DSLn1PR7bMIkW/EwaSem3ofG3j
	p56B7HnzEdetbK8Yc8lZX1pfGX+12FwYWaxqrGtP+lpc5kJhDNF00YPYNk1ijqfQpOi0DpDpLRE
	TKlPRrDgc62BeQ1u3PW76rD63HHEz1b+bqLIh4wVjZnabMTAxrD7QIcumHA==
X-Gm-Gg: AZFdTZc5DaXF2zmPDIaSZza1XLMx8Kj7zW/tTrPciRggiy5uPDhWmr661k3qcJQM4O3
	Mli4WUmZY68GNQHD0d3scnaufWXl9dJqArHvBEetcEu2110Q5/NzHI4tbn1ZEjWQDUsMstJ6NZo
	3VHesVgeyLMov1Fe7o6c/aX4u0ZNYXWdd/dQfRp3tJXPAiQWYEbag/V6BJRyT2u62C3X96/oh1e
	z5ZJPdQlvvA2dpm+mKN05PhY1EwCZz+K6HT8WlhFi0pRt0dAAaAzf6bQDuz+3TM7OP2wxi9a0yd
	YT+ejzmqevUSe/rIHcETPaiMtLI5t0M/YJtudwp1dspiCgFMkCNDrJs0hgbuegiZzuQh09OKCy2
	oEN7ij9rk1Dle+cAEQ5M2SkT7virtVmJHmJkvvzRGz9HOHiO7V5dN0+u3+NKPo0mRhlpMnnWWtf
	SX7KMToSpOmNlze+z8VvqWROAjxeGyy4JATwcEVn6Zv5Ez08KCwISG75GolbYzjl4KP4dkj7TI
X-Received: by 2002:a05:620a:2409:20b0:94b:17d5:97d with SMTP id af79cd13be357-94f120f4587mr418821785a.43.1797536749130;
        Thu, 17 Dec 2026 11:45:49 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:17d5:97d with SMTP id af79cd13be357-94f120f4587mr418816885a.43.1797536748557;
        Thu, 17 Dec 2026 11:45:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:33 +0200
Subject: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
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
Message-Id: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1198;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ym/dcc+rWMp58cOVAKedM0VthWj0XtcQ4l6dOgRtkqQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvfCFsqhL2/yO79qV0bdHhCecUHUWKrjp+Wp
 JK7V3UyobiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73wAKCRCLPIo+Aiko
 1aTGCACmU8h6fJy5iYMeyEm9mUKjHZ2FdztKSCxte0lVUMelTnhRPOh/V3CBUB6oxh3+WdL/+Gc
 T9wJ4WyUgYxRDfNpYwKDqnxD56nA46fwfQz43y1uP9tUDJIUcAloMcLs1Daxt9BtZ5A4Z/GGNyZ
 OmYVJlMGBjR4XowCaya7IIwiEV3yaEqlAzlF17S5b/YfJ7hLQutQiS/ga7zH5RT37jlZ2dGvyN7
 7BFkl+5DzQirLxFq/raG4JyMh/31bvAosS8Qf2Om/7HPgnsiPZG+as2Slgfn/ecRusfvaCaMBZY
 FKFohAdfdedFxagorvcZT9OFVEsmRJgGmVJaQb5MYZ662aND
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: vEGIInaqGYO5yE3IV1NqbyI1aroGPpvI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX6qHhB5lIHZ5y
 gKsYVFpoASxt5VNg09vF8tdPKxmkxbvoznphNOJoT+huuC0WBJTlUdYwaXFGH5a0BnYhJzJ3lYz
 y9xfk/cVWnKY8ZkET60UD50CtPfZ6rYtdElpz+/mG9iPea9UncpR0W/LGNyGBebTLryd3CMowvL
 bMTmonKiDIIOltKqA4JrQhED2v59rzmxYvsgYmg6l1wQVG6Ldw8rbHRAnbqjLpAegiwHwWB+0CE
 5TaQW0WYhVHzXUDR7jHlNHK4z67xcIU4NmXW7NlyNan2W1ZnZ97av66KEnkYE/shsxnsPYUvHio
 DJAg40USrbFXMIwdjwwdn1ZlMtWrBP/4g1r9/fHszSQ8fwM6ryEO1D2VSBS5edm5elDz58G4rwq
 j2MUQ/2ymqo3UjX62tOGN6lriTrnd3WqmpI5V6Y3Lt9doRw/X3ejmeydOm6nx3y8yMdiE9bWwiW
 R3LhYPlBW/bQFjShrgg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXzHDHVeJ6mjUc
 iR8Fn1sNAhJmmb8eFCuHzFVrY9RuRcAt1VHsbZOJwCSuwq4/Qj3ARukJ4pnFK7wVxeGXE/DXfgc
 wJmQi73twja5IY4VWHFodfSoLDPpR9U=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b243bed cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=6Vas1cs1LZNST9M3KfcA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: vEGIInaqGYO5yE3IV1NqbyI1aroGPpvI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

Enable the SLPI on Primus. It needs a memory carveout, but the firmware
is relocatable and the Windows packages only ask for a 20 MiB region
with 1 MiB alignment, so place it in the free space after the GPU
region.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
index 2311c5fb44e4..d6c09e351d4a 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
+++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
@@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
 			no-map;
 		};
 
+		slpi_mem: slpi-region@98c00000 {
+			reg = <0x0 0x98c00000 0x0 0x1400000>;
+			no-map;
+		};
+
 		reserved-region@9a500000 {
 			reg = <0x0 0x9a500000 0x0 0x600000>;
 			no-map;
@@ -644,6 +649,13 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&remoteproc_slpi {
+	memory-region = <&slpi_mem>;
+	firmware-name = "qcom/sc8180x/qcslpi8180.mbn";
+
+	status = "okay";
+};
+
 &uart12 {
 	compatible = "qcom,geni-debug-uart";
 	status = "okay";

-- 
2.47.3

