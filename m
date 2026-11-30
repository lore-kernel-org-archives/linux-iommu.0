Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033417;
	b=BED4lrd1uuEC1kGuOCB8f0/lbFwzLcreM5DNU8e3G5f4A8PPnKnVQGDApDPZhwaxR6U2
	 NF3MBW+TvzQIjVYsWD93AyHSQLk78goKD57QqRzgM1c6ZM090kUpn01rdEQaW52LHdUEF
	 xXpuqSUQYWdGaztQjIJh24yIDtbZN0JD5opEzkmVreaTSxRO9imMymT60iu0AO8gHtHxx
	 crijv9m4vLekegaWN2E/323Z+CcaN3szYC2HRByCZV71IPBlRb3HSAw6TQUoNae4rdEhl
	 KjDy13n7c/HSI4TSqMUMITPwdnlNrQPlpDE/AbCQeOZcSLjVDCuomwXmwtVo1/MuLTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033417;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=kB/cRLnH75tnNEB1BnSeE2NB+iqkuOb3eZpauRD1rLb6reee91snj34GI7njQPxXd9y1
	 nh0Otp5i419+rF8ji+4PMqU9iQBhF9a5jJIlRTJY9hn2Lr/12F6BoozPwtGw9y56XMsaX
	 68dZ+uqhEZS7PBYep7MYI0/IskRtLJQWndlBHBAmqdXRuyTRo2ylDdV4ZXQoxBgAscBkT
	 zY/LtIIuNjJAvCJxRRutJUYq8W/x82mqT+SqONtsdsVPQ6dxC63eBSPRRUHOolCn5Lkw7
	 /52tZH5NGOLCRvB79MFfmMLytg/2majhnXtHVDBkWMM9YhT0bHoiZz0w4+xLbXheuFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB274606A31C
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 10:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB274606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 6EC6B2454FB;
	Mon, 30 Nov 2026 11:10:15 +0100 (CET)
Date: Mon, 30 Nov 2026 11:10:14 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Yu Zhang <zhangyu1@linux.microsoft.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Easwar Hariharan <easwar.hariharan@linux.microsoft.com>, Tianyu Lan <Tianyu.Lan@microsoft.com>, 
	Mukesh R <mrathor@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>, iommu@lists.linux.dev, 
	linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add dedicated entry for Hyper-V IOMMU
Message-ID: <aw1LfRi81D8Wq_iV@8bytes.org>
References: <20261125074331.25190-1-zhangyu1@linux.microsoft.com>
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
In-Reply-To: <20261125074331.25190-1-zhangyu1@linux.microsoft.com>

Applied, thanks.
