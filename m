Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032715;
	b=5V1gS3hGrVk4imO4dJqk+p4S057mwf7Gmz8K8OGX6hS8Vw5uK/GiFlwZGnxneAmJgIlC
	 10kXzSN7AFTUheWz28yYhnpjEwhakOhOt1HWrZ+ZqGEBRpqUz2kN4PKvZkK7LYB6TzPrD
	 NuipcOHVVq/dfar4d8KRrxCzI6AhWZo5T7+u/FOqev2iUJBwu52j1qqorweEcX6hzYixn
	 AIElYYjgtNk5oG77QvWpIs4d9CE2H1GFkJ/7OSaa/uQJuTFCbR9Rcsa1tgdKmiWtsFP37
	 UQGyvr3nH65Bm+DFPa7HA4G2HrPj9xPEkAgThigedFRR9prOV62cdjHJzRTuHt4a1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032715;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=wzGk1i75H7twRCZ/3PFKVkuM1Vl8mt+EQokRuGKxHjj/aksIKT6zZ1v+rlUtC5UiLXWS
	 l8QuBBuVYu1NJgZOBRZpzYZdiiu1OFNsATHC74yJA+jJhg1Ls+Z+3ibo1eacss9lmxy9U
	 ORPCROaVLXCGBKkb18sMWaGOEwVOiQ5dSAms7EVDcz2LV0cjXNJ8kDbKBxTemN6LJMcxV
	 2FEESZ1EJTND8xjFKHIY25L+I0l3qI+iYmS8AwMy7WhKrFoQpeJVSP5FSKAd7kEQihzot
	 QkWmtxVAGEWw7+gSEECmwrfGWpMDOS2/TwzSqQEFhXbyXXfSQjU6jAggxERLYHemb7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 960D9606A31C
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960D9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 1D9482455F5;
	Mon, 30 Nov 2026 10:58:33 +0100 (CET)
Date: Mon, 30 Nov 2026 10:58:31 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: will@kernel.org, robin.murphy@arm.com, timur@tabi.org, 
	alex@shazbot.org, Varun.Sethi@freescale.com, iommu@lists.linux.dev
Subject: Re: [PATCH] iommu/fsl: Unwind pamu_domain_init if registration fails
Message-ID: <aw1IvLAIBRJ6y0Jb@8bytes.org>
References: <20261126094938.3900503-1-fuwh1120@163.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126094938.3900503-1-fuwh1120@163.com>

Applied, thanks.
