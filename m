Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283119;
	b=Utdr8Z12+7OPWzTkFZ+46jdouGtR4/EuSA0c5kw+VgadPoEQLcei18ZGA6SyY/ONehqS
	 MNDu+DESjkfsP6ZNG+AmVgNv69LphZX5n3+77mBVEN52egLiFgGXGJcjo4/HNNeWzuN4R
	 we2isprxSHObzn0Zekf9HPJBoYtILXEMu+trXJDWVG0O76GyILNVjV/Ap1KfV7A9BTLPl
	 7fetn7TT5U3wKOVBHtYuaJYpLTok7A0Tv65ftNoy8cum5jNfawCwCEYUVXV84HBTe54T8
	 11bYUv0DIzcRrvq1u/Ss6yzj4fnlss+57Nqhr0BzxSb02CWPlVoqbtK2tjZTt2k/VgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283119;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=D9TgPWWDyAVSubVV1fKtRMZMomYWYFHpxVG84t+YuITKP/Qs6wBxx58JGIHjBoqgF/2H
	 0l5FuQQvV3JuDpO9p20YAjU9ovEZ7n9myyhvC2hqsOmgRlnkmTxaMvcazbHNV58oWhEEo
	 Sy7MpuSpY85lBYQPhOhwuMwY9BHsAp7q4td6Bh0sAkj37MrsKsDuMPJoagJt1Y8sjvs8u
	 J50TJ8KbWx30RlLw8Cesg6gbiBSVk/sqWBn9fTFj8NTJGiz/BcXM8IPNj3Vq0EYdsfzNl
	 5kj+Ca2pYfnIhRC8knUBH2U2GEkhAQktxYoDA15q6b9CoBZaxQnC+vru7qUA1oGBEGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5E55606A33A
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 07:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E55606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 3F4B3245923;
	Thu,  3 Dec 2026 08:31:57 +0100 (CET)
Date: Thu, 3 Dec 2026 08:31:56 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Koichiro Den <den@valinux.co.jp>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Magnus Damm <damm+renesas@opensource.se>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Marek Vasut <marek.vasut@mailbox.org>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	iommu@lists.linux.dev, linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iommu/ipmmu-vmsa: Keep shared micro-TLBs enabled
 while in use
Message-ID: <axEa4E-P_C9S6zkj@8bytes.org>
References: <20261105024910.1879230-1-den@valinux.co.jp>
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
In-Reply-To: <20261105024910.1879230-1-den@valinux.co.jp>

Applied, thanks.
