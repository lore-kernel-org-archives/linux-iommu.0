Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507929;
	b=rwTEfLRj1rojvA6rY1ZrPPl2Ckk+AaeDeKCc/jg/+ybdwSLrK+qcQCskfB32lG0Cttzk
	 AvIMc3ZcYMibylfIw9+2FXoInOhaFJ6bO/c5+C5gnKQ7ufDONV3Zq2HYQG8bs025Mxys0
	 XyK/kJN0Ni39UTyQ4MfU0WhhdYkLXUX5XG1Md89/NMfMxI+QwktKRJre0Q6IBm2vW+bx5
	 5EmpsWD/UuqJA2hPd3wfrN631yPF2MVIAQJfo27FMUNETYwfnwk5s/nkjUdAPS7/Gh6fg
	 s4QmpAm3eX/DxV8pcN3aqHIeOXLFzCxy3nb8vPOm8Uf0h6c13zIzg3cY0C+SLq09J2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
	b=fYjyTuijtMFv2WYBt8KnyDyLUGIrGp4eULedix8aVxs4++ToIhQO/0hyASr90kcAGWWp
	 c31vX0wBueayv69RZX30+Hy76U+FCCbSM4I1XF5PKvznwZwq0hpw0C9fqzZbDKDkn1kRH
	 P4tRU8U93C+Q6l77rMbWns9rbOKLU2blFsAI2lcbAsua2joDMmKAHPMwhgZ5iOIuSfSjq
	 fsBsCVZziIy/CafpIjKZFo1qTKmVOZM2twdblq+16t59bKT99UtizTJlfPUCRw5AJ2eEd
	 h77IsoQFlgOB2v2pqfgjf+DBoOvLY1mGII6Vy4shHUb09Cin2tyxHj83TPK6spr1J5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aolGCA70;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11C5606A685
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 01:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D11C5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aolGCA70
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f242854902so4012650b3a.1
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 17:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507928; x=1799112728; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
        b=aolGCA70+10XrdiLi/k7VjBEKsVnDVIJNRaC8rfwTZPy0MydHaXrja1OQTta46BQuv
         wuLRktFM0cvFQO3GXfiiePd9qyTkjG4NZg5gwo6eJl3JBFarduq9RE6TSoBlKJTlGAS6
         mbv1Rk+bG+74m5bT3Qsu9sxMdRF6s62f3P4S/xuy/jX1gTRSRRbbBcdRLmCub43K3gFu
         HyFbPmixxTLiWe7cWUi2CX6PtRvxxoeGgevfTrskuVJ7mej1bT20yCBMCXyonTUaqCVI
         7JapTOpG+oJvy87uN3VrHctnfxWMAH8DMCZAOz2hzwvOxoMZo0GuQP1cKOEHYnN4qsGu
         IHiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507928; x=1799112728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
        b=N3m9U6hasyv0pHDDoMeNHHeS0b+bG5T+bazotK1KetL9mBUYtbgrdbrE6qARrNyU78
         MoKdLXBaVZqTfTmgit5Uz8LJFFQWZ8R1l8q7s2c/5bLE2ybIcN3EqW4w8koE8ZEO9vQz
         ml6F6I/SnizGqkyjInaDCJ6nf3z/VNBsldyq2SPaf4mrGufXG+93+ff4Bo1EREYKH9ZC
         VnACK+8LQg2sUOIuRoYqFAElVZC1+8fS7IeUpj46dge57vOd0XObuaAcjzyCLUlDIHgS
         8uN20kOlh2EKSljd+lHSH8YqAoucH6E+TzRgEbR6abWNV+cKJMKre17uwH8L5zX9KSB4
         xoLg==
X-Forwarded-Encrypted: i=1; AL+hErHonoxWxcX607GgURsswPG4F6df6vi7cEj0Y7FVkFBIzi5lLyCP1DzvouQytNjivxyeA/STrQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF+zzJ3+rpVdmaX4/nyrjLUENzs73bZXjaKd1RoAxyBIj78cWa+
	7pCnF4IK/nHKWn9Oyi7q9IQy4n+VQQa3fL/9Av9SQnHIk331ZgDkKKVC
X-Gm-Gg: AZFdTZeQbZ/Lir0JgkX96LRfE5OGxAQc/pFodEL+NgHBcAAUGr3/TGIluTJocLR8frd
	J7stvuW1zLjE2XgtbobUTONq7wqJ8FfSZ1PAVRiuvXvpo6lMPm3lUKpZ9SBAxcTF7viFcQf1S0D
	B3eOMZ7IIcDU8RTbUYo0w+r3caNIsQTvfcg+D7XKACKuh1gRwWjg0UP262hI0RxzlcbjLdwVLfN
	WpWddXpypiwnZxyUAa7XfV32p15B3Tiki+++1KsKR7MnuDMY5TXe3QZDLxE7cj0eqXd33zqnEVy
	pZ7cd//HitgduIkGyUsBK0498wJu5UIoPcv2PvTVo1F8eev3rU3f2aSJEoGhj5ghC6H3vvgOZM6
	k+JAa6kZ4xb093/KcutL/x5a4U9cAFp4mHN4cvvNlhwY+5pOOBfGyndParYkmU8R12VqM7ut92z
	J35oxbQAJmdHGqtMgBL/JpTpCUki8ZyukV82DboVuXQiD8kMI5bCuTCYGpv9GbwyyerZNCPMG+g
	5zKF/OXtA+oGTlZ0NzIYqRehsJIujyvKBdsjaeb5PNJI1Rf2eLbVU5kGRKx92yW3kRegyXayry5
	cozaNkVmy7yeY5t31IWlcUuIp/0r0amFXDuXhOseEPbeOii+kFbPhYUMlmA3C/2Prck0jZ1AR+l
	axkchdt9sLd1nzG0/DVzMgRKYQxVV7FjzS+OisHRw
X-Received: by 2002:a17:90b:2dd0:b0:3bb:7ff4:1e17 with SMTP id 98e67ed59e1d1-3bbbb4c8c65mr17363794a91.38.1798507928053;
        Mon, 28 Dec 2026 17:32:08 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm43685263a91.15.2026.12.28.17.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:07 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:43 -0800
Subject: [PATCH v2 5/5] remoteproc: qcom_q6v5_pas: get_rsc_table is
 optional with iommu passthrough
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
Message-Id: <20261228-mica-adsp-v2-5-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=qAMM3umUTWSfeboUk81eSGO8Cxay6LlGHWcZAaTZaXQ=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP2COyym2bde2yYzb5pFMe+Nd7rrQp8d/22w01B8P
 7f5+pznHaUsDGJcDLJiiiw7lT5/DcwovHxHuHEdzBxWJpAhDFycAjARxVBGhnXWF1fa1+/nOfHG
 TGfi3dvhNbmJ/s9YpTNucr2arVXH/oWRYUPKTel1Gkl930TnfbRYMEOzmHP1ymrmPYlKmqZ6Lx5
 pcwMA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When the iommu domain is IOMMU_DOMAIN_IDENTITY, q6v5 boots fine without
get_rsc_table. Clear rproc->has_iommu but keep use_tzmem.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 50c454ba466f5..a54a5fe11afad 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -953,8 +953,15 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	if (rproc->has_iommu) {
 		if (!qcom_pas_is_get_rsc_table_available()) {
-			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
-			return -EOPNOTSUPP;
+			const struct iommu_domain *domain =
+				iommu_get_domain_for_dev(&pdev->dev);
+
+			if (!domain || domain->type != IOMMU_DOMAIN_IDENTITY) {
+				dev_err(&pdev->dev, "PAS get_rsc_table required without iommu passthrough\n");
+				return -EOPNOTSUPP;
+			}
+
+			rproc->has_iommu = false;
 		}
 
 		use_tzmem = true;

-- 
2.98.0.rc2.307.g244b56dba8-goog

