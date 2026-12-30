Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618217;
	b=CNwBNkqIaTpybB6KOkWvQqOBLjfgfsy3b/EF9snZ4jGMKXjAWu5z5FUOwOHduYxoKb33
	 HNorjEp3VHRFEmlxtTuMFLnpIH4lT7aPHpU1Z8r28maesQcFY4TL/ac8U2BMuilAiTtSH
	 GtbhbJVT27wGi3am2ke3KlzLrT0XtE3NM0glqD+XAYPsfy3TaHjZ3M103s6+poBssNyg1
	 JGTtuHhQbpg5v749qA6ORFfA5xLqoReB9hFkeLzZXst9FwDoD8aFfqtq9Hbt6wWjMFM73
	 nsraJcCH4gnC4DGa774JEcnaLVbiw56lxT0/wm0MpxpcWir9tcx1zcEQCHbcZGCPr9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618217;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=iSdNZKVGpEXA3wy2jGdObmi1ThNXdfsPqp3YV+WxXXA=;
	b=h6DkR8NSfHE2YssK6gFPtHjApW/czXSjd7D29FjiAeW5/5YwbRtc8vrt03PiXU5I8w5q
	 PygDRmkEKdnH4KkaLFYM3Eo2OSUDExLixF8INSh6DJt7r+Y0ENGbGmpGOqA2vPwNtiT5M
	 9vaEK+0+k0+c8RzOJM4Z3uct8I8dIO7U2BwKd4o5hG8HR5XidmbdYuovh0L+B7TVu8wYL
	 2tr60FyAqfBN4Htg0TRL/EwfWDobWQp0gKwjxcKoJvEmHdHQyHGDAfpq1q8VQdbtzar9h
	 300yIGBYlTH8Y05gJWY2X6eEIPktruBPny0k5mEzqqz8Y5Oy3ln0bPYjoNSHwt370CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=104.207.68.12
Received: from out-93wp-a12.jellyfish.systems (out-93wp-a12.jellyfish.systems [104.207.68.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EECC606A68D
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 08:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EECC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjRR4LDtz8sWP;
	Wed, 30 Dec 2026 08:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618200;
	bh=iSdNZKVGpEXA3wy2jGdObmi1ThNXdfsPqp3YV+WxXXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vIP8pUYjiMp1LMNgDy5d7fleqOxusXRT7KCTmPUo3xAIxKKNA9fi7o7hpdin+U1dk
	 ZPXS3NmrQUAiGHvxxtizmqh/21OwxIIS6F7+yfiLr/nxZELvi3SkxE4NQRO4A+ydwd
	 aTPaDaYhjaoe3oYDPDpbVIoZlxkniEdpHnq8z3ZaaxsyYsJ7ERoSy/3+a4B74mrGjs
	 zT+OfkzNjZTBNUCkx3BUfggNPouUT8AJXhjz8xOzMukBkrZC0pjzZuRacVlXbFgZZv
	 PCQUZzf0yMs4dqyObN74/bDDb/X1IKzgaEaPi+ZYxiEDApl/Rf3A4Uv/7HrbixZ5d6
	 g3MUsbnYyt+3g==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Use wake_up_all() for destroy_wait in iommufd_put_object()
Date: Wed, 30 Dec 2026 16:09:49 +0800
Message-ID: <179861789060.49394.18408061424480460261@eltavine.com>
In-Reply-To: <20261214031547.26538-1-me@eltavine.com>
References: <20261214031547.26538-1-me@eltavine.com>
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

I'm following up on the destroy_wait wakeup fix. Does using
wake_up_all() here look right to you? Please let me know if any
additional testing would help.

Thanks,
eltavine
