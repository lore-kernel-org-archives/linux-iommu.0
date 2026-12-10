Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889600;
	b=K0PSihx3h/gRQRtAx/NKaeUEnw68p2ZIV2rgYN2bY9BsXOAs85TvovBTF+TpsuYFmCkr
	 JCVEHyqLXPwc1WgzjXsLEnQUJ/MfBS/APTSpR7sW0qt1lv+OqnYhycBduAyOhlS4eoVXz
	 49OyxJH57RePwOPtAuqCCLXV4lnhxAXeGVm5eGhuZmi+IRTG/29CrnpBtXf0XAHIvOd/n
	 LVuCMO2TMB8Hh2QyNxyd0l2GYF8r0SPsYwK5XXJWWgBxou2Ok5FA4QiA9aM9V2WnJoeN8
	 AgRR0RAqV87S7jJfwGVJkIIGpn0nvpdG2/482T35dF6zYguMIwXMlyBhOCieV8jSlcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889600;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=xcb4O0TFnPyjo8Gpa0NckBbfskAYBqY3pp2obkE+wvL3XXgxRAl54S4bfAZ0fVnIlGZW
	 61tCTMDPbvgEbHolZPGFx4KuJumGpCtjbUaN7htC/qbd6DiKhP50bzxcQg0GG8PVFfr3o
	 wI1jqVvC2acBzkslLGoEaYKYE000wp1WckxM26jldLf3VOSoTeXHGLxSTt4B4LO4HwC2Q
	 dk1grq60n7fG1W2OJe2LtSryzBKTrjgDfr7wJKW3dc9uzWJxw/uAycEXsdAtshxgP7D0A
	 T5G905EGkEo1gFZ5uWj4e3EI6aDyWHoFvMuAl5BhSkRO96NUHaDDnjaxfs9XNID0WHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A65D6606A31D
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 07:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A65D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id E598C2462D9;
	Thu, 10 Dec 2026 08:59:57 +0100 (CET)
Date: Thu, 10 Dec 2026 08:59:56 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Peter Chen <peter.chen@kernel.org>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Johan Hovold <johan@kernel.org>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Wesley Cheng <wesley.cheng@oss.qualcomm.com>, 
	Jack Pham <jack.pham@oss.qualcomm.com>, Udipto Goswami <udipto.goswami@oss.qualcomm.com>, 
	Pratham Pratap <pratham.pratap@oss.qualcomm.com>, Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Peter Chen <peter.chen@oss.qualcomm.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3] iommu: Hold group references across bus_iommu_probe()
Message-ID: <axpb8tcnw3jwWr8m@8bytes.org>
References: <20261130071606.290149-1-peter.chen@kernel.org>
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
In-Reply-To: <20261130071606.290149-1-peter.chen@kernel.org>

Applied, thanks.
