Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215164;
	b=2hYcYmwFLgiB4y2JAsMfl5awD1LAssha/vI4Bja9XmqMFbd11USzEHEyq9dVB/SZ7ri2
	 fNDgQDPRpYKXqHeEI0eBxA7gxBECkIJAExcE2I00Py7WFkjLP5Nomo18x0iVTBxCFG4P8
	 pA+rOQSQWGgLdY59CJYrzOWjFvco6t2aCCT5ahBi4DkKTM1EaAmVdelBy89+KFV1mzrqh
	 jQKPpXnFn3eXPXYmCMQRQr7q/B+o052s7yfXAsXfwcky3vP6JIeg9YfnCjTkfImZHWTG3
	 2mt8vqTSyRgat1tL9rp65mfNJo8eOCsRr/NRd1EPQLFxrxGdiiHsJVGlX/fdxtkEbyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr3bRLpj2U=;
	b=Jz3Huj+jHPYchTG7Z93cCNhRuLuI77Pdeam7N5Haf/rVpCXqI4qbocUdS+n2GnGT07oI
	 IKjCAIvhbjRUSK3345IbONLF6QtWI4SSpAFIxwGVEeqaB6/EtvkzlWYa5G+FcCVxuo+Gk
	 gXhvfQd0RiSv0/areA5dcwmMSGlayKEve+kccTZntQaGn1z4oMqs+y4YnQa561NjUS6Aa
	 ZsU0gIDbXcOftUuSOPcWm8OqwL3DbUVlqAMvshlsPBjfYBCV7ZKAIDpKN9UN1eIAENlIf
	 xUenCA4TPBEkxLeXEIi728DIdn8fU7ta0fLHesz4t02AGqRgJjCZu4psMEKGb6oEOBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TJmhYgps;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C8M1i5Np;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98DA606A322
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 12:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E98DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TJmhYgps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C8M1i5Np
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2C9Ahs2382959
	for <iommu@lists.linux.dev>; Wed, 2 Dec 2026 12:39:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr
	3bRLpj2U=; b=TJmhYgpsePzmtOgCjmeW91lt0AQcyjy4w4j+ZZI3ULkjYQrqqDs
	YWJoBPwdj40RkOQZ8Y5I5j0L0yTny7Sn2leX/8RmUZ68VHXmXXT1tBo6Fai0IIfS
	rBgO705Tz03WCKNj9uPbSBK+nATn6EmFWmAuszuV6TfOerRHlyB3VdSH457Vqg7+
	zhrc3Jw8TEmi+R1H2YFYULJrjuaesHKchTAiUKvy5nazNrN4mYWOKUB8C3L9KOWz
	ccS2BU8Cus92XhP14368KpxNvnrZzW8xjXaF0NY9tS+IQSr8gVxK041OHPxLtMA4
	MVeEu46dhaixefmLfDbNIWfgboG0pd0A77w==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9kc3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 12:39:22 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a065e2933fso5647756b3a.3
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 04:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215161; x=1796819961; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr3bRLpj2U=;
        b=C8M1i5NpW2mHw59Ee+BSFjenmMJzKLRGrHzKT/wCrqzhOJ7g1Hn0vIwaDiST09Z5jS
         eVKwjx2FBOiP7LWc5fxYhCwFqFv3SSN7gGkDawAQkrT8bCCMvYHhnc0lLX/8R8ECGxQR
         BMpRmawuKbSUkX/kQ1wLeazhdn+D4PiAqX1GNzwGVY2KfO6p4EcURuSrJCZlFDvJfZwm
         9j7mAk2ijyd/ymoHAqh1whuH472M4WB0K8R6igHbcHIMlCBVFApaoE4rWdXinkgzLtej
         Y2RLv9idTJCxTxwhMBZ4krmwf/0naUJeaGYQzLMqvy3H1WTGh9z0OwAbBjshx3Yb2CFc
         BGJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215161; x=1796819961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr3bRLpj2U=;
        b=YB8H1cPPXc8S/etDqHo6sHeYrr6wAt2U/An5AYap45f3gaOzf2BcrxX0tfWZ/729J8
         sBA9MkWzV3Lt8U7Ewo+gu3Eu3SECKyM1YwpUcSY+wLjt3ldB0zSJ90GchLWgnwc2b9sI
         nYDOd8DaqTQPsk8ntlITJWu2YC2fQ348uH8Vt+QjsUjRsQSPpU+YClDY6hyBgtqXQSpT
         2TNRN+Zt2PmHDD8lYzHlO0g/51gQQJNYXiVVjly/i0IxC2xU0TPQRrPHSe6NZgv0jPvk
         LFS4mWPZhujhQ2x+2v1o4FUC3I35QKVLVdMKhDWwTNvrVDBPSo3h5Fc60gJoMau5Z08Q
         2rpw==
X-Forwarded-Encrypted: i=1; AL+hErFgc6pKQjY+Ny++idxpOdsrtqIdlbp2MtwyBiW/0alAm33J60qYwGLM0ymbJ4RLHVpFrxS2Dw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9zevmVJLdW7LT8o5Mz7pdvKkkadPzP8tQva8vq3Eyxaap3IH9y
	016Og7yNIWVIgbd+g5MjR1zXYUjFxTxNnCK2s1Tt1SRictmlfuF6GwG3pAWMUQpMHXMe4+ApQfA
	MYoBZOpc7CybyDio5amjYgZT6gDnyFehC8o04YO1QGpUkTEa2CppK4W1+1w==
X-Gm-Gg: AZFdTZco/CufxnwV5fjWqNUY1MOIEkP4dOjUJaznyFPRrc/kvtaAA28oRL3StoBbO5c
	+B76X7aWrwomrUZvlGKc+2UkU9cMHtfo4s9Vb7FxE8aBE4galIdL5xOvul29gHmQm5bsGz2RaS4
	NrLphN1IeygNReufqqRXZJGrZs79xW+Dr45LbC0ecH481pSL+ollaYUrLfpkTAi8o3LmhQ1Y+oQ
	Kf1T5oh9UT1EwOFXCOTfNnKB9vyS9exy3FeNiswrE8qe6Ek6AJOlF+aIVDT5sOy7wH3XzZ8YkXn
	fOnRYBwoEw1jTjtskCev71OTpZpFUkJxrgXL2yWRdnjua6bNhTpZ1bd5K6k9NjLJCCK5upjSlgn
	x4jYo1k14iK4p+7gnKIJUlIlCL1qAx8kOrCSbI+faqBn1KixifK7KJURGkHWlH0pPhdmvkP8SZh
	tPQuxoGK9zPzKgWQfAc0xXQHb4qQWk3TVbylzV6YeF6kB/o3CzBWNEpOWd
X-Received: by 2002:a05:6a00:17aa:b0:899:f331:9bd0 with SMTP id d2e1a72fcca58-8c87ca51d98mr41616168b3a.43.1796215161517;
        Wed, 02 Dec 2026 04:39:21 -0800 (PST)
X-Received: by 2002:a05:6a00:17aa:b0:899:f331:9bd0 with SMTP id d2e1a72fcca58-8c87ca51d98mr41616129b3a.43.1796215160972;
        Wed, 02 Dec 2026 04:39:20 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm18486828b3a.25.2026.12.02.04.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:39:20 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: arm-smmu: Add compatible for Qualcomm Seca SoC
Date: Wed,  2 Dec 2026 18:09:16 +0530
Message-ID: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b10117a cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX1Ff9dYpDVdMk
 sBlgsxo3hMeLbZmnT0WyIIcwGFiv4OG6IK7mvEX8Q1RKZo+0VrHDUb9rD/iO72wP8XamcwmnbnU
 b3JidAjBetumaeLdsf2zop5ui+RnSZQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX64bo/qO7DEkz
 kenW3YHLAJVwIUCN+GXJjJVP19RMDLQ7MKpKQAZbMbgb2WqT5e+9pjgPLGNL1pF1pNEvkGXIU11
 yba6fdweKcANy09kbwujIfYnbRn7zNXJmonXjYE87RS6Ydn3FHXieaNGvdIcwPPNwxva14hAGfN
 WvQ4V7jvP5Lrq/gWA4ydh1DwBNiUbHZmagR86w3+hP4x+Xbh+2BwKtKmASIOPF1fFRSup4fGeK2
 VpR83T8ZgBmEn+Sz4VRcoEz7zBoSmKQbhPgAzXVIdNL16L3t+vtxO3y+XjygTUBIrd0awJdCbQe
 Y7co70U2uc5ZsvgkCQDPTbsuJsvQ7kbd1xAQSYLgM5VUylY+MJ0snor76/qUkIalQxl98Csmj+b
 lVIt2a2bcdZhJn5bWpjbhVZ/t4ACD9eXYUFzHWfqzK34L+pn/qOgCcDmTmKyg3Ed2gt0Sc3OOd2
 kJzNrCZ5pzhyplTihGQ==
X-Proofpoint-ORIG-GUID: _6YMJSJf9N8SRpXiqaa9Jet0UQTJyhei
X-Proofpoint-GUID: _6YMJSJf9N8SRpXiqaa9Jet0UQTJyhei
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020050

Add qcom,seca-smmu-500 compatible string for the SMMU instances
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Also list the compatible in the allOf block that disallows clocks and
  clock-names, as done for Nord (Sashiko)
- Use the arm-smmu subject prefix

v1: https://lore.kernel.org/r/27f6e560a71f770078ef26137207905870c6ce58.1795517644.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..43d478237270 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -59,6 +59,7 @@ properties:
               - qcom,sdx55-smmu-500
               - qcom,sdx65-smmu-500
               - qcom,sdx75-smmu-500
+              - qcom,seca-smmu-500
               - qcom,shikra-smmu-500
               - qcom,sm6115-smmu-500
               - qcom,sm6125-smmu-500
@@ -638,6 +639,7 @@ allOf:
                 - qcom,qcs615-smmu-500
                 - qcom,qcs8300-smmu-500
                 - qcom,sa8775p-smmu-500
+                - qcom,seca-smmu-500
                 - qcom,shikra-smmu-500
                 - qcom,sm6115-smmu-500
                 - qcom,sm6125-smmu-500

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

