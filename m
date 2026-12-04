Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369734;
	b=dye2YHpXsoWptyjQBcm5t6MFeeNptGXwPVM3MxcCdhW4NreyZwvWmXzEcASyt114a15S
	 W1BiAwMzS4hUgvRNRYYDUXlySGwtVMV33/kJNsPCx5CQI/omthJpivoVbklCxdLealAJt
	 HZg/iWzrH3maEHvRUXTpThjyM49dEMytGiI2ifNEsQMcqLkoIsBTs0SAxifbmuQ42eDQ9
	 pYRtpmOUEKFSao83Jta2SdlFB3ORi/OohnfPMsNW9Ku4WeCcOiqKzLRqaz0/ifzQLtntW
	 JDHKbRsggZnd+6BbZ70DegCXNpuB9Y9j+IfQ/3wAsTGfTy8lmHxF6rC3iGgl1HD3ltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369734;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=4adWwq/MMHI86cmOaZEQeG2zJ+htvkFEalMX6SrUDhVGZRRjnlJgXpYOhLd+1adyTp3T
	 0UWp9DgwB5vJtHYQj1UtXqlnoXVT1ocnLWI5Ad0BE2pClYKNHUB3oU/rGnD7J/u8hkp6F
	 5Vi4NxO63/b/AYX5Rm9N0knRl9I37nbv9iU8mSO8YNw8ihN8pj2lMSSz2K/MicK6qvCwo
	 jGG8BL0VQVieZps5qUIx/z+K/z7MzWwnIuW6DCS4w4+hgv3sWyaLAORZsxfAgWJHFhyQY
	 p0minLa1tc6zxIdegDZ1M8cC0586nQM3Bx8EI/CWzxxoS+ToymmmfuTGzyvhMoDbXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6523606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 07:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6523606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id C6579244763;
	Fri,  4 Dec 2026 08:35:32 +0100 (CET)
Date: Fri, 4 Dec 2026 08:35:31 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Joe Damato <joe@dama.to>
Cc: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iommu/dma: Skip iova_to_phys() on unmap when unneeded
Message-ID: <axJtNwKsJXU8MqUg@8bytes.org>
References: <20261202153325.2819538-1-joe@dama.to>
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
In-Reply-To: <20261202153325.2819538-1-joe@dama.to>

Applied, thanks.
