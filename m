Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139125;
	b=wsHcfG/yzpg2YjCPLsoRrzUyRQDdR8wzP7fae69646OtnWncWEitjN34oL+Sdy6c4iXt
	 zGcwIfJ3LEyXDHk7ElMnDTfSsuzYe2Dpx68iz2KyEcKR1GKw+croSBNb/kdFESN24nfEk
	 gVkcBgMRTmnF6FPC+QcMqJnVIapTN1oax00YjYIe3VLQOMpxJwsgus+sjFhyhe8tjQGGe
	 lvyEtQNI2/5bVjWVpaL4WjscqMrhl22oLWfMqgznwS/IPod4AFUaYd4QUMlLa+pYSz3BP
	 nttS4eSWRgYY0okk3MKvqWhajV5vm3VUE09jXWn9JrZemNBM4b55WYH5QsaWckkygcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
	b=lQTAxkg1S1UK0CnM+rWcmTaBo8avvo0FuP2MEZtdDHcfzB9ODK899PLv2OGF1hAJICuP
	 ITeTIYw/n6iRY48Eq9p6TxenKK/1wN1BO9qgGvX81D2OTz5HJdI0rCQS4ni55sfvO25ay
	 kiY1zTQnOwW2drzpaDaNO2ypzKBfvL0q1q0sDAMPEKH074bN4Hr+6MlkReL+rfzuiSuMP
	 mpvjUWDceJJP7sMsb/eYDoSy/Ecp914igEjDi3lKN117kuu2hDDKopXyDCkdX4X1Epseh
	 VlBZR5j+3nQyQVGe+b/UVE5rXZ6NtmkZEQnWPq251mAR8/lRbm8piOCTDc4GYy3aJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JaY6iba8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBTK89rJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D026606A31A
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D026606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JaY6iba8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBTK89rJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6e6n2347291
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:32:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=; b=JaY6iba8pqjdwTC3
	DwQh2MP185u77mdvZ6E7em2ECJaVjF2504ue5TE3cjEsLb3qSQwPkCIvZuRPeQQn
	4RvIdjHhmwwGoaRoHgRilYahitYsTbmPA/cM3QR+/muzA7FXyC4mm/b/TC+hF8rT
	NdbF+0wDQ3m6D3mO818bWy/xY82dvjvIu6aaY9S44vC3wJFgjKGXnT4TPqOPdluC
	gIgi0W3yEBSnE6sZJoCmfQ+z71fg5D50ad1ckWU7orA3VlyrwdeeIMAF0hcXVH7K
	vwaw5qsPAqkqbtK0cgLwz7yVaKDd58U9PLJ91U6RmBHR3TP6nTOXRRnLaxoXaXPJ
	I/J7hA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj44r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:32:03 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so3879057eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139123; x=1796743923; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
        b=EBTK89rJznFTiGvpg80hNP1OYpbn2p2ILzxyvOTrsdA35v1HzcevZV+M6Xqm7gm8Vl
         sAWb7hMUBFTKlT01UR3+gOH/8RW8wR84jTsNZAcIMP2yx/TF51Zp87litpueOCu2P92i
         dVnaXCpfmAze3WgZ/HljO1cl37UlTFlZuQZukmAeYXeyPUyeovu9JpJcJb9s9ok+qWxW
         V5Njm1f4CN4AbzEvoH9St05TKPefCuOYyaQIpGpmX/W8prCEpA0noBLyuBsFMGg63+B1
         A3kNGgJWIC8KfHaljCHkrWjadgrrskNUlVyUtNngwLBIyvdOhPS591scV5K2byey4cLw
         oGqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139123; x=1796743923;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
        b=yN6JYDjXKu1EpVZGDYt0MR3L9ZakMULyA4wUeB940m9BiIGqXEKuEqMZy1EjZR0M0q
         8u8RNOD8JAFAQLgLIE37JXN5Dp0YLIc/oGW2Xsp26ScjbrQw4/wq7BimwEu1aRab0Q0G
         6lyW8Vm30lrWJ4rR0TbKWbKOexy1RwgmQ2oxgHrkxJzIptP7LVI7gLsaXWHnp5i6qLys
         mB1716PCfKrlhKcT9H+vzNrpScOZV1GZXklQwdiUVSLYcfR+3hefsnEcuCGkWiEBJn5w
         Hkjovv4ksiQU+5dhk/mA0IvOoFcqtXQ5VpbvdLorPmyc+EAUghrdwK8yCj+/KU65D5O2
         uRgA==
X-Forwarded-Encrypted: i=1; AL+hErH/upP05YF/L6WpTQdTDOygb8txEN2BrljBGaeeynULqOWLhHZfyqzIyeersz3A6MH7tjkUcg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8JbDNXz/z6w51d5VAvTLoKaMmGx6eU6LypCCKLG6WGalS3T88m
	BzJ4mjKwlKDfQI1dlj/O+ukkQqpeNPgwEcanSjsxyPLb8hWViRwZ6NeLyfUHugJZo95+Erq8xe4
	6rOCOoIz1BHFSZPwVUyNGFZLtJGEo5hQB9nQoR7T4/Mu44bh7h6zA7cK3ESJsIJqhTQ==
X-Gm-Gg: AZFdTZfks7l7QDxHUIzy6caDKTsaycvCkYkDxWGQirEsJREPJj0nTAxct4jyzyURIIc
	Ct5VljhIjuJZLk4DEwQhVSXAAJiXKPqnOYFNPYa9agTP9GEojRQo6bqiZ4y0LGJAmA6NMC9Wy60
	k+YkUEFZH1KuK4HKT+KhdUa9HBlZmpEQ0/j8qSJ9QvIOOlav94uO51lIRWK7bY+Pa2oSTX5bE61
	9eq49eqrnHiQgAjQcFebE4jFDd8JTYTY+GCtGLUKCHABWhaaCIgNqydoQ0uj4ywUXKHvQl+JOHv
	jiqt/2FCBzWM34T5G6FGKc32pyQyYN8iPt4i6MpKAgCJ+fxgJ1P6c2/BT859ujx3Lb/nSyrQoJb
	s3eIvr3Z2nE9bVOk34sAAoMoaOSarIvRNs0XUWdhfPlWG0BAuR5acx0/pwsDTY5z5kwOrgr132U
	+eJq3o
X-Received: by 2002:a05:7301:e0c1:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3856c0d076cmr40581001eec.5.1796139122522;
        Tue, 01 Dec 2026 07:32:02 -0800 (PST)
X-Received: by 2002:a05:7301:e0c1:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3856c0d076cmr40580962eec.5.1796139121889;
        Tue, 01 Dec 2026 07:32:01 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:01 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:31 +0530
Subject: [PATCH v5 01/21] dt-bindings: iommu: arm,smmu: Document
 interconnects property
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
Message-Id: <20261201-smmu_interconnect_addition-v5-1-4d22c4b85e30@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=2417;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=L9ZDNV193MgcYYJuTHrN/Rk+LSdrA3XbSL8eIPKsLAM=;
 b=ZqnYqDwiR7PmypYG7ZJAv8eFPq+XnMj3FHWEFlpmpqoWtEZjujRYpkaGmHHF4NS5wtLsZekCH
 t8X/Lhum52gAI5h5KOqLDsGTPeivgZ1F+JbTm80oqtibQvMAvmbd7uU
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: y1RRSBhlWxt3JrWNlPiHXfUN3MLikCXw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX77fSDp2dY+E0
 NCM2rxSDCxIOVMB1VpHMxR7COIIs0PFxDI+n/nfuNwaBbn/HvDobkNzBS5PQ0wkhR1HDQuZWUco
 +792wkqAVdUi17/JMESlDzbCK6hb50rmjIxq+d9O2/Ps25MhfABdj8oRrxJ0WHlAQeVLq7oV5SB
 DK9S27+qbRyT4CDJD/exks2hCnlVXFWVgX0YtGlbRBAMnek9I+lF92yc3A3RpcET8N751YUsI9Z
 ucfYyV8+BgfM+cRtuiK8fFTTJ28pnR9OhZB3N+2VNMXVde8Us9zjAV2lx8Q7alLckqYeIGYUPgd
 rbxrpNC1lrLN1pURxQHoybk1lDpr2501vqAk7pL7ja+R7uz87/WP36qOQy0R48wcaceMffPxp5o
 fpcGedkMrX6AwVjpoGdp9NGFHR2sLacxIZv6K6W9tI6G2KShXk9IuyKeBP065JPsJkXreb3W78f
 jB3rQwfKdK9jo+VOGzg==
X-Proofpoint-ORIG-GUID: y1RRSBhlWxt3JrWNlPiHXfUN3MLikCXw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwZO1RM3WnU2O
 G982xMes3dhzemNsW8tQmE3vm9ZnF3P6cveWr7dkCdORfWXmJhTmNjwi6EpEnpNmy/d29u4pc4b
 CkBch72YO/rkwWFM+cwwbiry00bGI/Q=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee873 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=LIGS1bie0qojq0S7pNEA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Qualcomm platforms using the ARM MMU-500 (qcom,smmu-500) as the
adreno SMMU, starting from SM8150 (Snapdragon 855), an active
bandwidth vote is required on the interconnect path before the SMMU
register space is accessible.

On these platforms the GPU TCU is a separate hardware block with its
own AXI master port (alm_gpu_tcu) on GEM_NOC, independent of the GPU
rendering data ports. This means the TCU can be active during wakeup
while the GPU data path is idle, leaving GEM_NOC without any other
voter and causing intermittent SMMU register access failures.

On earlier platforms using QSMMU (SMMU-v2) the TCU is integrated
inside the SMMU block and shares the GPU data AXI port, so no
independent vote is required.

Add the optional 'interconnects' property and allow it for all
qcom,smmu-500 + qcom,adreno-smmu combinations.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..ec0fc5f7d4fd 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -252,6 +252,13 @@ properties:
     minItems: 1
     maxItems: 3
 
+  interconnects:
+    maxItems: 1
+    description:
+      Interconnect path to the SMMU register space. Required on SoCs
+      where the SMMU registers are only accessible after a bandwidth
+      vote has been placed on the interconnect fabric.
+
   nvidia,memory-controller:
     description: |
       A phandle to the memory controller on NVIDIA Tegra186 and later SoCs.
@@ -656,6 +663,24 @@ allOf:
         clock-names: false
         clocks: false
 
+  - if:
+      allOf:
+        - properties:
+            compatible:
+              contains:
+                const: qcom,smmu-500
+        - properties:
+            compatible:
+              contains:
+                const: qcom,adreno-smmu
+    then:
+      properties:
+        interconnects:
+          maxItems: 1
+    else:
+      properties:
+        interconnects: false
+
   - if:
       properties:
         compatible:

-- 
2.34.1

