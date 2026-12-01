Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111279;
	b=Mkjlf4tKeySTVxRfGfr7iz1SK1m9Fcc4mCURQd0iggGr5luk/59BTy1Vzqddoaf6GRbg
	 0dgNdcW0DX7/UlQxYiUZy5CQKQ89dnICGDK2NTUtS95De5N+ZGxATt5qOUPzAc3BcBThP
	 PIsmohCxmp1XPSv/HE4mos62YWxa7We7d/hOBwfEeTwZDdvTmfIntxNgr9aQUVGg+rCxY
	 9iBokMGCkY+NQ9wFG/NllJwSRdopOcRIEIumEae+rCHzb5HvSC3TqIdx8PNIqwjrUu5Qj
	 oJ65yJVosi9Y/AATsBJ++g3dIDg8FQnd7C2llQkxpGwZxS8dVm1OnvTVNs2vGpyHTQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111279;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JKtJSDjmZ3F9bedeo/Tw3zEjquRxPcUvhJUIk7RgxlA=;
	b=EbtiNbGjbDZYAe4IN+7dGnyIHN2h7nOAPU4PS+6/O1r7etXmZlLAFg+58QEaK8U82LfU
	 IPyhGayYR1QJ9TSQed9GGXeKMm8WmW5ASGWRjp273mWOdGgibdTTm6b0VMQGt3ciIX9EM
	 HtV6JyW5WFZS48ZTB1YYANg8bGLvTlXm88U537G8Vu3TNw+mXu6hlHPHwYGPFgkg5Z4lv
	 mkRRVjqRToZZ/ECj3ysEijTDtKoV6nZa88CyxgNI4piB+f6BecF8tsvjSDdi40ILBhFGd
	 8ny0ZyNGFGdu+PQTUURJpEGNKS1UGbjEIef/kMVoSqVg94+S5ZvKvk8kfTVWijFKOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tFmTeIkH;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92B4C606A32D
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 07:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B4C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tFmTeIkH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=tFmTeIkHon8nQkLf+hCXeqBG0URrPGXlWmDarzkHc5VBDs3dj5Qdwv6PBpvm1Iqc3CVH2cV7nMEpN
	 3eMJPC2XzCS/kTk0YmlDxB88yXVqw5Wq8ttkeqxST6LgeMqPDxsFiLQOfUrfH404kY3m2852qcPjeW
	 p5AmL76f0DVFTb4o=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b0e7ba56a7-2423c;
	Tue, 01 Dec 2026 15:47:50 +0800 (CST)
X-RM-TRANSID:2ee46b0e7ba56a7-2423c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b0e7ba43b9-15c37;
	Tue, 01 Dec 2026 15:47:49 +0800 (CST)
X-RM-TRANSID:2ee66b0e7ba43b9-15c37
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: joro@8bytes.org,
	will@kernel.org
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	robin.murphy@arm.com,
	heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
Date: Tue,  1 Dec 2026 15:47:47 +0800
Message-ID: <20261201074700.1867-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261112021845.1867-1-laixiangwu@cmss.chinamobile.com>
References: <20261112021845.1867-1-laixiangwu@cmss.chinamobile.com>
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

Hello Joerg, Will,

A gentle ping on this patch, sent three weeks ago on Nov 12:

  iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
  https://lore.kernel.org/all/20261112021845.1867-1-laixiangwu@cmss.chinamobile.com/

rk_iommu_of_xlate() takes a reference on the IOMMU platform device with
of_find_device_by_node(), but when the per-device data allocation fails
the error path returns without dropping it, so every client device whose
DT translation hits the allocation failure leaks the reference.

Is there anything blocking this patch, or does it just need more time?

Thanks,
Xiangwu Lai


