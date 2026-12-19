Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680954;
	b=PDAqcETJth4YM0xeY9wvul9VniHjRV4FWcCZewXs1J0x8xo2HEg4oFDposhcJzGO1WS3
	 3D3/hm4f860NwXSnGxY2ZHtFwlyv1laIiu53k8VSN8an28hELYF+wmLkgggjEwhP8TNx4
	 HZy725ZhTFXfBjEmmOEfz8GRa9rzCEBo2dPx3G/aF/H+VFt9Tp+/HETOByDtKveCtLVtk
	 +mE7e5DcNS0wvYyyDg1Vcx4zhKq+JgPGGEAJqKzKMITViihefFB1PDMF+FTfF7YTgdUC8
	 dbGtIlir9tDESnqPiSeL8bVR5MWE6I4kZfumEDOoYdOqPZVDDio3ktjtz0YANc0Vucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=;
	b=eFxMB6wIzlX3DjyMSrtgAEFcKROPtleMWx0u/ODWaxg91eVAdrGvtm06Q7Gh0nIELyJ7
	 cNNbgY8ctoS27ERN+cs1GsoEvYKdcDus5W7ulRYumFYKBS1mjBY6z3My5q8J+0PSm5jgO
	 hyVl0++upT6dE5o+O2sf30BvWPqZ1inOuswPkkXRUzo1W+LjTYPo1ZPqvGzZYEzkQFaR9
	 YFj+WTv+jexb0ayn5khINd7tInkITnxLLxMaEXB9PxndG+oVrVMEVps52M5eoWM+3W6eR
	 nYCCRSE8YhnDr6qTWpTMn+XXpH7nR9VOV02471+Ujx3rKi3XcDG+l/TiOy0dur+AYQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Frws6p+m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FaQ1qCOc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD7D606A334
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD7D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Frws6p+m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FaQ1qCOc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u6nn427394
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=; b=Frws6p+mZ8xOOsgx
	fLmmYxIWiVAVYpm+Wb31AIcs+EoZX91bfLcFtdCWCfwHRTNUQucGY8TXg8DHLA+3
	9BjZylP2YgGVjJQQNUAlOaj1Jma6R2EJXcVSQU2+InGUuMCnFN3lbMLCkZzBjIxA
	0o6mQxrpwf3DSCVpPogHW+Bb6MznEFlshAnK2q8kr5Uix7e9XOsf8/UTxFtBk+mP
	16g9ze+701irunAQ9s/FQYlFFzRSE6lUKMY2nPRMe9ZDY77HZJhMNUcJE39D5aaE
	TEhTcXFK0M432ABDAH8/C0IOugqtrRr/f5jq1M+KOYJUOy5y9kLC80GPub+nk4Ty
	7Ye0QQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrs0w8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so676468085a.2
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680952; x=1798285752; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=;
        b=FaQ1qCOc2awjTQw8WchyU1gyO7RC2ulCGabHRm9sDdEYxpZvQuoP8qoPa/CCuvsuUL
         oilBF9n4SMGR0Sqtg01NPveFVThR6Hbu6NKszMxwatlq34BNfW6d6JxwEEJrQZvz5Cm8
         u+LhPx3K2VcW/nKjeqNZFby01kAtl8BckybUmxpCWooCFDzTOIkO5AKUZoZmohdeiXbe
         0eOK0fQvDm5Zq3CYO2Jl7tUji7i7UQKm7jYmo1+MtqESxBr1392RWLqhkHigMcsKaUmC
         j7iycRJ/xsKFbi9tkXXOH5927NJclv7qashJSVnBuJTPhYCofBprc4RgxwiOBSFX9woT
         YsFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680952; x=1798285752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=;
        b=hFLHnvKtZE75Nkx5RGmQ/4H8WRZuwKa5PrBQcVJUj/YX17TnptVEGyXq6jaYzn4QHW
         Syn9NSnAqdKkFvAxikUkQTdyiE4W+d1YJoD1tNMXLJC80XZ4ldDPbFkliedpF1t8DIAk
         cvpoB1d9TJoF9feYkSSA96zpmS9W0qw0hXU1cjWAuZ0a//aIM1wXkhLo1CHVaoNBjXTS
         djjXppKU5NJfKPP4yWPVmtigzfXL2XKFzKR0NPmZBWSrX8I2BDX/fxSgxImW0czvXKiK
         9qcnrTSzTj20nh5zBxIbx3oP/yMI+eZPGY/1glttcGHjYNHjb71SZF16oE2lk2cL/j0b
         cyeQ==
X-Gm-Message-State: AB4q+uEg6vg8eQReIBYnPSmRqte6L/39P5bu0nlFaGvc1Hz5f6W7ukId
	yfNJlHVz7Dd3ojcmcs7rS7/v5rO7rUg32At+MGwuGJeG2/z8Pz8gIMA1JH1MGBI1B5qZq7peJoe
	x0GsdJMxGJoDhwOivp5kjrN9GfKW2htaiPT/z4PT1+MLZQGeu/YTHdzWpAg==
X-Gm-Gg: AZFdTZfFr2jYINMFiJx04BSgLl/bgukXAa5SOTsaFvna9ip+i1NuE0k+QD/5gPtdMpP
	gu8N5KIHr9MI8+LheVA5n/5gTutvrp714DK02PTvUFMCUsGsCIZItRpKpM7smIpESUoSfT2FnN4
	t8VI2KJiSs+fySs3SXN9MA752N3W3Sj525xxrruSpCTPn4OPi6Vh5NCNHyP75qmaoI9rkdPygeI
	nLAAzPFZ2k+SxCDdHAFfdRqQDkofK2nj4RxGMyuEziYGrBVxy/tRpO+Nt6qt++WHsNRlUo6ceEP
	1fgZb2frBoAmndVEbxCJ5knsP7LJ/k2Bfz+GzYfpUJ7QV9oXEle5T8nxUP5FL6MK01NKLcs8YuJ
	LdrYY8+ErMaEJVA8ep2b+cl8EJc2Sg7yuXGerTBmua41D4TKokeywBLipOtp0ReaC9XFRbIN4QY
	jf3mb2vxEEHnqwyJfQicxNNm1x9OU820UZKakLxNAlJt12ZjgvxF4WutB/qHQ2mS9Q790plusV
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr259571285a.35.1797680952138;
        Sat, 19 Dec 2026 03:49:12 -0800 (PST)
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr259567785a.35.1797680951671;
        Sat, 19 Dec 2026 03:49:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:49 +0200
Subject: [PATCH v2 02/18] dt-bindings: iommu: arm,smmu: document the
 MSM8974 GPU SMMU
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-2-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2368;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=I1YLOBzLdgVonKrta+9aY08vP+zj7umnENANrz7QXJc=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsmbyejwtk00MVindu9eSVdy+upx/Et3VbhaCpcpYhlpMCKR
 YkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJm8nAAoJEIs8ij4CKSjVQ0gIAI3c
 wLwrGsGzI1WNyyBdpV14xWCE5YOCZCnTgDs3u7jkC4v/wniMJJjHaqEaMMXD5E8Lj5KNuMawXz1
 NMTihYkHncK1NY53Ra/me2WrgyBw5AchbUeLaokKxkqJ7QEJmr4GbtPDzP0P/GUsdVfz+4NbqCy
 0aDLqdsu7KmRVG17nUj1m0AmPwNGwJDxr8oRJ/kDIWnFFgQCbqYIIHpHnSAw3BWH4yqQlwo3lz3
 4Wlo2snwbapI6X8WP3yqts0zthAjIHaFlo8/V8HvCZochid7vxxLDgpoRpu6C0QaLsiZxRCnyV6
 V3XUUxRoFc3N70oB25AxP4m1DwObeSCz9o9g7AE=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX9gK7BR5Xyae8
 4OOYGWWZSKAc2+8SiXA1YMXdkjRkFCd8No1CCqNMn5BWKYnH0tH0V6lQqNgFRg4SmOD6+2SDjCz
 MeWXHLHeMaktdyTEfoHMhRZtUaK76+gkKL35zFiqgRAyskhYDNyjXiY5Z51UFCEAuO8La1QVESL
 sXbHUP+148WkonRNw81an5E3r9S4exs17QUNNQ88XFZ8gZjmlTYScfmCwDNwMoQgIOHi/9jFFTY
 RR6fVCXMLt+sg1HPUoIvn02IYntQM8TiucQeRahiwXN1A0Oiciipro3e7e78oEoE+YyAEuNQXK5
 1EXzweu/4jUFIToDvMZ4YCGtRLFfapgCTVXn1NVYHtnrCjftApLGifObNTjFAmKH3Jds3IGUSyS
 LUWXMCmZPSY+eAXJKnlDdtIRkSV642PdcRFdLS3XlyDT6DEeGT8R0Hxs7+NWlVlk3Vk1HqC1Gne
 xDB7nQjMwZrykY6Kq+A==
X-Proofpoint-GUID: NMedIwWfpemxVEnHfAjU-iVGhwBwk8F8
X-Proofpoint-ORIG-GUID: NMedIwWfpemxVEnHfAjU-iVGhwBwk8F8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX0195IIWOqebB
 V7ahEzsJ7CPOmKWKvXMEBvX+JGz0gDlhra8e92FfDfftCLjeJpRZl5/mE1t6EgTWb2izbxY1D5U
 KQgSbJt6cNMcWVlb8+0rqgVdfcLkjN0=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266f39 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=-la5uaanGVsnxGgjJXMA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The MSM8974 GPU SMMU is an SMMU v1 implementation that, unlike the other
MSM8974 IOMMU instances, is not secured by TZ: the OS owns its global
register space, so it can be driven by the generic arm-smmu driver.

Add a compatible for it. The hardware raises context faults on context
interrupt index 1, so the context interrupt list has to cover that
index.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 35 ++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..a746a0c9cc15 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -169,6 +169,10 @@ properties:
       - items:
           - const: arm,mmu-500
           - const: arm,smmu-v2
+      - description: Qcom SoCs implementing "arm,smmu-v1"
+        items:
+          - const: qcom,msm8974-gpu-smmu
+          - const: arm,smmu-v1
       - items:
           - enum:
               - arm,mmu-400
@@ -394,6 +398,37 @@ allOf:
                 - description: bus clock required for downstream bus access
                 - description: bus clock required for the smmu ptw
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8974-gpu-smmu
+    then:
+      properties:
+        clock-names:
+          items:
+            - const: iface
+            - const: bus
+            - const: tbu
+
+        clocks:
+          items:
+            - description: Clock required for SMMU register group access
+            - description: Clock required for underlying bus access
+            - description: Clock required for Translation Buffer Unit access
+
+        interrupts:
+          description:
+            The two non-secure global interrupts, followed by two context
+            interrupts. The hardware signals context faults on context
+            interrupt index 1, so both context entries describe the same
+            interrupt line.
+          minItems: 4
+          maxItems: 4
+
+      required:
+        - power-domains
+
   - if:
       properties:
         compatible:

-- 
2.47.3

