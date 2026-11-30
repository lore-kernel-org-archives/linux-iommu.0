Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046411;
	b=rX9htBlfQi4zWaW4PbQrZ1EiZEjG1U+XZoR8vVRkIgpalyVuo9cotY5Fw7iBaw56571f
	 4Kz9jlu0rzF0NCoJrt2sYNU5cxoDGruUW7utqzPtqVOEg5weEzFNXir5VSRhXWdV9mA/w
	 q4ijd2P1nzrDCYCEGzhBKaa7Bl4FUjA3Lvic5lrrEkKKO+PwO6mpSJ1eXuZwMlwKBW1x7
	 l3SPmc9SSzeYimnXbS4xWypP8VYwetDPu01/wLm+8cGUpgzKAvr2fifP4auIBcoP10051
	 PAJhQkgtGffHCvcwUqs9eHOhmMD5xM2O4rrTmVDi4agKIHbPAFkwhKofhbM7g+Ppsig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
	b=ct5EDA9wEeivlOE8ruRoyec5g0uMPva6VbYzpU4lHdklRIEcD83PH+qKB1//2/u+TAax
	 NY8ZFaysQIumT5VU0iFLqbFocnCmsbfInTyUA1jeATM4JuqDN/KjrQe08f/25qSfDOkf9
	 oY+0NW6D/8xUzAcIbQ31iT26i23ror/Or0gGeHT6QU8OrRxujThecfKj2vmz98h0cYkxr
	 w7ESGIs856Ppy4kpDAeyS+hia7vgHWr8bHcvQyDRtkfMYzkK9rTqBXnDbVgwBxmErZCYu
	 Dg3Vo9cFjsE4MuEBcIjtqorOuO+ebfidwYxPBbmALpGbl8DHCNxAxpER3DNutvhUebw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xg4qxT++;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7152D606A33D
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7152D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xg4qxT++
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb549so376547f8f.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046410; x=1796651210; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=Xg4qxT++v632G6nJb7DTMrHVX4cxn/omXdBZvB/odTmbvAXwchRq1jEdTtQnpv5lvE
         EIHIwAlcQ2D4MhtZulg4HWXSIjywjxKXGGrjrDnKl2aCqQE4GonT7UOoqgUinnX2lHVi
         t3//H+5+7HTlSFurX6bvCnOECmzIPEKyTfRNlLBfuWIrLF5bKGxAdEkUMQzzurmLei42
         JMhe5KA4vGZjyv8HVkVIq18qJ86Ss42Abn/xRgLJIIttwt1+ovJEVVcJoEg7H2FVYzYB
         tJZcIsnO47292myw0eVzUIIbtK5WPGkiab3nb8efO/vZNTw/0VOaVp4ebOXLhfUADHWw
         DxPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046410; x=1796651210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=024qibjNIEgbZXsshVJeb0wLyOqA/lHJuwgkWr7XrsPXqK7sOl7b11OZWeiYElierd
         zq5g1FNHkMRClOcOjKlAQW8W/cqPqH0kJjmZWtgkbvJvjWfk/HzBZC2bhD6xJ+4zraR1
         Zeu3rf8jxU53ujlR2fthJGQCFmDnoufGa0yJO70qg44fuf8eMp/zP4G1irMQXdav7U1Z
         4tQCTrm2VJbNJQOyQEynOsx1lpsjPU7ViLt77P7ZoYPUio2Ou8dMKAqubHnUu5KC34N5
         vn0fIDhcF50Kw003Er3kM109LnR6YXGiD4C2BSnvmXA9a2aBLgqsdeukNr615LreaRO5
         trSQ==
X-Forwarded-Encrypted: i=1; AL+hErGd8cS7emON3IVvbhlwGyLBJS2sqWx02hgj4ihenUHpRN6pkBEZkE/u1Z4LbR1lQRmxCFkajA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8htoDqwWUuvzFoMzrNgKGlMlU3FK7+PY8yFWrrbx7B507sHLUN
	ZxcmFx7qWE9Re2HeSSzVQH3TalQyqnRmmYJpYKns3PeN9KxXoOMMEe2R
X-Gm-Gg: AZFdTZcRAyOzfepJ0nVH/HJoPE4xvtK/8Wq+0Hee4JtkyCfnTAUJ3rL+0+/CXqDMYB7
	M8Akzd9KPvOg9aGGtue2Y+9qChv9l7WUNfSfUniLy4vBy9QkpismlQxd+nU4rvH8a7Dz69xwTrx
	GcWufEzYeDu4j9+kY2tfllKARpcZLzTf+b/aEgGfwvY5y4A8mAbr+vUPLA2jNmIPNWUp7RfLfMJ
	NR8dSlhi9PHwhoaHYuLR2pvIZlA0FtVnVFiiHt8gppK7t+e3bobWgfI58s8IQECMGscFbuQcqpm
	dVtkXOfq2RKTRGGOcnbmPJxkZHzb3MppNgGLPK+aohFF9CaYotFyHe+uPGiLEms0gtN8ZMi9rR0
	AlCjgvkFx1Qxt9riFpgKylvpl5bDHjVDkvMfBQuS5FAjp4XLoobprJyp4s/IdwUi7byPFfatPhh
	xhox7sPb+uTIPNaPVpx4HZmy9QB3QoJ2OkAx7Azo1S4YLDsOCrE1vbQc7hiQ+nwknedDC22F1o8
	8rbRRlXeGP2UkzqX5A7B+y9Udbff+bUdUxlLmht79D1Oon9cPxwN7GaqQExo6X+T0h5uDl1u1u7
	gT1QfdEJCFUAjXcEj6Oa61ez07FqUftimuK3dQ==
X-Received: by 2002:a5d:5f85:0:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4abb57f7b6fmr66872525f8f.47.1796046409766;
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:20 +0000
Subject: [PATCH v4 06/12] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-6-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=991;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=iODhhsd3yfvGtcciUvxgx8qkDXgsEtkBlczLh6ZRfrQ=;
 b=cT/P1iaEthC7UfC1kDW2iao8XKyMiFiO+fMhoZxscQCJIUi9pBWNMrNy2C1vNXDxFN1gkibev
 zzgwH9PSurcAKE1LME8v+eW/I8BXNCTcA0uCaRpbADv8a/OTj+tLlVA
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 23bf98c2b9fa..1512fd1d7471 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -14,6 +14,7 @@ properties:
     items:
       - enum:
           - qcom,eliza-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,kaanapali-inline-crypto-engine
           - qcom,maili-inline-crypto-engine

-- 
2.55.0

