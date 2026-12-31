Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692315;
	b=3a/hmQIRQWbNRBj3OHincALtfY2fMZXkhEabW93m2Wv0aBzZAzaxFHyUC7fFLWzIFqm4
	 DOZmQDgw/6lOuTdcdvn45wdKgnrgGjbgUmXk14P+K+uX6W0g9/FA6eMw3SuMwjLSsOar0
	 mZo0Rc4AR/QoUOIdCMAmFTT1DqcE3mEM4D4RfXCUFsoNS5SfrW1nmYOQE52ZXQXvwLVo/
	 B+ek/tinwA1SazDqNTGNgg2Ev/RXrD5HQAJIWJds/108yJdyUXqTW5G3FTE6u2CUhlt8D
	 x/Z7JzIzwLsam5wNPfFPhzXk6lkpb6E3HPQ9oS2hYVo89rBnB7pLl1lpRAxy4ohpNfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692315;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=KUXYH9l/Nq43/IPDDG0AuvvQp4WmJMfpHFvnV0qCSlk=;
	b=C+zkJrA8TWT32r8t3qkhL95uwiQZENvuCMjkN+ztvR5hNu6HEZrqfEWuFytxXXxTnx4m
	 IHqn7WAApnFO+KkoQMAW+wUB6UwO76ooSgoR3xedY8ykJ2zPpTKGSCNxqGIJ5jqVn13hZ
	 TfrTNgLA/fhstYOgR0JxwAxQkvL7gSNvrzQNE30QMykiqBuHP0ouPIqutvbaKUM+iRS69
	 HVkU6Q7wLEELPPI147IQjsKZIC0XljQOC5Ou02LRtsSPEf9NCHxCiIjLvyTEnbIcAe94R
	 uB3BaGjD9iEk0Wb3XfFCBG+qI8WoppR8Ec2WJf5fBvKR4ZVgslu0jtu8VTZMh8XuXHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.54.127.78
Received: from out-zbxj-a78.jellyfish.systems (out-zbxj-a78.jellyfish.systems [198.54.127.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988EE606A687
	for <iommu@lists.linux.dev>; Thu, 31 Dec 2026 04:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 988EE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k0DrH5FYjz2x9B;
	Thu, 31 Dec 2026 04:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798692293;
	bh=KUXYH9l/Nq43/IPDDG0AuvvQp4WmJMfpHFvnV0qCSlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cpBTfxjMllUxQdRxPh4QWkPCTQ+EIAvLbZNA9+IJQ8XjlfrtVUYMylDf3d1ewK5mb
	 lg+BM6Y+1DqU8Keyf7/72kzbF+Ee2VpmyEnrMm5aV/zld88FJU523dXNcKceKy0WJN
	 AqSdcZfd770gbgGtLmyBPuk9B3ZLYlcfGv+pZqtQlq9yV7UZj43Ypa5kL1TIvBG++H
	 ANlaBfpqkeP8ls/mEEsaeOF3pJthlVshhwfOuRnvHb7SZMrV0SLE0gOBqBfJpNjdo/
	 VrrDcsYEcuys0rPNwTJ2iEc7vsdIGTfdGXvljYyXNsKw+hifYklGzthsDFdsGl8anu
	 WbcYybyhoIFEw==
From: eltavine <me@eltavine.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Drop viommu refcount after unlocking in veventq destroy
Date: Thu, 31 Dec 2026 12:44:43 +0800
Message-ID: <20261231044443.58409-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <azWQSNf4QgJvJU/J@nvidia.com>
References: <20261213150706.13536-1-me@eltavine.com> <azWQSNf4QgJvJU/J@nvidia.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: me@eltavine.com

Hi Nicolin,

On Wed, Dec 30, 2026 at 03:14:16PM -0800, Nicolin Chen wrote:
> I'd keep a shorter one since eventq isn't needed:

Agreed. I'll use the shorter form in both
iommufd_veventq_abort() and iommufd_veventq_destroy().

Thanks for the review! I'll carry your Reviewed-by tag in v2.

Thanks,
eltavine
