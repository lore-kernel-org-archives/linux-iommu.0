Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912506;
	b=fmO9jAhob2h2T9hwrocZVC0dL0N5fNZCPpHruvZzN5DWMpE0UWTSSCIr0DQTn7D1M04C
	 knbwf/MQ0tu4xYkh8+Le68nTzgSR63FUUyqv/dAXqOCytdCJqBKZtDgMIkhDbprea8DEB
	 4qscm7KBVA2WniaA6lv3jYczmw+ZUrVmnFQl1Fb37OJ+uxlzVlIGVzJInnP0izx8P56FP
	 TVSJujxOog8oBgY5KlNy+hRNPpCi+7+Z/mzCUYeImHVXhprtec0AGdQ8CK57uo3wrmS4i
	 lN4JN2PG1KG6VPByiL5Vlqh6BMmY8IeyY++sn29DGOLZMcA4KFjWreyIPRaj1ZBFVxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
	b=DabGin0HNcrm1v1te+6eJT06EzpealKCO+2CIOizQQnKu2IgWCm98Z7qHDIKuFxTAiwo
	 g20NsrAT3I0k+yBckkI6nXyEd6VwvldIudjVnT3h/Qx2OYUb8cf9ABtHn8jzmzxmqt9T2
	 m2O4dmNUJgjZHN5Ll/thXOUjWVpDimEmu/fUQHmmPFeGctmKgY8pGIO/4J9RsgRyFgJoT
	 t25eKDKPb55BIW2fuwgp4huVrtk/gbsRfYhlKSz3wSO0N3VHv3UvnvWzRSEZ1oD52xXbd
	 ae2qgMSzDLilJ6U+Y6sNrFkIkISzNGM+dvF42z/2F5+63GhcxmekfiWFocCa/a1Zd8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNRiu6Cf;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5FD606A336
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 14:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5FD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNRiu6Cf
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so4197215e9.1
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 06:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912504; x=1797517304; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=hNRiu6CfcZ1wtUpsESRzoe+Y7vcdGz0Y2FK+xd0raRH3yFdSxEYxF+LgrlcT+bMdho
         x9T6ftVtv69aOEwcR+QkhilRhykT5LEhTEt4ZmAR+IX+PIhA6wqrsjVtLXcSoeaaP257
         0e+i8XTv9v0cynezQUXnV7EA24Z2DYrVpXmAmRl+sRWAjHj70sd2ch65aSM+vMfhkOPf
         ktyXIdNW//aZJry3gQWX220+YziNqqugGC9Y9xlMuO9xM2HZBqlhRSvvv8Kso2JhawzF
         mjoZUfA2n2t1CCOWBB0cADeOHd5WlBS1Hw1atPqpam/9G2+rCe0q3C6JfIonHN8B5XM4
         3YZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912504; x=1797517304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=prSZBdYSOXqqNoNnFFS8MiS66op3+rCVcHi8Ioxsqm9vjoaTK7KZBsfyOdziBlEj6k
         mcmbSdscBI0mJnXjqeyEWxLsJ1anghAxIQYdDJxBdWFIhKorAnzyOjIP+pQcQ9DVkWJF
         u61oPCkDvNaMyKakbBpZtBV7OTO7IACk+Yl4k6sBTG13Co1DM7LfguPDGJg60AeU4XPZ
         kqH5mfLlPMjTqCMRqS3/fLGEF5a0HdSW6SRFKKIONR1F0lmbJjLf29FtjCR7MtIN7bUC
         g/ExJPcDe2qQxI6ekq+MnEwDMBXqYnbINYE7+aZG/KUc5N5CsOfaSKZDeH4nCbjkMm3Y
         YWUA==
X-Forwarded-Encrypted: i=1; AL+hErEGRFd7DwaWytLX2efrLiFN5H8gQdm09BBa6B9qcMy6BvzJVq6a79eY4LPeQe2uq84FBSZmLw==@lists.linux.dev
X-Gm-Message-State: APuU4Z90lqInwP2KLssk5/lMkYxMAa/XiYs3UNfyWEN83YIsAuvvwSEe
	P0H4lWl07CFhgoXvrEUsUP9+bslaKRkNzNFlmg6w+FxO8UKCa9mLNSXi
X-Gm-Gg: AZFdTZdyM6Ckn5nqwq4ccK0aiVJzWTEa7vCHFSKF90rfaWZEfzG+nmm23sXGW3x4gxn
	Fngznv0XZ7yvFKCgeLzk1lhlL4znBx7W6E5e+cbQi6flb16t191rhSFj81jhGb7NmYJSVWM4/Z4
	LgM58SHjWTXcnuWG/R2c1C24tASYrwLUI9H4LJ4ZPJvDch9ddGAysjllHIe0SYQQh441302VV/A
	6KBBcy/lHhwaahncVAOKbtJ/XVgCJ8UO7jq77wgoDO3hS3yGcOKhtHvwX6oVcD55nofidWjM+IU
	F6hrxNF0ZgNCqnVzY4VLq8325qQGYOsdujjXWYxbMxW5lkZQ5PSgPPXclDkaVW0mOfPabmHChDR
	9pmahtKK3x4T+yQUMawbgtuYRG+PFpUZ0FTIKVupOHvyCGpsAqJlTofipdGSaCHCU+UJsaxiobU
	rwHNxEyLJGNiss9oQq2G46UFlslS14bzaXJn658uHQO0llgnZy3TSA6crvrmPCH7MUhMw6vNJHp
	rRQHXRZd1XqXkZckEomT6QL0S+xfo72IuK2RDlcImNDAJAo7XjCAlcqqGj4zkSFWscru6qvaptO
	ejYfgof5gkLbetgJK63x3gs23XswVHWZpcAaywBjQ+Zdo22UAJQQtBZPNNgkd5G346l2729jvxH
	k
X-Received: by 2002:a05:600c:3b04:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc0ed66394mr106336275e9.33.1796912504076;
        Thu, 10 Dec 2026 06:21:44 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:43 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:48 +0000
Subject: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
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
Message-Id: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=0TEV+PmG2AXZY3/qzSypHYsOGcmB29liY3lBLwzGes8=;
 b=+pOSr7kkyFb9Was3xR4nGe5C4zX0iV5TuHY39gNpA6joJWl4GSxIEP1LXIYpiIx1xWjrdG6Wy
 acrUvC2+XdyBbmDeKGi3z2xQa5e0LeW5ynJD0C2AgDfSFLHy3IaW8Ph
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..d63d7864b7b1 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -553,6 +553,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..d33b26d50754 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.56.1

