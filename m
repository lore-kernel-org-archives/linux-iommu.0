Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976239;
	b=iSl6QRmCCktAawDhniF8YBMUKE0h13DwQtGQHkVJZSyaqit0EoXwSgEQEMQRMoiZCcrY
	 LlKYDku6RRoYU3eOgecKMw/TbCrioUwHOD8HEMFsYRZfa8TZK3I5G4Ib5tCB9hZd5+ZIn
	 N0Gg5+MRbLIL2YeU+fzqOsTicwzPWiqqpP8zenaKlRN7S2/JvMKpw7yPemw7rekrD/5Ql
	 nNXPvKN7UxyNTJdkd3yb+bgtoAlOCHu32EMjmmZq/f0u4pTuX3zez7kAVfFAEYEFq2G+h
	 BNvtWKtTKO6v6sN9IJlhOZTehLfKnCXfT0M82ilIUrigAk51nXeS0ZEU2qPx+EmOAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976239;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RuPbNL9AS+vmwMMfN15WZCaQ2EWsnd/0ORcHhC+eFjU=;
	b=nsx/tdtskbFqaifeDw+3Yv4wuq/1Oz40d3ukX5dPMPSl5rgGL2xCYbj0AjJpX6IzZV9Q
	 uAVFDay4q6ca7IxS0fiX29ydzTqcVnnlxafL2MWPWK+1YnuDA/ddeN7sorww8Tl+AHse8
	 d+l3tZKVBCJk6yg/EMd9NU0bkqAA7eOCNAhyqMJmf01CSSp/gBahsdt0tGKr6HMde7j01
	 eFvFyCqWA96MTvLtJ0OICxOVP4F9WmDZxVZodlAnisVIhEpANaBq1rePiSJjikUqwH7Ep
	 M08naO9jAZEFq8/Jy07+rIPmpmAWNHf1GgfuwBOqJc8ty3U0a5wNbjW6VMS0cGLaGHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABEB5606A31A
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 08:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id EE4F3244FD3;
	Fri, 11 Dec 2026 09:03:50 +0100 (CET)
Date: Fri, 11 Dec 2026 09:03:49 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Vasant Hegde <vasant.hegde@amd.com>, 
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, iommu@lists.linux.dev, Alex Deucher <alexander.deucher@amd.com>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Subject: Re: [PATCH] iommu/amd: Don't force identity mode for dGPUs with a
 ROM BAR
Message-ID: <axuuWEliOj0tXFeZ@8bytes.org>
References: <20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com>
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
In-Reply-To: <20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com>

Applied both patches from this thread.
