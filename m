Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046394;
	b=M75csCSFcwRZBKmS1mq8NYBf7zJg2EcmnH8ZQBjOmmNOwhDboTYMwOB88OMhAKhageoN
	 80hAWmUDty9JaB+t5l/BWwbLCa/GhGaoZg4KVmYVtC+8p8a4UVPu/gx+KKjIypwJCB+W3
	 zrSy3O3a+t5bQF7dUmcM+MbPe1C8WSr6HfdQhEVE2oYFEuWuuSnB8C4a0QXxMMdDKH0TB
	 EAEtqRd6vQyxd9dsoek6q5H1eptT6GkBzFgZ/llL1ZKeb0LkwWkev1DgEdFuB2X8k1vXe
	 50HZ+UHBmLdIDHKo2A05EDUmygJOTa7bp1tJO4TfE9PixxFVEwEJjDwuXTwMJYZBfDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
	b=0IhZIQKW/iVpdCGKoMCAHKmmo4X3Iq8JeBt3+BfHA45tJYvMqWCUkx9D9kwX/FUPTalG
	 N4zRpBs2yLy2Zhz2UZHrs9Td2I2tH6wVSTNQueBpoTegdx7EcC5axCN8Y7S0EZm0Pfinp
	 vbX2W1oT+K4zKaVB/lpUxia2zkn9uv2whZgxtNPXlEjKNufrTvTGT5GqMcBg7XP1g+0SB
	 5MUx8TUSoBfxrgmoh/+Sm+oLXDogS66jF9hdBpdVFQRllbeS3PR1XdnHHY9d9VfxqBiAy
	 qBGZfEv2NW7oU9FGFL0KclDNepcp8UChhtIltohj2ICCC0AgQSQau061xaS4W4LVXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ViNO70t;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA40606A329
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA40606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ViNO70t
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so9014225f8f.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046392; x=1796651192; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=0ViNO70t9DRgGY9XtMS+o3j1IRkkdyNPJq+UecDOXsFYK9Of4FeUgsichhHpP9FXFx
         Gt9svP3qL0yMiSRPAsfch4cp4mER7uiUfjbKu7XmrgO4MBJ4Lbe6K/Kf+6d+Vik3EnKi
         9Z0Nwa2v+Ftmvv3i3TIu6LywmqPW1tZ4/JndBVH+guFmRUKEQwuBq5W/M/M+xkOctVhy
         T2CE7pCi4OL0aFFkyVNsCU8W9idAGMRxkBVirJsMaHwCA+4hPj/i4iRKQkS2GP/rXX32
         sGFTKWllNpE7FVDdBcBYkc9DQIwaDQskJEy/CLQ2IDggjLiAo/Ua+KpncgwkK54FdwTt
         Yb+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046392; x=1796651192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=SxK6ggkN962c+k21WylRp56jhDbTd8Js3SJojRkXHidXaqBnSJSvy64ynhfQ77WF3y
         2kB+X+C/owZ5qr0Kci/DHdriPNTP6DSM/zm3gyf94rt6p3aZVxfxA69sNJgRqWsivWf0
         ddEvXOph1kqGz0lqyhJz2KQxRnj1V8Xz2srBwYJAIqHMHhSTqORwYOELGwrI2h1ftcEj
         ib7dpjhSpmTjT3NhE1w/HMpZZicVSDgf2lsh9vYfyxZwL+3v2lVPp8iDsD6an5PMdMVl
         RGaFbhMg0DEeVWQHkMq8v4rhdcrwza2QWJtVBt8jsWtesAIHUtjAXY8+n51yTrV3i2nm
         +nyg==
X-Forwarded-Encrypted: i=1; AL+hErHXAT1UXT18jfM8sWZVpv6aUeIvj0f54CUINI3CttiD4/n0hPhk1keJNf9uckagMI5flrHCKA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/4wcQp0YDvYIdPZFWZsgmoULQ00D/TUYPVxbFvwTH9L0YUlO1F
	SxU80VjVmgDY7P7MVIC9toawNcqFp/TqHRLCOmLF/BWQ+APy/DsHG+3a
X-Gm-Gg: AZFdTZfqC4VF6A9BXO0cznXW/p5giHYG8FJ9Mg2oIFlYwN9aHSLy8mk/WSR/iQfVeRt
	YVDvpAgDKEZPWJY8M+slo2fJvEVSdoqXXBhDjT5O0DOF7coEdxmfSXa0PwlrusZIxGD1f0yT8BP
	y6ArTdudiCAMx36ulj29rOyLBsCPlQgFGhiGG4S8wMXjS3pF7rl14HTNvE1ZYeWsp34ZMn2QVst
	Re0Y+MEW0gr4bqokvlOY1wuZh8NzuAe70tHFmRPSexIkncKXXvyP8oTRcRAo2vD2/kvtQyeohzf
	UMduVHuEWktTMJ8sN7iG31Qjar2KmDSkD+nEIgnetfuAcEgHxJ6ZTfXLJJdUQ8FzjT7tmSr+Ttd
	MlMj+YZKiNLQgzUt9Cx3xcDALSfrNAQT4OkCNO1ccgRk6nnPn/BM37M/D9KOtiMhhGMcsjddjXv
	8NrBJURzPSpSLKFP7OV9fZSB1CD5pgmuw9L874Dikh2Ty6M9tim2feU19YnDKsFxnTLiOOm1fLn
	rgbj4DcJ/30qJGofpdD1hkHZd5H+oqU7G0nL1vMifbRI7moGZomqbsRwiYziyUCN30x0whsoGlo
	fGVQGIOD5oyFLeKfDphw2ow3aXElGXk4I9hQtw==
X-Received: by 2002:adf:e886:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4abb2dda339mr49983942f8f.37.1796046392237;
        Mon, 30 Nov 2026 05:46:32 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:16 +0000
Subject: [PATCH v4 02/12] dt-bindings: arm-smmu: Add Halliday SMMU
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
Message-Id: <20261130-halliday-dts-v4-2-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=48k8tRM2Ds8B2KdX/k6MNHyKgJdAqOSEc8lLmnEqak0=;
 b=EmHAEYk0tLIuRp1WX1kdJqjZVydT4dKf2RLVskIX1tOYogdvwrKF/yvtlyDYKR11gA4oxvCJI
 aZTabI/lkBbDBy6yvDkvEangKCHG6/6wsOA6I9vTVItDLXdhbZMw7A/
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
2.55.0

