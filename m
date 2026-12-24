Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133918;
	b=F3qB3K5SBhWmE9il7DgqrXVhk4rNtOi1cwJ9f71WD67aOvi9QLsgHk9MESf2W66WzKjG
	 DthoqSRAJ7fblPzJ6Hv/vFP7Y8rcOMGyuKQEcLGOF7SHN0rI8LWHauXqxz4OSKIVZo7v8
	 68no4/LwMvooZdnW2+0ig7FAk9pHwv6u//YM4k2Uh+1ktpKKhxLGnJyBItrepBDbiL4Oe
	 9pXl6/q2l338bc4PMuOHHOjWwgskPeTj3I/yUVq/VgfQayYAnYfF2q6j6ZOU921FVFOWa
	 Aa0O4vg7FGDpbGjoxda/vSAqM6RZ4TndrK7a/CSsCp5ctrdFWrq0e+vZ+hf6ZFrvUPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
	b=Qc7YfBwq1cMA+xG+ILxwhNpMplXDHBHv55A+HQfXa760zHFc9PPc/q0vRVhaHyXWxgaJ
	 4nvpvREOutazMu9spsl9EnxKvN+efFDx6EB9VtFGdft+E8GKULXYWTR0VAbgLR9aufoDb
	 uV0NriLOgrklSOnU4+S/m77PsNqVzvIRxOq0IxzRs0/+nV7oExlzbDeYAasP8uux75wk3
	 h7sEceasvRaMRKXSo2cIzFRG657HTvY+QSV9yehfg7iWDSWEheoa1etFD+lytDFTXWCkv
	 seNw7wxzRPC1zh12wnWnUD502nY/uAxsBX1RwXJmBI+zGpXNSl51lgXdM+vAKAM8/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BweV6L9B;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AF0606A320
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 17:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36AF0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BweV6L9B
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso6030341eec.1
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 09:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133917; x=1798738717; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
        b=BweV6L9BsPr3w+WvA8C9XhB54thFNVSXRQeRDz+U0dnBkSon3XWG+n0hcegORwUBgM
         ZpprGY2SF5nrHstZ7zwtGTgR1q+OA9GoWrNcNPScTufYMxsyVrqnnTL5FE4TKqiyAgrQ
         S0PnV6REAZfsscpVzcBkeSfFviJo/XbBraCTbXdLGlX6bRdlgArP016wpy68CpjeYqH7
         gUDO7HAu/QxQZfdEYORzp0tfwrpLrdk1NdhopGNru6JBf2jQTWK0t41t9Tg5NUIGF02s
         WhHpKv8ygsg5MCKaDYkOL9gH9aEa4/ILriq09pYpxV79IN6ikn5KTrVe5FSiswu8SMqp
         9AwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133917; x=1798738717;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
        b=Lc1x9loNm+MvO/lS8xrrznOg3B8ztmEmZ8/IS0MxyLJvok1taTFkvjeKGqBAlp+l7t
         I3rH7bZnXP+iUuU46iFiYf0qRHzHQptfwAGfq5tDoE2Tk8N3MDZZvVbTtAW0Pnprnky+
         EvcqqH7qOIXk++CYZPFLarhqD+0dK6jIxWHE2QzebaEf8W/+8+P9vQAtgkI4o4bL6X+O
         7RXQU06Dcz6XNDNPKAJ03HlJqkPBNPt9SLMR14ooZ5yHpuYuAf0cwAIIW+0HulKBqvGY
         e6NP2tilHb4NVX53PkrTLjn49iEmHGEFUBvylzKFbTZYGUbD46cpReoY1a3vfVlbt7YN
         ZxGw==
X-Forwarded-Encrypted: i=1; AL+hErHrfM0jFRXUu7wZvxidJmCx0oUm6JFNGRG1Epln+1kNbrwPt5xnJSlisdffzDQBATMrpfUwBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEDPJrBvGDVNdf+QiPdPUehuBT0smLUaQ4nfasllvHbN6GSF8u0
	7tiwjw6M0Pu/f2I7Gs5x8sPQWsVWfzmITocaREReq/GVzoQsheYezrv0
X-Gm-Gg: AZFdTZeBB/pp5aX0HsZ4n7qTc/7ZXasBFog/Pk1f/JrBGGoZNVP0NmRSlzVXUYh084+
	p3037irW/FkGKM+Z5YP3eCg78jsVYRC8r8ZvqYb2QdJuwK6MQ/RPa5cq2oulswboRcMpXF9D1of
	VqMfjBLJ14kUkpuwm2j4AyCSbyxSRA4fhksLqF6C/rQjae9/HHCTvExSTkYZL5+ybWzEXx9VCNM
	sjpDsA+CYFZpOvoghv0NozFEw+RAFTOlo423y+LNc+dofetUrDmfPNBy54EOsesnejbMH2pq/hH
	D0bT1zR7tATVKKjoeLeAxZEGAjduwfzg3MftYmiEFUHWwiC683JfeDrbsQuMoLW8hnbAPIvCZu/
	zWls8GQRinVb/ZgiLwdcducI1JFOdNFVUZrvI37L3y4Yhxc5ojcvIs2fey6vPXXFSHLsWGsQJkl
	/+xjNN1CDGPRw8AHxqc7eTbu9jYKqm2tOhMosGT5yIEmWytsCoGUbiTHNSsLxBMFn0HgA5r8iLN
	4jk74OBku8m3UNfbXJ22jbiOoUW4PTsSxeK51iNmgpZI30XumHEzGJAUxZdJElJK+CsF0hWeEHf
	W+bM6hKOdnOWrADr4esGL1E4B9xjp74KFyNij30ZGd/sdbPsYLTWdqb5b9YW
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr8578052c88.19.1798133917366;
        Thu, 24 Dec 2026 09:38:37 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:37 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:59 -0300
Subject: [PATCH 4/4] arm64: dts: qcom: sdm630: Add the MMSS SMMU's
 interconnect path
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-4-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=978;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=PZ9oOWrMfpUH3pd2tHmqB081QmNluUJy4DU5MLio1eU=;
 b=QVnypLfxzMokcWuFU1AP2cO0GtEuXb430aNp8RJJ91DUPePfG9VaBRDWj6OvNg47xvGQoXdc4
 jGK+YoqvqqRCNBM/tgwonuS5IZvTvQauRtUNIh33r76XMAFWQlkK8gz
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU sits behind the multimedia NoC and needs its bus clock:
the vendor kernel lists MMSSNOC_AXI_CLK among that SMMU's clocks. With
no vote on that NoC a Motorola Moto X4 hangs in system resume when the
SMMU's clocks are enabled again.

Add the path from the CPU to the SMMU's registers.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..1f628bf5151b 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2289,6 +2289,10 @@ mmss_smmu: iommu@cd00000 {
 				 <&mmcc BIMC_SMMU_AXI_CLK>;
 			clock-names = "iface-mm", "iface-smmu",
 				      "bus-smmu";
+
+			interconnects = <&gnoc MASTER_APSS_PROC
+					 &mnoc SLAVE_SMMU_CFG>;
+
 			#global-interrupts = <2>;
 			#iommu-cells = <1>;
 

-- 
2.56.1

