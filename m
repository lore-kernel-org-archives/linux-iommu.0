Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030183;
	b=lKutfQ/AEh10qaToFD3NACAcmGu+IB5kunce7Y6FfyNbP6RBaEnZTxttuY5GOmvHsXG3
	 WjF9RrtEat4J8dW63LcXx+J0Q7ypu8/0FR6Yl6BJrmw+eFmnPuzsOGfBfPoxnHzLPYKsO
	 vcJJDdrfVl37OGQ/T179JryhCwj/PfMitG6VOMsgY4MSBy3l2bWaa6hPFlx5MGZYIdxSc
	 BlSLCMidhlMpauIM44pa1y3JN3yzpDXJVGXOAnXv990b791S8F6aeQsfRqS5k/4SoWzWR
	 DJd9LrPNtiFSuxNfmzrqGVCjAfzxT4u3hevStSOuZVieVXFwZg4CYp6fRCaN2IfTlDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030183;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=MP3QQU69j3sngyDLO3CGy0ThxVuZj4V1PGALY4K6pN8Jnkm51PMHOu3K62XIvJawU+f8
	 3fdQ4tpfTJYOdsV7qt9WbWeq6T6Wg2Z/8TyQ2VkVwKa/EF+KcdKZJJOThubXRJbu+4L6V
	 L05nuORQCUXOJgpdEOSUl4ZkstkBG8/YiQHdhPbSLBROAQCwj4+jlVeo3LZ4ugM6zH9F1
	 lkrpBwRzP1akMjwgWKO11Qn49O0f0W+aJKQMt4jhTHe06X/eYpN527CquzfbdSWsDSx6e
	 NzkaItS0ZpvLl4PKcQ+E597kotSnfmzaLJHordcuyC4DwyyKAmS1PUT8dtUYhQJmGnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1390E606A32E
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1390E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 4A80624282A;
	Mon, 30 Nov 2026 10:16:16 +0100 (CET)
Date: Mon, 30 Nov 2026 10:16:15 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Will Deacon <will@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	"open list:IOMMU SUBSYSTEM" <iommu@lists.linux.dev>, 
	"moderated list:ARM/Rockchip SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"open list:ARM/Rockchip SoC support" <linux-rockchip@lists.infradead.org>, open list <linux-kernel@vger.kernel.org>, stable@vger.kernel.org, 
	Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH] iommu/rockchip: do not walk the page tables of a
 disabled MMU
Message-ID: <aw0-1_WfLFhltasz@8bytes.org>
References: <20261114133738.52817-1-tanure@linux.com>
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
In-Reply-To: <20261114133738.52817-1-tanure@linux.com>

Applied, thanks.
