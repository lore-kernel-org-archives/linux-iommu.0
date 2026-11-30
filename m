Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046416;
	b=5HgGCtsltGYAfEXR98E7wvXeiJ8GILwDa6JppLpTkBmjkMS54KLgg030WwBa37ZqgGfx
	 hBmL6EAMMsGgkQQs0tsAhyjViPJmRvvRzHSzWVcQmpy45XQ3zIchxjb3O0GM2hl/QjOwX
	 T+ss27r7zEQPFoGxbRymtYGucDzIQ9i8vVaYl+yrlL87oZMVMKxjDjMHAhSqeTGMGauqd
	 hReeKT6E4CiYGszheg4S/BjyzO5ImqIA0Pa59kwmR48o5kAS4ayvjExTiPAuyBNnfJJ8u
	 k2cCe1hji6jkg/+YvlOFL1nNaXMo8jFZslCMofYmlT9reTFAWplFW70Zp2r91ugKVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
	b=FW+fccIRi3l6sFJ/a2GXhZTns/SrRVzWu6BE1mAQ2F/DKCjo0soIjeMP5MPiSsh64m4b
	 7A8D/XlmO09HLfeGoiMBonEWEAKjm/QXbKMTYS12LTcMkrcF2GrcpSjplSv9u8wPJXldQ
	 JZvgFXp0/Px/spRr89MhgtuKoZuizRA0L2SOTOiLBVhWlT5NLGyGzebI3uXQsq7Chu5dw
	 Ogi+/r08DEPlDmS9EAaaNPWz3uQEaH8/tkKlcP33T3Xbvo7SeajwH6olY00zp9Bvno2gp
	 nRxwoIqS+Ifq3lD7FopwAYarkJsPxRe+8ZwEt8xu9E/miE1CPZZ/JzcXLMdCowln9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCbAFJ2i;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA501606A330
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA501606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCbAFJ2i
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so100039685e9.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046414; x=1796651214; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=NCbAFJ2iLr4Hf3d5TzU/3z0CPR/8CBYDhW65rza0geeyqABgmqZaEZ9JjECsY8ixUy
         ciZ55CVJ1dvwnV7tL9/LVcXRjEoCqUMVYRLE0LKGPRFE07akwVxcy8hSH1pwO1v9B5+U
         dcMoKo+ua3iGEwiQeKY9Da7OMdseFzBNcOjh0wF7TRi3PleTP1jW80J+LRkYmMCrifi/
         lGyc7it55xBC3SBirg7XT4ak1y2CsCezagSt8jYpSitNfTr9IH2fiVUn+husg/9ZnvGf
         DRB+HJRLazCYgqxNOW5rJouJeWoL3/0nT25sl2N5G4jt3nOhuL+6aUBKuNbB2Ixkx9J8
         E9Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046414; x=1796651214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=NTaVgdd0cgaP4YlV7f0tgNBCB8Kgy4oolwmDd9AE47dBZXrbi7wWnBByzhBGJkmTgo
         c9ZUYsPFZBZLRQWXkpHZBVofACIQlJPqw0sEaizM/rDiNFD7mnKGGQNRs32QvxdwMkCq
         hFvI10k5KaGWqh+VkkWUBZMofmiV6WOvKV2FOsk26OTWApq3YNAX7MIPkRfrpq7PrMnR
         OjtDrEKkRulrqWLffCaWyzAETth2XgmDBJIAYLSEIcA6Ul4mEg0U57qJVh1h/tCnAoHl
         tpsPx5af4dF5gmyNDOGBBdzwbEYRioagmhWoB/ahC/puHbTogIVt5XLVILKzSFJLn8G6
         W3sg==
X-Forwarded-Encrypted: i=1; AL+hErH2Pzl/NuNpfmOKEt2ZEm2ReJ99o/eaUvJCbyS4g8FuUobZofde8AbxEiigpLkwCx5p4s2bAA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/cnqwRqnououiFY9GYsrpXDVUM8y7vdC/4l2wZFfvZJxyrg+uI
	G4u+6pNaYJUrc+mYeF5+hBuQoHl0pBFygastf3lIVuYqsKiQVpPQo0LH
X-Gm-Gg: AZFdTZfAaYJ1NILo72MTMgQ+BMS12wR9nSYQHNCTluEZrl/JCbSdy+zfm00ei7aDQm2
	jvxR6jXP63XJ336TMo3J5hi8AMXBWuyjFH5ie1T4G4JrqaljrLzb/InZhCxUB5XFKVXCuoHRX/r
	oCjB6xOVxHlBDJt4D2naN2RPvCd0qZE710bACIaWYTww51zBOzdTo3c+W+VTboAL/TlCEPlr8Ec
	qxNVD4IfURPc6RV3VLzy6ovQyX8OJxPphtwxTxvOSfkbYYCMxzrclO7XpCeTd4SDxM7b+NzW2L0
	SFwxNG1HeweVRDpPQYOLQNMX31y+ECvPcruUnEPnkTHfdX04j1cyLxgTTC/Rondf4567SJ24ZFJ
	Pa7yIEdirgjuW8nwdUJ+seK5m9mHtNHktPyOXMRCT+Cf2rbmg1/H8HIflLoi2iNOg5+v+xPgPGI
	IIQX1oV23bfvtngGxBon6Imu/KY4nWXEJDNWMonUz0lfkLjFA9CMGT/ZH8EuQOzAMyVKpGv8pFk
	1+Rv+zz6AYvXXWYTCJAVqjEH2CbDSz80y3Bv60iq/Zz/VwN5fr0QEO6CXdpW4/CIp56taVCzKQV
	wE1k0zplToy/qddrsRanqKZVv43LTlMG/PFWwg==
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr663214195e9.17.1796046413941;
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:21 +0000
Subject: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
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
Message-Id: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=899;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gu7LEPVBsHDlbEA7f0+bCh3HrNIpvCrq8874bMnEMyI=;
 b=KHWlSSlCHYYvm/7uf8Bq/Nh/1D5YUFY43SxiQHTrM+CZgBBEUvzUwnubOIjTPObo85vx3isl9
 phOXfwAqWyMAEGR1hXncNc45Vg6o/MmledZvyzTaKh9dJ+d/juXhCIu
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..3b440f395fe8 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -57,6 +57,7 @@ properties:
           - enum:
               - qcom,eliza-tsens
               - qcom,glymur-tsens
+              - qcom,halliday-tsens
               - qcom,hawi-tsens
               - qcom,kaanapali-tsens
               - qcom,maili-tsens

-- 
2.55.0

