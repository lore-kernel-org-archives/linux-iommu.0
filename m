Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133911;
	b=DQJFd+zVNaLWktuxOwS6eudmvY24mndqK2ghUAhNULSaxbYCIApBN0WQnsXAcMYYntuV
	 +5DUHfYRHxOuhNv11qyms11EBDEPvYa3OCm2bITK5uFWOqCPala9VIaPawTGxHF6T1bUT
	 0wIpbdYhvO1iwTlpSeeFJxVKGhpH6sk+oeyM+7auT1/vQ01GeRwEaagGHUoJukQytHBBR
	 gPAVCMVHfclvGIvISEYbCiT2KWl4rdz6Ky5pkFyDIu3SPdLXHvnjSh2QrPmtAcgK1OhTo
	 qGrC6Ijv3eA05QwC086RWxb9OJPw3wHYRuWXAtYYrWi8EMVP8S7fuxYZSLbFe3HPMBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
	b=kzWzK0EQme/4TeVk0sj/W1xaZOPPdnmZK/pczW5eZcnH9atZurlOhkuvNd2/9CzW6CT8
	 EAWPfGCyBTwAa8qhB6wsUa0ok/AC69YeKKuRP45CkaPNH1DyIiUqo9hZyJXGobNHxIfYN
	 Tc9lqhN8SMz+1N00xfa7PBdzOSfo4V7w4GkTqDGw+kPgKlkj0xko5xHKn2LDa50Wz+b7G
	 rc8O+bFkq9ANZAzfc5SDUeGySdcdywvY1rajJBebYL6ZKPlR+rFLOg8BiIFga6uHRrPIj
	 oP5sQVHAMVwQ6uswIJuv8LNIbmWSHJby4unMv14wYgNfL4dy9tmsu9ZKi24pHtGrSUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtWLzac7;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F034606A320
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 17:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F034606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtWLzac7
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so6893223eec.0
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 09:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133911; x=1798738711; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
        b=MtWLzac7VjfBqzSgYJe4EY/m+/1DMt7p+v1BM6RfNGTRK+M0zj9qiMguflGy4uUr9u
         Uas6LSlpTEtXlqJ9KAqPpo9t2bSAkiC9775oC5HOy4LJ34mBp7NB2Pxu1Y/U3BLNcIQf
         2f5Dg4m0kG439vqOAgYHmqCnMYOYrrikYwS7a9HJzznDh+PwCnQ+bhNrLD+OfQgs1HhM
         GKUFZMmw3Uya/jDIeFf3KLANrTFDaTnEqrBQhkKq5kYh8L86F/7BwrBZD+idrnv2a1ge
         uWAMG1ynETYyRPhCjjzo7YILGnyckK1U1TNYo09l3sOWobw82MHRieay7aLpvNyiU0rL
         yDiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133911; x=1798738711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
        b=vOZy1Xc1KLBndVvpo/kWlpZUZ9hu10BaoHqBC/zkyDfb0cxoictvpzbpdPsx2t284I
         FXwluvt6qgK8kWAMZK1tLIIdoYjKKQoxiXuSLXGcqIeO3njSqQ/TEJXC3I/7wrxSuGt2
         PDO0v9iZrg7lTnxfgx9n1wdyQbdzf8e4I0JfIkAOC4/Cgj2LINUxH+2D+S04MXpPJcX2
         r4cik3jzzxuZqSLu3Og5FHTVG6Gyqi8hgj5MqeHvFuq/65t6o3RRfZ6xz7T4uPnoEg+p
         kj5lAQr7f+7X+6IWKuH0BeJjQbDhTxsD372YqTEsIITvXw4VoMbuTG33Vl/OQn+otTEe
         0klQ==
X-Forwarded-Encrypted: i=1; AL+hErGBZn/3hEH7Rcl+/J4pfIWfWtwknzhrxLwJ6ytkyrNhKjg+R13zPlqoWYHm5PfkXL2Rc/AYAA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEq8xk49Ku5AKTpM0zbjzO8pVCUQVwkvkL9/uxnw7Eca/o7yt7a
	HMwhtLSagC07HpEufhWHhbVEgELHrqlsM75fSSywAapDEFy6/6BTJr/d
X-Gm-Gg: AZFdTZfxczjWhfWyAHoasStnFkgMdKmlKQOS95LJSRv0t/MrsQzBxAhebvkDY5plyDW
	vhye6A0No461uXEphveHqTnINhOQ8VqFem3pPiim+6ITiLjKLZoCc6Xa3Es/o6XisSypZQHvKI7
	5tFe1UIHRUeiHb9GL5zUs3WRWs2nuGw3ULRMf0YmEBkWSGdOlwn6XMG4WPYJwtaKSnKFAm0aZLb
	gR0pKBruoDF+ijRxPI52LVhUyKpkD20f2Fo8FuQd3dDMaWXhejZjElFg6VX3LXq5QqlWlcp8ojx
	5YVMnxczPePdGclUmqFsc9MhmwxAKYrMFUKKDsmbTxFz3D/ctVrmhiYVmYuJEg+vQvNL7vq9Q28
	sZYvAcc3gNgbz3fG+sxsNNg0OPCYQc98By0eYPBQTJdKr7vRYHm4zDk199HrnlOeP5RuqoCx3UM
	ngAvpsPUFTsGr92ZfBQ722KNy0HOFn8Whwlxl5RKuxg6QTjPpzH+0ax1oqYBwkRGUtIS7tQgH8v
	b6Gfwq3kRV95klE0UlhBh3e0/cz9eDMKwQonMZ4c9ig5h/yxtX12a9WjXGM708QYQ2IVkhmN3zG
	WS5VJ9ifewDPdnDbaFckfKDi28j5OXyDnO0oxLtgd+Pfc2kvWVbG8KmjM3zc
X-Received: by 2002:a05:7022:b197:20b0:1b7:7a81:7a22 with SMTP id a92af1059eb24-1c9b2109fc9mr8253473c88.2.1798133910615;
        Thu, 24 Dec 2026 09:38:30 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:30 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:58 -0300
Subject: [PATCH 3/4] iommu/arm-smmu-qcom: Vote for the interconnect path of
 SMMU-v2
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-3-59eb5f9fc6d7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=1546;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=TbWCSZNHWV10pDJB9P79nSFBkd0nWySjKlWDagQ/+d0=;
 b=+rRJdOdEn9BAcjgWG8mUVKVzPEJ8bnwj36M27TDQ22x2UNTfacAP8j6lJ99dfLPuNfXw2Qi/B
 8tsgaoWzqO/Cer8WI5xTwt3rL7OokZfcO6aCZI663PqgrUbZr9Ak+e7
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU of SDM630 needs the multimedia NoC's bus clock, which the
interconnect driver manages. With no vote on that NoC, a Motorola Moto X4
(SDM630) hangs in system resume when the SMMU's clocks are enabled again.

Get the optional path of a Qualcomm SMMU-v2. Except on the Adreno SMMU,
vote on it before the clocks are enabled on resume, and drop the vote on
suspend. An SMMU with no path in its node is unaffected.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 106dfd4032c8..63bdaec4235a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -687,6 +687,8 @@ static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.def_domain_type = qcom_smmu_def_domain_type,
 	.write_s2cr = qcom_smmu_write_s2cr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.runtime_resume = qcom_smmu_icc_runtime_resume,
+	.runtime_suspend = qcom_smmu_icc_runtime_suspend,
 };
 
 static const struct arm_smmu_impl qcom_smmu_500_impl = {
@@ -805,6 +807,7 @@ static const struct qcom_smmu_match_data msm8996_smmu_data = {
 static const struct qcom_smmu_match_data qcom_smmu_v2_data = {
 	.impl = &qcom_smmu_v2_impl,
 	.adreno_impl = &qcom_adreno_smmu_v2_impl,
+	.icc_init = qcom_smmu_icc_init,
 };
 
 static const struct qcom_smmu_match_data sdm845_smmu_500_data = {

-- 
2.56.1

