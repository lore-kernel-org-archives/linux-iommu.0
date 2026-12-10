Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893353;
	b=GuE5wV2Kg8ah0SfwCOQOpk/khT4kqGwwD9TnY3BX5Rc31e+rLAZ+lukYksBSUh5JFbVq
	 45RBMxZTzzcOEvQz5a+/KozA29pBYbCsGw+iclxMVGOAsO5Lo/X4fYqoEYSYiWko2xECQ
	 3TIUGjuPa0wVwjEbicNZcOFmWy7tWQs7GN0JQMYj+1jVGunRp7j5MyB8Nx16Xbw4PYCII
	 /LhR1aJo7noyY64rM8G4+fFtSvOX5VibPR9+ykrxb7M4VoVwJSVBoHp49IcgdGZg/bihG
	 FE2XFi3WyTC3RfaVcllwl36MDHVYKDoZ9OT+09qkBQtS7k1hbi3tCDCddAlF9ORofxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893353;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RtABKnXzL2g5gk6eARACN+K5L3NlmbUOxzWMsgfzMBc=;
	b=bw3Cf8MJD3NSQRHVO/6L5HQjRmEYjMSjNR0zeDzJJEdaPxwOwscz9T9rRabi78+Op68o
	 IyIPC45JoFtee5eVjN3bguxrJJl4ieMI4C5ZsNJCL2LLB4zed9h+G3L1dmthQ+u3upYEE
	 fM23ESkOHDlJaMZi1VjHSYAypzGczx0DJz6kCt3FHTwS3MNM7xhyayeGAqvVMmxxIDOtO
	 ZWlMwCJfF3VVsrUnZaS46xsju970OYiGkf4MOeU3YOVUUrGsopYcAmvjrh9vyJwdIvwa8
	 JisQY70SlnqsBWl8qMfiSH/SX9IPKu1rh/Zx/X8HA0/8F8Kx5UOIzm02deBGELpObvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17A1A606A31A;
	Thu, 10 Dec 2026 09:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id D779C24282A;
	Thu, 10 Dec 2026 10:02:30 +0100 (CET)
Date: Thu, 10 Dec 2026 10:02:29 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Ashish Kalra <Ashish.Kalra@amd.com>, 
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Vasant Hegde <vasant.hegde@amd.com>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"David S . Miller" <davem@davemloft.net>, Tom Lendacky <thomas.lendacky@amd.com>, 
	Michael Roth <michael.roth@amd.com>, Borislav Petkov <bp@alien8.de>, linux-coco@lists.linux.dev, 
	iommu@lists.linux.dev, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] crypto/ccp: Complete SNP shutdown cleanup if IOMMU
 reclaim fails
Message-ID: <axpqiYm5H-K3xFID@8bytes.org>
References: <cover.1796672218.git.ashish.kalra@amd.com>
 <a36b36be7c5a26cf681d68a7b03e8e56be7af508.1796672218.git.ashish.kalra@amd.com>
 <axpn1Mz5h9Jzn24g@gondor.apana.org.au>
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
In-Reply-To: <axpn1Mz5h9Jzn24g@gondor.apana.org.au>

On Thu, Dec 10, 2026 at 04:50:28PM +0800, Herbert Xu wrote:
> Acked-by: Herbert Xu <herbert@gondor.apana.org.au>

Thanks, Herbert. Applied this one as well.
