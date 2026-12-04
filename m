Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404454;
	b=0Ac21GbwqLTN/e4KDfS+MbbcPIK/3e/U2c/eysuhm4quG4FH9oGphgihVwci/JEdVMop
	 zHxBfc8ZSojw9BLZo/NEk9xcoNwdr0mpUi4ABgr9/kMPZttG7B2LR9DDfGshs5ADbdv+2
	 8dMGjxVG/ySxAadtmMtMoeMAZy+mL5+NzIT8sYHd+z91mrHu1LGROG2WPw+ncSmWOv2c5
	 xyLJOk8ZmA13gAyg2DUHB1fVtfpvE0qZ0K272r2Zj8OtaOdyU7qzecmeLzvDL2ZmdGOR+
	 fyc+YJWMmd1g3MeJbJS1VGhrtwE8it9yemvJlwjeJJoaUNFYLLCX18CtCFSTPmquNSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404454;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RvNItEq+gNOv2vRXv3/JpkTSHedkG0rCAMW+DerYRag=;
	b=yeXqR/XLWcK4lX8prtHI87Mhfc6DvkeeLn1xcMtj/FTNHXFwabcX/LS3qwD3KsC1E/rB
	 8TtcY8W0ouBaLVLZJ7T8ToAXC0DQQUZXmcY5HpNYLypPIBrb4p4HgnavH/cWlibyH9R1v
	 ukvpgXS+1g4KzvNiLab2j96S/GCaCnn0TL1qPQkfCtSSpjiO1FW6yhu+Z9c7EmOcN7Lgv
	 ohoZaoojxyGYNm+VTYkj0MgaPj11m/M++/QHqQ77OATLQWnKMGqS+qD38O1B7QBWL6Rbg
	 O9Y1Xuztjnq9NxLkVQSwMZ9sfQEBzS4+v0Z86YznZn/b5zg2o3ybQstDzVe7REFQvtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qOJ6wVqK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1AFD606A333
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 17:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1AFD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qOJ6wVqK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 13F151576;
	Fri,  4 Dec 2026 09:14:10 -0800 (PST)
Received: from [10.0.128.22] (unknown [10.0.128.22])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B61813F86F;
	Fri,  4 Dec 2026 09:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796404452; bh=9F2I2uudZf09IBY3rKLqL9P+fgppPQW/f/AyL/FnAKo=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:From;
	b=qOJ6wVqK3zjbGoHZ94jMflw4rssf/SmMasFlwkXxZYHumZvtnPRxSGG0XMLClbqmO
	 V4Yg753o6bd1YzbH7rgWXqgsQA4QOFNtsWlcxTDAGq8/QdbMNSkHRhnGUYsjJ2elTV
	 8cIGrZZaG9vqjdo3zy1k8+7n9KZhsFwm59gFBoHg=
Message-ID: <b2d9a43d-13cd-452d-9aa3-b46df94d85e3@arm.com>
Date: Fri, 4 Dec 2026 17:14:06 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Robin Murphy <robin.murphy@arm.com>
Subject: Re: [RFC PATCH v2 3/3] drm/rockchip: Map the reserved regions 1:1 in
 the DRM IOMMU domain
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jiaxing Hu <gahing@gahingwoo.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
References: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
 <20261204153227.7794-1-pavone.lawyer@gmail.com>
Content-Language: en-GB
In-Reply-To: <20261204153227.7794-1-pavone.lawyer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 3:32 pm, Francesco Saverio Pavone wrote:
> Hi Robin,
> 
> On 2026-12-04 12:00, Robin Murphy wrote:
>> If you reach the point of creating private abstractions of entire
>> IOMMU API concepts inside a DRM driver, you should probably stop and
>> think "Why aren't other drivers doing this?"
> 
> Thank you. That was blunt, and it was right. I went and looked: no
> driver outside drivers/iommu walks the reserved regions the way my
> patch does.

Heh, sometimes it's hard to see the wood for the trees when you're 
working backwards from one very specific symptom of a larger issue.

> I am withdrawing the series.
> 
> The driver already does the standard takeover. I think the real gap
> is smaller: the VOP2 is not stopped before it is attached to the
> IOMMU domain, while the older VOP driver resets itself first. I will
> look at that instead, and only send something if it removes the
> faults on my board.

I don't doubt that both the IOMMU driver and the VOP drivers might need 
a bit of smoothing out to make this properly work, it's just one of 
those scenarios where I'm almost certain that taking a step back to do 
things the "right" way will end up being easier.

And that's not to say that this "minimal glitch" approach of pre-mapping 
the initial framebuffer prior to attaching the domain (and ideally 
unmapping it again as soon as we're sure it's out of use) isn't still 
potentially worth exploring, just that I'd hope we could pull the 
relevant config straight out of the VOP registers, or at worst add a 
DRM-appropriate way to query any existing sysfb aperture. But yeah, if 
just stopping the thing for the duration of driver registration is good 
enough for now, even simpler!

Cheers,
Robin.
