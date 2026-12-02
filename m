Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193388;
	b=FpgUQBZWdhUlosZITXCTrJwsfuUtXNW6Mqye0Ws5qrezDGln6cJHO2M/wAXVT9y7lIpC
	 RZZwtW3KbPEs/unTRAt70/A/DuqB5yJyVQrSU/6eeRhpte3yRR8+Jhmk0Efm4kRgExmmC
	 DU5PhntHO764FZfsC9ONE+w7lqG8j7DEn05LRvcTmK9wXU0mrc1niNw2NpQOqqxsWD7QO
	 M/6vINc06G8kndcH1sjTq1eSthIgPjxPOuCn7d2CD8RhVZxPuQ4Zt2VklzcrWixvuWr1x
	 jxwiN6Zq+NXIOtKQA7HU/Z4WlGJ/W0PGYqQinhl/DZy8PT3NdjpOF4V3a9sDBUKZImg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193388;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HyR3H5lL4Ow3bL5HjIF6iiOeplLVSzd89nLh+7Tp3Dk=;
	b=hRlsP0u6jU4S9BR4qjFAz8wGI3YbPL77CzANVwPoLOLNvtKSvhKODhu5pCHEXprFi0Sc
	 A3JXnyD2dgAmtTrirh/K1yOIm4i1CaiWLjXNbhCEsDA1DTJWooC2sDeIT2jA1w5Cb8mlW
	 ysUbEpe9nxR72cgVfh2CcRj93p8P1rN2Q/HGjMymsNhDI04OQmEZe+0YhI6Wz5bI6HGif
	 cnf1t8R2gQjdcHUU8U6AQduUOdm8RSp0A6mnkPDuwIyRvIq/QmGRqhrgbry5n/ukYqks0
	 Km7Ul4DufASCKhhNNGdP0UP+md2+/dgS1ZLSsmPvrtHUazT2tdvBvpSbxo9/JfLmzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=NP+76yyQ;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4784C606A330
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 06:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4784C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=NP+76yyQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=NP+76yyQFdJ8sn+4fi+3i34h4w83zJ/akRsFHkZcb8LJacSPSVROJJQ/BdjThjYYaNz9zJy9PEM5R
	 JNwn7eM0CprUpyYKhU9u9Xv793r/wwa9XiYd98hFaVIv92HCctfCd0A8rRlZ8f61ZLMfJGI5BBaXvq
	 VonNBST0Zbe+MApA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b0fbc66d0c-89f69;
	Wed, 02 Dec 2026 14:36:22 +0800 (CST)
X-RM-TRANSID:2ee56b0fbc66d0c-89f69
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b0fbc64f51-3ab65;
	Wed, 02 Dec 2026 14:36:22 +0800 (CST)
X-RM-TRANSID:2ee46b0fbc64f51-3ab65
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: joro@8bytes.org
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	will@kernel.org,
	robin.murphy@arm.com,
	heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
Date: Wed,  2 Dec 2026 14:36:21 +0800
Message-ID: <20261202065500.1867-2-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <aw6ik0vXBxSmpMBO@8bytes.org>
References: <aw6ik0vXBxSmpMBO@8bytes.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Joerg,

On Tue, 1 Dec 2026 11:34:34 +0100, Joerg Roedel wrote:
> The patch does not even apply to 7.4-rc4. Please fix it up and re-submit.

Thanks for the report. The mismatch comes from the treewide conversion to
the devm_kzalloc_obj() family: it rewrote the devm_kzalloc() call in
rk_iommu_of_xlate() that the v1 hunk used as context. The leak and the
missing NULL check are unchanged on the converted code.

I have just posted a v2 rebased on top of v7.4-rc4, with that hunk
context adapted to devm_kzalloc_obj(). The fix itself is unchanged and
the diffstat is identical.

  [PATCH v2] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
  https://lore.kernel.org/all/20261202062923.1037-1-laixiangwu@cmss.chinamobile.com/

Thanks,
Xiangwu Lai


