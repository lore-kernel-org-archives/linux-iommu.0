Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303530;
	b=hxpPWjpVZoXKx8HGqzzN0zzDv+jWfoJ+XGOqH6uWECdqUu5e5Jmw/3+vArtb7c8yqn4o
	 /3mUln6DlB8iDbtm4mIzq+5ybxGrZgYyf/6izF12iGRvogJLKsAv/EocA7ehhPZPFcVIT
	 kXoOPmXfOTTGQPF5xDCTJxHjlUoSCH8uU1BFpAZhZ9qDX5kjuC1lVyiNTiWK16H7SZknA
	 oOO59BDXjHg7J2L998zdG8IHJEoU93ucdwhVYH0jcTUuxGZ5mEB5N28m+ae5MMZfeoCwj
	 DZZHKc2S4llyM7egDZIQ9PjRK0uM5xxNAL5nZneQj3B+TeGsoJVopV8WuU8I7+JvtXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303530;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ocaldKA1zy+jUhOKO7wvc0Q9Wx+dUoWZH85EepS4kAQ=;
	b=fnQ5744Rjxqez8Jf9h663tSPwq46hfRDcY/lS67MO92guOC+tWunEMZR8UvEGbwl41ik
	 ccbNplQLCAxhRo2mSkqsjSoGEvqdL4dAJ3djpYbeDIJ1AHogp90m/EBYp9+Dnh5XpLJXu
	 AEHopzSigdIa29lNGoqtfyWZ/KfkJ0RWmKpLzBts+MfKcPM6Eh4rNRvczc3OdZQiYBLb2
	 X8xc5WOnExNzD4UnTYalp1kpJ9MZTK/JxmIWawHYYCqvs9/+1OfRCfrPu+FYkuJFMmYnQ
	 RgMhNQ/hFKId4Mb55CbIFlfmaEhpdQ1zAX2NcZMX02zDjj0ArnMh3GWTwkw+BV8UXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="MT/1kIPh";
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C9E3606A31F
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 02:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=MT/1kIPh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=MT/1kIPhLSyvuF9HjTRLzEa4ozyVbYdVDHi3K6mN+vVPiRi5Gd3koIE4HerJVoMp+PgItcW1/Z1Mw
	 4ALIPZntlBpylmpXS1iD/bw6i7ll9dMJfw8NmAcpJP8pmFOsDmlksmrHpRuIRzToZdyjwB/LIq2GyQ
	 xfbx329ZvGDYGB9A=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b20acddeed-fe99b;
	Tue, 15 Dec 2026 10:58:38 +0800 (CST)
X-RM-TRANSID:2ee56b20acddeed-fe99b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b20acdd499-f85d0;
	Tue, 15 Dec 2026 10:58:38 +0800 (CST)
X-RM-TRANSID:2ee46b20acdd499-f85d0
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: joro@8bytes.org
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	will@kernel.org,
	robin.murphy@arm.com,
	heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
Date: Tue, 15 Dec 2026 10:58:36 +0800
Message-ID: <20261215072000.1037-2-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <aw_c9oc_lkawuQQb@8bytes.org>
References: <aw_c9oc_lkawuQQb@8bytes.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Joerg,

On Wed, 2 Dec 2026 09:56:40 +0100, Joerg Roedel wrote:
> Skipping this in favour of
>
> 	https://lore.kernel.org/all/ff3f2a5137ae91b5519ffef242837cc7a8abf87c.1796130963.git.robin.murphy@arm.com/
>
> Also, this patch is not correctly formatted and does not apply using standard
> git tooling.

Understood, I'm withdrawing my v2.

I've checked Robin's patch: it fixes the same reference in the same
function, and his v2 rebases it for the devm_kzalloc_obj() conversion,
which is what my v1 rebase was about as well.  Dropping the reference
right after the of_find_device_by_node() lookup is also the cleaner
shape, so nothing of mine is left to carry.

  [PATCH v2] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
  https://lore.kernel.org/all/20261202062923.1037-1-laixiangwu@cmss.chinamobile.com/

Sorry for the formatting trouble with the v2, and thanks for the
guidance.

Best regards,
Xiangwu Lai


