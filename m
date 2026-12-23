Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985048;
	b=0wMZ74RA+JBy/b8fIvTR8DzrChlo+emUPvAs9GfIIjqZe0EsMmGa+JfKM3rmN7qknyO8
	 pkWDAWMnUBhwBJ5QAn4w2wV7QMElJD0nXwHtpC0gnqXe1heM/763pzfuxaBg9hH/JM/7s
	 LF33OAeWUYBvcx0SaFKJW0+Zg61OCACKfXZM9PMe0QQdIT3YTDK9KwNp3ULz2UyuX6Xx2
	 4oN5ItAkAyHSm+mwUTewkdGhLXX3k5FPQ2JiNUNg/R34ObbBZ1vnLoumlgzE3XmBvqoVH
	 8mwywRK7pu5P3vseahgpNWUF0Y/6JyXFcNlZKYmmftAdk+TWKKJBzNeBwwOtfnjd4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985048;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
	b=edfv8TqwLukumR8zjY9BQK9sNFXtqsAPWbn20V42lA/SPG772kCdNut2fUrFTyiXpkaJ
	 bGfPWRZnQZ0DgHkBNW/AsgBYJ+p02n0TBxrUpryUclSlirDf5vQHh6oQF1c/dfKAru66x
	 AT0waQyl3qWp416nnf9D6Iw8jBem6nK5uXTCZ6/zvlXhnlmUSGFz8hx4ntJ2AzcpssZoI
	 sVxeB6bbXj+1zQjsAu5o7Ke3qTtd1b8cTOjcFZcDJgrpBmSCTV85IVAcW01gXks66ZW+x
	 XVxhKYJrwBWdRZFOw+wkAL0nGk0mgw6XsWF6dsuPdgrwxI8PwLi9zTKvWnkq8xD1iDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXhFECa0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJ90BzGu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9167606A337
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9167606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXhFECa0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJ90BzGu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZuDk366880
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=; b=mXhFECa0NByaEX5V
	sLQdTdjPcGgDnB0uUWTtEwAqiLz2FfQEc3ySdZYJ29YVzFBwJNt0AM4IWOHWiJTv
	CJ8N4ZqFzaBCkcbon6N+0fCVxefX5EmeBte7o76zZN25Mm0zYV7NJhmuyHgvn2bT
	62UCpmLec+1vt6DUIZxkmoY1ljH+vc3msl7lSMdtLTEHZG8p1MxVvGwoQ/Ribd1g
	jwfqvw2FeKBMPLlQiUL//ajYOPwWsb/KRx3k2gUJiPVKaLOyH66joFP2aSJ+3K3a
	BiaN5lpU1ISGxdENAVkJpAsVb6zGk9px/l76UcAtTd0rW0lpamPLTxkiHP1F5Rqy
	QvHBKQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg8juy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9524f0b3854so321390885a.1
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985045; x=1798589845; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
        b=fJ90BzGuHfYv3x//2PoQx8dMV9fqqS1hflaZUgixspMQmj2Yw6qbsDB0n/5TRNZdCp
         I6MzWtSZ6mEgf0jVQ/Id3uvVmEKtIbjUsCNyJJQqrYP8VjtrpnDBR4UHz9e9UL5PX5Jy
         Xuf1igLj79UJn8z31IAeCGTpDqX4yrK03aLKC1kRpbiqCzOtb33kOeHqDwsa785F8vy2
         rUCjrL8tnPXEeg11fKiO/DICtA3HiyByY+SUUeAsjRUEu7UN2gvFJJL6mWACAMgBqAim
         kH1ZPTt0a+8AFBk6mSXv1FOYt49fokB4yTx8GyHBobT+g37IwNeiR/ZOxwK8YsPfLi+w
         F6lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985045; x=1798589845;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
        b=iRc12xsZmxT9yCbAvms7jrIzjk92KCNgAORS6J37FTuOJqI3bTF+D+kX8RfC1Xo8R1
         urEyMasMTSyVkm4lwGJv73XZbHRuRZH+I5GnGMLm5RIKbycqkcJI4dyZn5ov6meUQltj
         HD7FJKTAQ/cWZ+EUS3jmc08NVt1h6GeWmO1yNKBoiGToU6EoomEMefoFD80sngsOKCjS
         teg1xFT/2Gebh2tGjw9Sq+J6NFtFjFQBUft6dnS4OhA1IixMBpEkfIr0Iwok7zPL4r6B
         rnVDVsu7O8/HRnJ7ZkUBoq4pzeGrxayI8efd1N7YR+Pa+Gt3UXo+1L5eC9Us/9bMoh79
         FqfQ==
X-Gm-Message-State: AB4q+uHZHhUKSJY0/if/d+ahKS/MjQP+S+zfARsRSxH1bpN+wLGlreAb
	iPkmjzjmZi4QKmmBDBzyuDCcDpm+5fzjyIljDJbmVm7CMklb8kHA1B+bdNExzhx9uQD00s4vbze
	nsF4iDLv4bhN13fs/W7LNWjMk9ODLNidNVtkqvwk2zBY7ZBCeZv0ZOWukamDNb/z1zQ==
X-Gm-Gg: AZFdTZdQB7np2NEKT6pkoVS3k60RDpJUU5KY89JU0T99RrGj3AevrdsCSIe76kGjeo/
	bEdd12KMjOv879hg5AI6sdAY/De/IeUzUEOVWLWzOAYm/0TAEgEHlCKlYPozAnrSHR3i9kDa8vf
	S81jCqv+/q0k0cZkFbDtBd0VBZlxLE1KWLRmIMoQiBlW1QxJi//5rdhUR4Ya8rB7jiD+e/CIHA0
	9UtETYLbsQwVjGDgHZ26rqGRbqHzNPVfXanhnVIbtzs2UpDoFlwci+BrToPOrVGeUngXhx3IExE
	maUzjhpJiO9ej+2afIiKlSWp6+Xv78dqUySX1oFbCjyBfP8oNtxAebIi99/YOppT75+sKPSHT7r
	fZ4XqSh7hA+ZGtBStpn/h8LFhsNV52J0ciuYsG9Dhu9/gZBRuaKcfzbFMV6+SHr6p2XZZgOzGOl
	TvFfQvwRkZpCRUXitA9g82T7BBYRsYZMMJCW4TKDzh5yltBy2unOiEGMHxufvXg72R53qJfjPH
X-Received: by 2002:a05:620a:40ce:b0:952:e017:3829 with SMTP id af79cd13be357-9562a7bdf1dmr647608385a.25.1797985045244;
        Tue, 22 Dec 2026 16:17:25 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:952:e017:3829 with SMTP id af79cd13be357-9562a7bdf1dmr647604385a.25.1797985044838;
        Tue, 22 Dec 2026 16:17:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:55 +0200
Subject: [PATCH v3 01/19] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-1-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3078;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BvV3K9xdGP3rp5T1LPHf/KTbU6k+lfLry6noou0nzjA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL8mY25mNJRgTlTjsGrfF+aJfWqwAWXC8n3S
 nO3QKCvTcWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/AAKCRCLPIo+Aiko
 1SVnCACG2tbfRk2xOj11cdKdAqeO76bBo5TjIFm69x7y2hIliU4bxiBsZdr+aDAIlQg3NuWgSdr
 Ix7y/VHl/TYHegaOsOy/T/vIbwHeCGa1RqzQpsB1esfj/toxBqOEiSp7Y2Adj+bC37vTVhRyXya
 lZ8UYQMlQHVsP7ZcY0goRA/l8Y7yZq2O654vvl9lnPmfyYIXTPhIhpe0z/4uvkdy021L3D3bxwu
 6Z95UDCy2UMuQ6M1u3WkcUd2FAhaNcGFP5zJjfykOc2GYEuezJm8n3czJTCkTrm7XFpnI7xu/ZD
 KOu48NQsjzDIMS7VoRUnsqJEXqqGmg8Jb3JNdcAmhX/cKnyQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: k8NKyot7hjT0WHvjihotqboP7zFRVjn_
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b1315 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=lSNQYDhmAAWO3Gl03_0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: k8NKyot7hjT0WHvjihotqboP7zFRVjn_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX1D1HYMVF4m3I
 jQUycSIl/oJt/Z5yp9n4KEbdzk81+mp9nhk6vZY37dWseozIOroOA+2sz60KQ+9aChqYemAuNLw
 koYUwl46tCx10Hz+IE/dGoVLxglonXo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX+wCaIopsmF/j
 /Bh1yB+fYB0RNPFA9jUNHvXiimJlC94zegcv0VuVgbNwLx9feyZoAzQuOCRobp8KlzejMmiIbFx
 oiGKDW5PRsKNkJb4jgHEFfTOiaJr4fJj8M2ekHrqgx9UEtZLPX5KC/sZWcGrKmp8slFEM/qfgSA
 ItJ479BYHVcW4Zh5UfjlMpyBL7aSH0ZSjqnZi27DMCIsYAqZIwvIdEJHPOIjUH3ocYuNDhgrDMJ
 5+9vTTLrJQ/2+aZpbKNKLqVNSDKJxg6QY9HzMwMLyF9FW9N0gnyAmFgUJi86r0yxHzlqb7PQtJU
 BxOlc33zUnkjzKWkEF49cueJMdcfgU5v6GwAxq+gWOGd2UI3JKJIJuDRBRQKV08jkYY+iRlvTRS
 eRxr80ybAimv8dbs4dhW7uZmmN4AomAPlGxDxvmoM6sNeQhAMslyUrMzdf7ulLvk3j9g9nPUbGc
 AFahbJ1CubhkqXy9Nww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

MSM8974 has several IOMMU instances, based on ARM SMMU v1 spec.
Nevertheless, the combination of implementation-specific registers and
the way TZ and hypervisor protect those instances make them not
compatible with the normal ARM SMMU programming sequences (nor with the
MSM8916 and later programming interfaces).

Add per-instance compatibles for the display and Venus MSM8974 IOMMU
instances. The per-instance (rather than per-SoC) compatibles let the
driver carry the per-instance prefetch tuning tables, which are not
derivable from the hardware. Document the meaning of reg on these
instances.

The GPU IOMMU is not secured by TZ and is driven by arm-smmu instead.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/qcom,iommu.yaml      | 29 +++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
index 9952b9da9a6a..39bfdb5035dc 100644
--- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
@@ -11,9 +11,11 @@ maintainers:
 
 description: |
   Qualcomm "B" family devices which are not compatible with arm-smmu have
-  a similar looking IOMMU, but without access to the global register space
-  and optionally requiring additional configuration to route context IRQs
-  to non-secure vs secure interrupt line.
+  a similar looking IOMMU. The qcom,msm-iommu-v1 and qcom,msm-iommu-v2
+  instances have no access to the global register space and optionally
+  require additional configuration to route context IRQs to non-secure vs
+  secure interrupt line. The MSM8974 instances give access to the
+  implementation-defined part of the global register space.
 
 properties:
   compatible:
@@ -31,6 +33,9 @@ properties:
               - qcom,msm8953-iommu
               - qcom,msm8976-iommu
           - const: qcom,msm-iommu-v2
+      - enum:
+          - qcom,msm8974-mdp-iommu
+          - qcom,msm8974-venus-iommu
 
   clocks:
     minItems: 2
@@ -51,6 +56,12 @@ properties:
 
   reg:
     maxItems: 1
+    description:
+      On instances compatible with qcom,msm-iommu-v1 or qcom,msm-iommu-v2,
+      the optional "SMMU local" register region, used for interrupt routing
+      configuration. On instances compatible with one of the MSM8974
+      instance compatibles, the SMMU global register space, used for the
+      implementation-defined halt and prefetch registers.
 
   ranges: true
 
@@ -105,6 +116,18 @@ required:
   - '#size-cells'
   - '#iommu-cells'
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8974-mdp-iommu
+              - qcom,msm8974-venus-iommu
+    then:
+      required:
+        - reg
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

