Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565967;
	b=lyQSg6hyxtXsoHiFPPha59AAxBpyESukcSGasF6SbNJT+w/ml4O6gkXx57vo+01c/Cxy
	 +oOQeRhzvGCj+qOMcxT0JKMHt09gMa4wzUT0VcMJ7d7xVOpQ7mjybQP93EFwoiLBHJ3aZ
	 MDqTjUpOQprc5YWx7UvPd5wQEQC8bKlTZByE1VuxrHnr7QViU7vJDJpTLSeDY4OGxNQMU
	 clGe7l6mGyWLQX7GtpP9ubLuPqvrVunkuPPQcw847EwkrBKKs7+DS7iKi1vr2JjTPUab9
	 VQK4zXzzmrfC7Tw1FY22PfjecP23uudwQJgDpNl/EIIKVdnWhQ+9zSTGfj4RkoxYCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+wJciog6M3Um8HUz+oOgwgExQ4oPIdGs8Yi3/NhVa9A=;
	b=KIXKiNOwef+uVMquZ7RTgERwCU+EhkVeVnBcuZ8p2yvC7eRc+fDb2+WVEbeTOfBsk4W0
	 572uJ0MwM4iGLeVZWXQbMmUyPh6+HTQZQiSun8ei2SROwoH1t4aiveNAxPMs2wYY7v5Lx
	 THl5NrPNWNEUaBUGYhHLu0yQIcnyW7ETpepty6c47rzSC5TDqMsZ5TDM9EolOhQRKe6+4
	 gvbQ8UEY5YHYtAxAVSi91MMZrtDQfBZznOYFon3SsU+O26RzBf/0xfeqpuNJsfx9l7/Pz
	 qKaqkIA8PQComntYzMyEE9XeSIW7P1Qv2cjB8ohv2ZEmooIuBLYIjqg7rLur1Z4e0JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IuZ//3Eg";
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACB4606A684
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 17:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACB4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuZ//3Eg
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94c9138f7edso816634585a.1
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 09:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798565962; x=1799170762; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+wJciog6M3Um8HUz+oOgwgExQ4oPIdGs8Yi3/NhVa9A=;
        b=IuZ//3EgHY9wlu+fOWGoX9CaF+dNHzhikUBg1cDKtidAe96cVKibf8A8mYn+Oboar3
         z4lGIeJ9IqJWNEfreRVXqeAN5lAFcucMs8XIE3UR2LUhc9SwThI1PH/jemhYCXCw8p5S
         P2PH8GseTRn+vxxgGLATPBFitzO01XYc0c8TB2gYfNyGxXPSjqb4y4FbcAqmMjF74cYU
         V/FbGG+fbWU5O2zvROl+BCBanXFBu05/B3oPz12+KU/cnxZ/sw2TAPw6PqcQiuBNFS0g
         cMFL1WJyI82Hewa3e65Wd+F4VuI7sPHWFnCEE1OplVLPc3AMUXg/SGws4DQqENdFluzb
         8P7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565962; x=1799170762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wJciog6M3Um8HUz+oOgwgExQ4oPIdGs8Yi3/NhVa9A=;
        b=fYTu5YcD5hJAZgNuD6b465rxZYPkCOwUWOMKXfZ7Qu+3PBmGrdW9lhGXJYjRvJS1c0
         X+nuFm1OC/bZSAhyvQVGJmTJM17+hVJRydhwWs+fSqumMaQhNrt2iUymP02TTfnETD7F
         rgTiqUxSr+2ahcqdm1FLFW3XeG06wtYAF2LB78zk9anNwjiMcq6eHWPKZNmMxiAsM+3n
         Gr7ymkGgaNNcmM0sJzbr0hjP5v2x3t8vbyfM6IIOTVMhLnnFpNJtcwMf65ids2IPTlLa
         AFhkacdjXeCmuiFJLwgXp/Z+PnMJVKtEooAVHjNMeR0MjT1TGBlW4dsuelV1ZvM0P+/p
         aRrg==
X-Forwarded-Encrypted: i=1; AL+hErHssXDKKzFT4y24Swnf7EE5F+ZSx8RmdFpxRh+N6825kTAXyvj+gj6qHmSfAW/9MD9m14+r1A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGSDPGECmsmoIc8zbb38Ta6RQQl3pAB0sEO1m1aydQTgq0HxagN
	El3naeJv2v0FDobwMWahvZsNH6q4zVuYza2KGbh9EmXJcTmLihmKRv2z
X-Gm-Gg: AZFdTZdZ8xMa1tcS+0utbM5L8Z2I+ftqGfbzF6cgAtFdBK4eZMwJu0JQSYPo1R5eJOu
	NMZfJH869h6F7zgXW6rGnJS+t96SvcZSIkMxrgBdDPUswx8+6VgeGAmgL10zHA17FTdcIVYbiqb
	Zy6oozDyOgEcm6XLDECoJGK+/OSJpMkEKwooNIm7+TlpTzUJrxKSnqRt0qsiT73v9lXEum8DerZ
	9J/3RPxGw76UwlZqO+QdDF8UJ1Hu0oWD8S1f5Oy8BcdhSq4WGPCF8Q50Ac06krUB0rj5vdjbggQ
	JyNv6op9AYAlch0oAfJpj9zVublT0FDm5YuKaS0ZuK8CattN6uXaVDC9bHUqZJGBFbtnXc/Y3kZ
	HmRooi7XPrEAtCskK31fdF+Jl7eNH58Q5pFa75I73/gEy3aRMsHyVbex8eIyZ5PRiWE+VoRG9By
	am2u0VCeZFtIyJh1oOYff5JmznyXCvexmaN1ffXad+PvtD1eWVPqmiarwnBK+f/x9wKCB3Vjhd/
	B3HV16kYEZsv6vTFMCQhpQMFLiaf3vSeH7MTxM2GoN6gvBgP1GFKAgu/xgUmQJtuLDF+wAGY40H
	6CY1SC7YYT7k5oam/Dm3zzlPGFrYi3A8FVOlRJcoIhJ/85oVdQ4hMSQ=
X-Received: by 2002:a05:620a:28c8:b0:94c:ab02:5af0 with SMTP id af79cd13be357-9562be12260mr4440869285a.49.1798565961926;
        Tue, 29 Dec 2026 09:39:21 -0800 (PST)
Received: from zephyrus.home ([174.95.48.236])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm1972660585a.0.2026.12.29.09.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:39:21 -0800 (PST)
From: Jun Bo Bi <jambonmcyeah@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Joerg Roedel <joro@8bytes.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jun Bo Bi <jambonmcyeah@gmail.com>
Subject: [PATCH] iommu/arm-smmu-qcom: Add SM8650 MDSS compatible
Date: Tue, 29 Dec 2026 12:39:03 -0500
Message-ID: <20261229173903.3088112-1-jambonmcyeah@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add the SM8650 MDSS compatible to the clients list, as it also needs an
identity domain at boot. Otherwise the scanout of the framebuffer left by
the bootloader faults as soon as the SMMU probes, and the Lenovo TB710FU
hangs.

Signed-off-by: Jun Bo Bi <jambonmcyeah@gmail.com>
---
Found and written with the help of Claude Code. Tested on a Lenovo TB710FU:
it hangs at boot without this patch.

 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc..a034863b8 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -432,6 +432,7 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
 	{ .compatible = "qcom,sm8350-mdss" },
 	{ .compatible = "qcom,sm8450-mdss" },
 	{ .compatible = "qcom,sm8550-mdss" },
+	{ .compatible = "qcom,sm8650-mdss" },
 	{ .compatible = "qcom,x1e80100-mdss" },
 	{ }
 };
-- 
2.56.1

