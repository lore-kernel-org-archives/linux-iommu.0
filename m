Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912484;
	b=IWV1DBaXH4YX6b/SedZon570UYt0B9pYDc8kEEmvcPyxQA+57wq+YaigRgNWiBgH479/
	 e31zSGk3gIy5KKIW2n48LxetoIDNvxIjpuTMG2XaD03DrkdT4B39wEcHFxqxyU86YKYwH
	 afpDxhL+BcWd+UBibQ6RtjqlqMUOKm6jE1hmCyePlXQFeGGWm/6fHAxNbcr/CAzaxGzdo
	 s4TBkJbhbBOtwN1OOH3BqgxJV0FNKfMi+OB7M24OBEVQFC+EOO2M157t87PiW9HHGeLRO
	 uk1JE0ndYYQZmOgP3h0QYOP8+QJ/iThKAHBz9TbCCP8ADRelyB89MUEhKzeApqHoPnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
	b=MNHKnOWphIacTsH+CICSFlnox03LAPj2hIDPOYusB0FXLDeGZw/909rdzdHYfFjwP6Jx
	 vzLZKOPpFETkmP4pKVtBJtjZpNe6fxplmaaC/st9sZMb8cGQerFGrZn0chshmTmoGhaCa
	 OWw5geddhVDzRrU42PHTu5U7WxFx010sn7FMuEVd5mVbv5El2xYOmySDPqv262/HWq4Gz
	 egYntzacSCQFBzHRYYGtcwSo+JyEkEaVs5Nf64JDlxMLPurARbMtSojg69lqmaHsvriMm
	 flE3iukkx5V9TT6Y18oAqFxNw6Kwtt5tTA3tEbdKFCIaFaTCZaGlI32CqL2AQvCfckw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1gZs05B;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09920606A335
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 14:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09920606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1gZs05B
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso6577545e9.0
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 06:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912482; x=1797517282; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=o1gZs05BRpYszuK25BIa/vMPUMH1yEzFkQpZLuGsnk5GL+XE4MjBdSMRSE235439yA
         V8JXbSyqD4jhkG8k6W0EvJIkT0AEVfTkAjZlX0HKpN8WC4ClDxCW2df4lDU5JktM4g9T
         XrdXrGWlPJfReGGqELL4vnlRnMuU8HPGd1rGAtcogzZCxTap5AmQJ0GvWDPh3yB8/Jpe
         SNLxDzQq5o3PGPAEphA0DZlXoNwZogGKd12zo0SWckqpZ5X/pTSIoDvHT141n6/dj78x
         PqIyefO332ikeal5rDLHat+ygToSmmNARcVDsv27QoRvK0GgSm0CJpLHrRTKje+SSn4t
         g+ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912482; x=1797517282;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=J8s2zlVdpfLX65wlqbH9kadDN8aYHIx+GDE7tUoOCNglXzzUfwzHC1MDNHFkHPmp/O
         taXWF8+wfC2qnvsOv0UrFNXp3RJ28lqj1mZDL0tRnszSotXFQcg4uWUVkhcm4wQq7c6X
         NfdN9OWFKbNVFSm1QjJ2qztW/rzNeI+iqXa6/Y957j6tyGFdOPId8onnZNFaVfwphMuV
         iBv2OF0PeyaQbkKs/rLS/vl3HRZK+b9rzsc3QuCYy/gOMwUcnKhzOj693yyuV25wiuP4
         iHNTU+KsLwoi2RGO12DFgnTexEsK1naXrZk3qPbfE3nLFj8GI6WrUzoNenCA0hUwMMTR
         NFKQ==
X-Forwarded-Encrypted: i=1; AL+hErHoeGO87mrEO1ko+At5zTu9RWl9yhniAfh/8AjeFIUZVxPCySmQjwzh0F9fJCqT2ozvhbOkqg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9gYsxmcCXHtxRM0leWv0fdQMsHUgafi+MoteYFCVrXtVyf6nT9
	rFlmPGNbsEzwnuqA1pbEgBfn8UjDQRr8kwr3zpgniNzBHV5u6jkGo+Wf
X-Gm-Gg: AZFdTZc4j2le9ZbjIPobTX1jvi0miCLWDxs1FkvAVoET6d7JdRPDcu3k8VGS/QbtKuP
	n2GOLwUZHNPxdBqh7WJLpDb13BVzGiY5ruyCkYl11KRtMKZRJRVTLZtuQnBF3etoy4lij7YwITs
	yheBO/S4mmwAHtHU2FWas4VdNyEe5w/HhWF8+fd/QVHfTc/0vpkt3E6GVQmJcyfGdOjh49daLxI
	yFTUd6RdaM9qYkOTnnObX4CV34OrHvhixbzcmYS9Asjwiz6X7PsjaYbrnp0/LQsARFKSGpyNs0E
	zZEflOALzZkDt3XWE2aXYuRGM8o5SXV7SJX1nZfZUhS7CJbwHpVqjjKXw1YpPcWGFCN1/m3pTQL
	gDISSMeqF9Fx3rw+n21oofaQmuhvxuAtQRoe/OrS7D1EGR06O6Lsko58b7NSxvynDwYM4PJbjiN
	vHIalT795MIfUTicsyjX+8T+7TcqlQK3Svy4omjMpcRjt5gFWuv6EZsEFn57ze0E/UO9OC8wEp3
	KzkGPh90V+q0qQFgEp5l6W07sqKBrgxKPebwWhwNq/n1SdfgSFmXo3T7ZcU2FwzAtiF0PkYqMoY
	SimG7Q2XLMQuMeiygVF2UY2uH9a+GSvs1PrYu1xOX6LIAJSoo4uHT+C1kTDlNL++U8fr9wM0z4x
	D
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr120093225e9.9.1796912482434;
        Thu, 10 Dec 2026 06:21:22 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:21 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:42 +0000
Subject: [PATCH v5 02/10] dt-bindings: arm-smmu: Add Halliday SMMU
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
Message-Id: <20261210-halliday-dts-v5-2-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=qI1ANHLFSThX6wk6K4wL5yRvpsI7T5zO0ukUGRlM6/8=;
 b=XD+2EFeW2/yrHC52MI9/zGDhIyPvQ48/Ucj+bpbvy2Yh6nulGkGxN8FTSfgk+0MLUBF5GITIv
 spUZUHs5iGgBlVhLcjh40xoU5qf8iRGDMBYgTMnoGoGt23Nn8ONkzL0
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.56.1

