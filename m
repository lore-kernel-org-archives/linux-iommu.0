Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912492;
	b=jEZcT/i3Bm+CU5+tMdb73ZKYY7E33J+12n29B23Kvfpo/s4epladqQYBi/9PORrrxPlN
	 NftLmKZH01QWU//MVri2zhKl3RJjSyJFUuGr7pnJ9kDMPBSULo6FdKNNzMmxv3Ha7qFNz
	 EqfLFupFjP2n+3bruVXO714RbhlMLeNaHYJXopmcYRb60W5asKSnSQ3vfB6AY2jy5Aoin
	 eIlmv0V/pwurneNzUkk84O+/oSdBUp21NhwagrqAuIJ+KH2LxK/T/D9pyACS/jL9Zzn6T
	 yMmYzxot550tF7sqisBRn38d8CwUkfN6zDxGhXTmVNRbaaJijAu7cOlVAyOLzO8BwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
	b=jTJ96kM3YrpudIeRYA6B990uxYN5nMykX3SGGRfC3dqEUAobh9NwJJgfAoTeV+7jpTAA
	 rG5pt/1+PvV+Qe5fF25drMU9H3SNuWh5dAFBtoRelYGyHkmGxAQPZRTZWNYsUOXjSD17C
	 BA9vOxtmzJyeH3+DeWtPJ5h+GNXT+JPDDgdXMkkLTKmaL782p9Nz6QRoxAdhpZmmuPZoc
	 Y41vAL5WjUCP3dxEcsVgTjfFyHtxH5OJ3qXqjfdz0e3nVBFlY7d1LpPfozR3pb9l5IY+e
	 YSgDZnbS46thMF6YEfOKbuPLefsNT1dPmiuLN+MCFXTm1mUDAZYy2RuwDpS6BrgOakA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQXsXZWR;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56527606A69F
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 14:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56527606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQXsXZWR
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so1537390f8f.3
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 06:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912490; x=1797517290; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=qQXsXZWRR93chdBSlHnUqlj4x4BFTvQYj62WGWiQTK6M6sAZQKRZoR2aDOB0A0oZlE
         FgYcDKAUdN5xQZD/DAGXZju1RTJErd6LjUUKntvSyI026XsBgSZGsxFTJSR3mr5FOmHh
         nli3aMfsGLD+Y7/7xPiVATGExyof42KA3y0pRMjLN2v6S8T1I9a6b/WEbQ+wtLWwz55/
         fz81TPoO5ix4hn+WqFMgBcxUZbb8qXz61EmAtVRwHZy0EP9bpjQXk2K74JiVxR88Dj47
         0Z9Fneq9oD3cBEdi3mV2gd1Omt/SApG3wKhlU13GzC7CN3OVB2EOXFgFVhhlwU8a9IMK
         PqmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912490; x=1797517290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=L+2jKim5ywn5V8G+uQnXL8tx9gr2js6NE40zPjqdv1uXtCgTGudAOHXuQmNfe2wqy5
         98fH3WYC7khwYvtZPPNmI/7RTUDW/u/cca19n6vcodUMlfSp489Cw11YaY9ZNxn6TUjN
         tVAJWwuGMc2I6hDYSXAkN4jGiZnSR2kHKaEgBcDGJrmIm9bEuaCMJIG4CWkWJ8sTj4At
         oK1iIX37GfbwhOh2OerJW2nqjUB/95Uzg23xlYefjiswbBvwT3X4g+6RDHbm9eM+WBnZ
         HgpnS7MK1aM2lBzDDnshxISPf3fHWqvTcQfO1dDTGLyyK8GeiMi5D95oX/qIRT/JAOIR
         6i6w==
X-Forwarded-Encrypted: i=1; AL+hErHpn6JoFmDXn+ZAm+DMF39vD4EXtA5H1YGr+Qgu+j0scKHKnhElYR+mTuihNBh3Xx0fQyGtnA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/B15xUkXtXSRhZwMG7bIItXKMib/XS0JhMJuVgmfeT5ZjR88jN
	BJuvssI2YXjHMFRn1culm3zgb3SuquPehe5DHVF/XYF/2F2Q+Sj8dSuj
X-Gm-Gg: AZFdTZfVlHnJOVlyDxh5SKC7t9uQQ0AT5oVPAUB4YtEvwJyXuju75ebw+PwZvP4K9wU
	dmjES0uUghQk7PuDp6EJcSQ4v6uOV8JgMtYPeZn+0jJXqOr0m6yUDiW0pa/6vSBldDLvZyN962L
	BFNWMdyRvxJodZUeXeOm6l2d9YP7N56gGVIw7KIa2Fj3fkursKYVisJp+qoaX8uzZLYGKA6Cziw
	i0PCsVHs91VOvHM2v4Fz195C9RokQApVe1C8uR9+yHwM0ATKK0t3O0OUgesMCQN9ser6/wBjwjk
	J07bXjxvIHR5EvL1ktqdb0fBWqpe7R4yDzz3LTg7FOmyXdEejN89Hsw2gM+IwjsW5MgFiWDvhXK
	a2Tnvpb3aec+qR0EY3C85XBBQ1bOAxzB8FEgTXFo2Q1L7QDxHrU6BvWBySyyCMgZNjB74oheVAx
	9UJkvU1Y2fhzBIcnw8xIfRJe/RTo9p5V7OUscY0KoeL66xrJYImYVtvK0KLF7qv46FoLnW34gxZ
	8K0mCIShIc+VCnT1GIPKS1so+6eJ+ysWXwIsQZWovzNtVVEReNzzRGm5K3Gom/k/AW27L/xj3GK
	t58IcPkWIx8CQ3vNhVP5Lc0RCrTIhBZv+/3bms2OFFHm/TzwqcoRhBh4s/BKlBtHpylS+1z5qgg
	q
X-Received: by 2002:a05:600c:64c7:b0:4bc:2368:13b8 with SMTP id 5b1f17b1804b1-4bc236841c1mr18000115e9.29.1796912489804;
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:44 +0000
Subject: [PATCH v5 04/10] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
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
Message-Id: <20261210-halliday-dts-v5-4-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=nq2I76WtSoyzNXWSnUp5g1XlpOyHpW4jDegy1F7Qxn8=;
 b=eHYWjTX+KUiaqBeoRH7P+Z+dHoc4SlCalMmJsRHT0wgN+4gLJkUgduvs3fAxRWQkDbPA5bk2T
 SJXMlmXhE/6DbBI1YAb/ZrlSenYwhugRyxPvtCclFlxdn1W8adADULo
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index db00f5a99d80..0832f7c6ccac 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -24,6 +24,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.56.1

