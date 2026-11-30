Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046424;
	b=hCQauKlEcMl/f5wsGvUNH35TXKFoqDtfgb+VP9hqN4gu6ECwOD5Uh59d4Qm40dCDbKS3
	 5+klhqneAWfTpJFyn+qj3DGXmm9gBggQfEh3dYwE0yTmrWSFz7n3dlU5kRpnpF6tdVcC0
	 nXcVnnaTJehpPT1eAzRlQU86TI/yBWFrussyNiuL/2tyOALy1pCyciSFGB6eXaHuxB7Ac
	 LM40NNv75lp7+xgvGjhN6hd6Zl0hYDpUxmwmCwGArpM9BjlqXSZ1SR4NthWSCQv2V61BQ
	 gLWQn+fJeRQjhujjH+v77VJ5pfS2i9N7vW566C4YLnXn1s/YYemR4rCYsfBqvqWcYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
	b=zmy2KHmINqp8+0pk9M1mk/sM+7oQi0w5DPq1cZl+FESAqHnTGnOIFnS8DKiZrfv+NO5e
	 WzGEqoAtoROojcUsptUHbxiBJ2epqVaGDQ4BL7IWM5JhjxjD0QZaY1FNHYaqghIa/npRQ
	 DMYoPJn2ZPiVXupKLcUwiHCThVeCdrsXuQbg5UuceakKAAEvWsBrLi7OgEe56u3zT8Wg8
	 60Wa4sKu8+fEO7fFLBTAfkAxX/q2a46UwavCYlDk8lEf0LGH7amvBzFF9G5NRHS9UDAMB
	 xoXf5KhR78ixInla0oEToKMjOhMO/tzlOQTySEqhZQHCdIe33LCl+KkzJcXTZXK532Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joDBbT8m;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C7C606A320
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C7C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joDBbT8m
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8875266f8f.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046422; x=1796651222; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=joDBbT8mieDH3RsbHfti3ud94UaWK7E+0AAqyMJ+B92aKN7M9KYdsgQKTUbzZOxbuI
         DHvOrjouzWZmspeyNdm6VhgfYAQ1AvUYSB6QHHxl/WU3tYTBU4FROYb1SfYcxoKB6UjL
         wgWwNnn9TVQKRsGZ6JoJ32E6E6/4ZZ6Ar4ft6t/L3LF+tET+2oKgncxI8+6HMXZmIC2A
         bFS/qATxvma9pXXe0igFu+LHv54WjC9raO+JdQhbKMvGureaTxZnto8nxb/abSUtZNUi
         bPU3Qvly/CgKBigkSATn9ykggdVzQ5tKXP2YxtW6fLv4x3oFywVynam37z86TsSNsqPh
         qVcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046422; x=1796651222;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=X9WeW/eZG5qjaNuGI/hwydFurlaqc6VssGGzx6SDJrDX/37/9NjNzrSKi95ePcveNl
         VwTOZa1rI5eMwEsx7zy6dMWI0giA4l7uikWMjQ3y2AgwdgmszSg9o9VRy68sRDyO25Pd
         eLaSd2IrP8BIUBu03vsQUfrfygAnDM9sVENQDs3n2b+TP9MV/b4XN4QWg04L7cq66Qcn
         HzHDg9vRphrAUblwd1DL72OjCUj3BYb8n3aisryRuwE6k3/Tczl4iSKTW26ZA2Fk8BI8
         r+kkM1XGqzuI0SB1KCJzXbciKGxAwK1LYsJHfDNLxxXxTRKyhzoJaoaR+vv78ea4ZuWR
         N1pg==
X-Forwarded-Encrypted: i=1; AL+hErF4Hli/TMuMZwWF+83w2ueazG+3fp80S9UR7C3ZNNBBgaIWBXm6vqYrD5LLSYk0C1Q3lKLJfQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8+Ngn/FkHC6JRE+b7RAvRy9LSgcjlEgmmf8hPlN/Dz9U4LPtAo
	rYI4WvHAjV4AXoAqgr+6pvkpRXxEONojHz9wiiRU1UL3utPxexaqNpm7
X-Gm-Gg: AZFdTZdP8z3iN3GmEFSstCz0xG/8+m5nbCB9AdduX6Bba2s/PBcmNs/zKO1prfWL+9Z
	h2FYwwVuPnYRS1FiPUd7GSRwTrIs/E9Tu6/rqSgvpp6FgOCF81QunnLiB+jKO9aOZV4Ip1hIbDe
	nmxvHnjHt7693A9LFlFRJve6k3/zhrimOmVDMR9KjbefgBnoDRlPXfDqLdU8eha+x49coLANMqa
	a7Q3kIHWpJO4+4/Rc2bX063Xu57P94ckH04cwG++YWAw2E/m4m1QDlEX6aLn8te9cIKITRVxVUo
	pUhQXkJ+TQoHdBZgw/8v+En4Mxzo9lnBQEf+5cGXzvLFQJgWoFraAhdNGzei+t2Uw9E9x4Pu+WF
	URQjVXCoCjYQryogUThDJu06jqDReQkUK0dwtzrYmv8/rjCHeWVO/CjukSoS0M8Qjj9n54Q2sZq
	h8Qxbr2pIBtkw74ys3zbY4aP/xw7EPqUKoZCdBtkJQogpbI/5UEtLqlwdA1KIODeMMjmROEy2r5
	UP2BmRrSKdkbmSVX+R0iG15lfdc0UDWSvJax+nfpGTPeku+jrZNceXNBvu6EgxKiexCuoupIK1F
	Zo/knTACt++ZwvD2lxrYBKWoTTYUM2hxuJzzBg==
X-Received: by 2002:a05:6000:1847:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4c6e973cf96mr4639663f8f.35.1796046422399;
        Mon, 30 Nov 2026 05:47:02 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:23 +0000
Subject: [PATCH v4 09/12] dt-bindings: arm: qcom: Add Samsung Galaxy XR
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
Message-Id: <20261130-halliday-dts-v4-9-8bd36ef89b74@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TtiN7Msc7uTuW6T0CJzI0zGrguODTxw5QIVDsu3TZtw=;
 b=7vFKm49YG3kuRIU+c7x104hKR4ym0Mpd2VKg+GPGDnbFBN4NTwwN8fALzpTNqh3WlCfYOPYn7
 kw4MUx5XP2qCsWm2kaC+E0qjWFBBbPeTvEIuwSU02yxSCXMhuDcBo3r
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Samsung Galaxy XR headset, which is based on the Qualcomm
Halliday SoC (SXR2250P), and register the "halliday" codename in the
SoC naming convention schema.

The vendor firmware has separate device trees for rev22 and rev25.
Each gets its own compatible, with "samsung,xrvst2" as the common
fallback.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 Documentation/devicetree/bindings/arm/qcom.yaml     | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..9d392329d437 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:
diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870c..3817a52faba3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -107,6 +107,13 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - samsung,xrvst2-rev22
+              - samsung,xrvst2-rev25
+          - const: samsung,xrvst2
+          - const: qcom,halliday
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.55.0

