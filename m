Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601379;
	b=kBOjY5OinFurlURcbrYw4j1EhsU+91C1hKemYlPP+IHoLBPAmyYYriBy4FGE2QifMuC8
	 AxSwz4AM4g5aUKE3dhMIqj8ogCJy9nldaIrGVV41jQ10Yv41n3Ex4t0zQC3viZctz2zoe
	 +tp8vWfF6zC/yMG65B8+xv4pkS2L4Odu1WQNWt+zBv2GRt9tmwCBvc+Fx2IFS+tFIR3z6
	 V0qEJB1j+lRu3NvFE9NsahXOQsdscOvvrGaYW/BroLc7G4hWRpj3yfRroJeVOSVLyqACS
	 /0CctXg4xqXP61x6fn0QlIwWeu0zbrhAT2ymDbCPuQbgjT7I7vC1Bw6qlcxi1WO8BMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8LIsCQXOdhfHSAmqELksC5agNCnauFNHYc43kO+5M2U=;
	b=V2sREr+A5qkY/PMdFlkfmbRHEX2Hiv3wrpYZHhp8Pokh8Da/pnHIwGrKQNg/b6339HUA
	 B4qs3CsrhOqMSmZwxRey/WWQlDluWyst5JzqaS24aIwl7J0onaS3fTztrXwjsdM8fR15I
	 miYriwa2mXxDtYYDMCkNko0oZG4GyeKgAAJW2E9cXNkf6n9lj0RBK6SSmKfPRKzjVLqnf
	 VVZaJbBe3rjOm8oEMpcpUaP5sbsolGTkBw3geAh6E0IguSDNB/Zx2wpmfuvukklUb+Qe/
	 dlTia/yZyMsF6hsh/sv9OG3D05Gu5fj6g6ssmisg/vTNrQP6KL8Qy10EXFlJprA0Scg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDdfxGc1;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA1D606A331
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 13:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA1D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDdfxGc1
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so520717f8f.0
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 05:42:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601377; x=1798206177; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LIsCQXOdhfHSAmqELksC5agNCnauFNHYc43kO+5M2U=;
        b=uDdfxGc1TZCNIK/vmEUr68QApVkz6UGnDvANkWXMca/m3k8w8TaL14djqh9yISeFYw
         KFK8aB/p6/yeNhRMjzgGYgreipT4J0qDaFX1HJ758CBq/FaldsGcYEDfzcU8AMhhFdB0
         bvoKO4Ah7c/rMSYEqejtYvDwLpvx/QNh3OEwc2HkJ0lf+Lmka5BnmgxqTD/zTtYgDxFA
         xI4zEhWvef3cgTOPxYMttzpJ7eiMdL1mwBMCBxBlMP9H7vEL/LH23SZfHXq0Bl4Prgnj
         EZ6OGrkIFnt2If9xkJT/RuW66uDbg44oNTVicCsN0V9nZ7lphBZiI/TOqXplQnRXZXI/
         bl3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601377; x=1798206177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LIsCQXOdhfHSAmqELksC5agNCnauFNHYc43kO+5M2U=;
        b=bRSjbpEZonUMwc9lgzQEwW4RfzG9+sUb2hZylQiTSZaKu01rd2iBGEWQptB+M2AEuM
         DYphmLz9+uWzPFDFzLxoNMs40H8mnaQX72baKSXyYF0a/BfIbN8Lco++akdD1ONhxKzx
         EtQcsYMbG047GeGMWzu0+Ymebgm8WeL+PQKIfPENFRlNn/ftkWha7JTGzw/2Yhnq3IAf
         4iarNVVr+MQ01TgTpidS1AzcBefxxgYSv/CU0kvHFxCEWuIXyyPQZB0Nfz43r7INPok9
         uGZVrQAPf4mpAC47PPyU1HDT46HxvK+G9EYyPxSGujOn1qQQIjdvwadXX23wpsuP7YYp
         JsrQ==
X-Gm-Message-State: AB4q+uFuEgm76uhkSqQKZOpfLfgrrC85Mv7gzK1TFLaim7lDuQEPbe2C
	e+4UElUrENI5nFWPNQg9wAy7R20eyX9Hk0fOYJy/1pBEQm/3Xw16xkuI
X-Gm-Gg: AZFdTZejMLBJ9u8+84beqgh/dmPMiR3AKScGDN41ON80jBYY2Q7xlLXtYDypgTyCA+l
	Q5Qo9wrFsk3V9aqkfSRrpqirHAcZP+edDg26dKMcHqqy/bIGxH8Zwm+BnZiL/9/ae6rstHUMjLn
	86zYlJZn5vDGlmGq1Yhj4VrWwsqN1LTQE5KMnHPIZS9qnzPAxU0Ast4YWhBlrsjWeSGYNulbFuT
	G4ab3SbhFDzPXG8tHoIk8Mss5O3lQJzsEa/OrHkV1VNLbAio5bRe7YzrChwkIBGFXSfjWuZHQJP
	Cqo0U/9bS0w30megoR9nF7/KJejR5arMBSpHL42sTGhM5+UYaEp1+CCGa6sHULvDvsgyoQc2wPJ
	f1ZylzSwySgyV/06Hhe0oKKC8nowAgP/Gz4dmXYv98KgupocvOMkze0GGeuwAtLpev8vNZ4NQMs
	hfuFm2u1pfe2eqItd/E0Z7MmZZCqlfY/+S2+O6KoC4h0zhcB5Ae7lwOk9pY42kjwRwDVeggE3cL
	bvd+/wJIMkAmzb8QSIUWQz+myby/x8GzKm6O/K9eD92AVsd2FftTWxW/LUJYAZlqdLUB+TYD+VP
	U4jr6IqTPUr19+upeWe5ofaeQlbFQ8evUT/e86u6fGdDm+tNeMf/DLq2Z9FbB0FuMixM2zmaic1
	yk3KQ
X-Received: by 2002:a5d:64c3:0:b0:4ea:3377:7c98 with SMTP id ffacd0b85a97d-4ec1de5cb07mr10109009f8f.31.1797601376949;
        Fri, 18 Dec 2026 05:42:56 -0800 (PST)
Received: from roman (213-225-8-27.nat.highway.a1.net. [213.225.8.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm10468968f8f.56.2026.12.18.05.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:42:56 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Subject: Re: [PATCH] iommu/dma: honor lazy TLB invalidation in dma_iova_destroy()
Date: Fri, 18 Dec 2026 14:42:49 +0100
Message-ID: <20261218134249.11813-1-roman.stingler@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1cd58bdd-88f1-4838-b78c-37972f8b5624@arm.com>
References: <1cd58bdd-88f1-4838-b78c-37972f8b5624@arm.com>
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

Hi Robin,

Thanks, I missed Marek's series, my patch was an independent duplicate of
the same fix, so no need to take it. a0aa8306adbb it is.

FWIW I built 7.3.8 with Marek's v2 on the same Snapdragon X2 Elite laptop
as my numbers: 128 KiB QD1 4172-4331 MiB/s (clat median 20 us),
128 KiB QD2/QD4 ~5.9 GiB/s, 512 KiB QD1/2/4 4933/7243/6989 MiB/s,
1M QD2 7788 MiB/s, same as my patch within noise, and latencies match
too. One extra data point: 512 KiB requests (the MDTS cap) are 25-29%
faster than the 128 KiB clamp on this drive once invalidation is lazy.

The kernel-doc smatch warnings kernel test robot reported belong to my
version only (the kerneldoc comments over renamed helpers), not to
a0aa8306adbb.

Happy to add a Tested-by if useful.

Roman
