Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121851;
	b=Y8spzSuxO4PyVsuxqwfT2eDU4DJ5XQSz1ICQDvPOVY5vw9WfC9+iNIbAlz57O+YRwnib
	 78RPqOjycD9/yS+qzRS3xXLVBWIUhBqBpW6IVBkVnqq/pCg5csvmFredz/IYZ2Qr9oNBI
	 J/bOGtUmUDhdJB+aTrRBjuMYo0JaN3s6NOrokrP1ApDmHV8mlZ9Oj70TROPFXgbbabRgs
	 wvXUzreNhUnMfaoHd/e1VCK5vT3wGUPQSE+75OlcDRWt6nSIUTyr5MRYOIUv/8tp8TqGM
	 8QRZnQVaCXefQlO203+3PFuYVVh2OiYpDzteAF+GwQLHK9JC+zhKX7FdWOURQ4mT3Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121851;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=F5Mz4FscGg4bml9BVfkw+3wDakkjQz9vnMDt8LJ+n9GOmw5n5RHDm8bBTE4pGSvkqQDD
	 ADjXcIDYlGzP1WdnxbUcsF/Z0XjZzBUZxIPH562EuAgAAmW99ICZgP1cF3thQY2PzT7Rc
	 Lguuvw0XzpWayo5QIEgmq627iwc44NnrvN0VHKS5ktQuH76GW/+2mn049VwDcMjCTdODi
	 gt9O8CeBOJtf0hUAh3d8yf1gJInsIDQnOwhw9sQ77rUihD5FROb8X8i9tw2Yg0qo2HswS
	 Y3SxAvEIrRW3rqC6ZgOsaDVWfoRY9tL2oqFMwnbJ80I3pnp9/vNkrCKiCKRFTBdTGcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97D5C606A31A
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 10:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 8EDE1240D1F;
	Tue,  1 Dec 2026 11:44:09 +0100 (CET)
Date: Tue, 1 Dec 2026 11:44:08 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: will@kernel.org, robin.murphy@arm.com, iommu@lists.linux.dev
Subject: Re: [PATCH] iommu/pamu: Consolidate pamu_domain_init() error handling
Message-ID: <aw6k8LAX5v2oOFUk@8bytes.org>
References: <20261201072250.3116728-1-fuwh1120@163.com>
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
In-Reply-To: <20261201072250.3116728-1-fuwh1120@163.com>

Applied, thanks.
