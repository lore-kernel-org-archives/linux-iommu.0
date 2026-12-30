Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618227;
	b=PY2vqoQetfwkZeVBzBedd7XbmIdZ73F83kNblms5mVRaGr151d50r32/BzZXHhzE3ZZl
	 Ssk0B0KAE63PWnxjG7xDExyrYH/GgW7LdxZF2ZL2VOyBI37JlNlLY7rtP1nFY3kcTl2Kj
	 IOGH5YXdDLQDiO3jnY0+UvEFKpRflI5WtIMF4s6RYtrcRsXF+v2kP/9WxfK5GvnZCwgqh
	 RPDKLphvCwTdFUleyZ9Euh0eZK5MrL9cyaqPlj9kfHV3ozxpGmNW7yn+eakozXPvQoe6I
	 SwwCRiybaO1dbOmzyx0zACF17V4vRTPfcV1Y045jcmC6xU/cVkEVNA2WtKsN+OMzr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618227;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=gUlSwV82F6CMlVybJEZKInaOcCY4kIH86GUsrtqFYF8=;
	b=Qe4bwqfVYhbNAEZjYVTY4FOM9uTi8wmB5tKaR4s7TjHfWL5u0D2k6uf6AoP9NADzwxjM
	 DApfoFhyMbvaEE3bQwI/DJoAvNuKRCTHLac1dn38f1HBrbU9mMRIBR1RvzIuefTJLM+XK
	 aecOeuyeyS4KEgcXHT+bOwubUAcuEY8LfJyDQ7d/iEAhYX05zP4tscrK/xmTPubBat7Hc
	 bkii2cj9fIxroLotLYrGqN0fR9E9j9TugyOhSelyzJrYHdaQT2Hwar7DEylbjBQ39EsYy
	 YDG1Ql8xIAA/f1bdG7T/vYu1u4uREBYt92m3mPJPTB6c+J72GAUibkSpZd4P5Cy7CLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.54.127.65
Received: from out-zbxj-a65.jellyfish.systems (out-zbxj-a65.jellyfish.systems [198.54.127.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8356606A682
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 08:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8356606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjRj3FHVz2x9C;
	Wed, 30 Dec 2026 08:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618214;
	bh=gUlSwV82F6CMlVybJEZKInaOcCY4kIH86GUsrtqFYF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WQMffj3SfD6MvTpWMB4uC7C3faD8f69yaWAS3Jj8pCebC4Aaaq/yePv1ofw4A5TiZ
	 gCexD69FD1qpQBNuIbLj4Yurzfy7n4rys7VX+Fq+0zi6MhL3uAGhS/9jw1AZbDAhn9
	 hCp6WtPKR+9J6zFFDMPtmx+GesFtncvBXnor/eXb9hul3k376zEmgW1ap2OOYmyel5
	 VXS+S5a1Imux5heoAOYlpFVL9YutuzXm7Q0SC1qVRsCZO8Pa10ZbhsKtZodeS03F8J
	 SQTLXbFcUqdYQhEDqtkPSElaYqYjxYOE0e7MZYg+pHlSFApHzUnA7gKIb5nJtTpzdw
	 3cw9BKEtWag1w==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Hold objects lock around iommufd_lock_obj() in unmap notify
Date: Wed, 30 Dec 2026 16:10:01 +0800
Message-ID: <179861789065.49394.1069518902594258177@eltavine.com>
In-Reply-To: <20261214031558.26563-1-me@eltavine.com>
References: <20261214031558.26563-1-me@eltavine.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Envelope-From: me@eltavine.com

Hi Jason and Kevin,

When you have time, could you review this change to unmap
notifications? I'd particularly appreciate your thoughts on the
order of the access list and object table locks.

Thanks,
eltavine
