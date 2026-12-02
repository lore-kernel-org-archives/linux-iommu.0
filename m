Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218093;
	b=TqkXp6jGZn20NoLqYbCbWQoqyrakwwEjzjjYH3HmG3iw875zhe0NHwbI1JyzwvP6aYrm
	 3OSLTy/Dj0m5YEOfNQkF9cuhk3KIusXrU9d00HgYSsWQ48Xssuoj6Bpk8hrDb4QMbBJLp
	 dFdgFwf0tz804nrLTWeqEimVwqH12YC7yanWJtCTWtJfnqk0L7Vy4AvkQqVl24vBz01pH
	 DDYDhSvkjgluTFwdItz1cuT0IQuh4Qo1xrdd8aEwBydzC+MtlfaR1vbC1+7YltPAwkaup
	 brUXKd+vTashyCAzsKeE4wZtDk/WD7kVadTHUBxx0ANDHWMnxpxd0DmCQ07CzuHXkJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=;
	b=Z2WftZLNVXk735309JfUBS4SLg54802pgpE9R2FWwr4CJUBHR6hdniw8P0osKdPCi1NC
	 EZaI4f9wH7e96iz4BCoHf6nvfeU/B4qcCnYLWG7jbhxuM64Cy5uJL2Ew5wMgPCP93+jyw
	 EHu2LZYqjQFl3+dm0hfLW7a25L+ZDoYo0X52nlqg3UB4dZww0gXI1bPqF/Q1XAH+mDKY7
	 BA4fyMayVi/Ik8OqTb5o6nOJ4DYysME6CvaR7l3GQhRaUvUJG37ZRbF5U02tcb874TXsN
	 TtbiFnTviV/TRim9lbidInQ4MsDFeiUlcXsZ8DIz57MRBmoDYLglXVZ4BS2R2iSuR4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=YArJh6UT;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C13606A327
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 13:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C13606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=YArJh6UT
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5361e313e63so177135041cf.3
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 05:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796218091; x=1796822891; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=;
        b=YArJh6UTNltLX8Qo0JwtgnWtUG12GDOu2vmEBgpenZhmG6JVKcvi/vKxyNdvGpe2Aq
         TrBhQRtw/U7qfzmXFN35c5V2a/MVnGeB4MankyB3q4L68CbgQwVR/mcT9rF+cueoCh0d
         YTQrMhXLgDJf+k3JMyJGQA8qPBSus5kZKh0WuENwb0mOlkZNQHZstB4R8bF12dOpTcDL
         kkuec+v68yiwlWbzic+PYUeiOwiIdcLJV/py30h3EB5EbCliRouYyEQ7c9uD+MYdoX1P
         9DIHp+k8wXZWyvEM9nVEBytlFX9/FvUVSBNwk7HkhXdlKefezPSO7bSwfrLVQ+GKojaL
         pp9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218091; x=1796822891;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=;
        b=soDpA+JiLtXasWJ8MYnjflSVsipUXG9d3mx7RTk+Czv557LYYBx9j4AREtshh1EcSQ
         MLZpat6UwjvOs+SAybHopgViZ30WjvXgB9jRyuxXPEDAarly/jri9I+QvTq/MkhAt6Vo
         gxvMQv8Eba+bcKOfzRG7ok/XDo1poAiSxcPtC6N1Mp+r73SU/79eJEw1dPpPkzIybFHM
         EyxsN+/W9sJ9Dn4wHp+K24fRbV/tPTFoTlSTL0ZVJkglFZOzjbd67N316GGtw9Ff7PVS
         V0DQrireRNDV1LUoCDoi/5nHlqmnEOl50wMvQqQQt8uooPwrn8HIT2HjHEqKrrtcSwg+
         eCtw==
X-Forwarded-Encrypted: i=1; AL+hErEVtmDtAU51CegC31GFrL/NfBnoO0xm9TNHo485MXkpNgXVSL4TE0bb4Jd/coeJQzLKkLmWtA==@lists.linux.dev
X-Gm-Message-State: APuU4Z87oOCofZ5IlmNLgL6UivlphgLGnoqo9PBam8JcLu+9GHBSYIkY
	9S1EKoP8BVtz1svdCLxplqxxYGcipxc4LNlGhSOshcI8rpE8Ovl/hWECFXaHNvHJosw=
X-Gm-Gg: AZFdTZdBwHyRg/toXP4AQEAml8eu+T7kWjpw/nCcz84bs2ZJThmZS5YlPtvzefBRE78
	fS7KzM/pv8/sGs7y0o9icE3HYtoDj90fZw+vVfYUnUZUljuV3XawNtJ64XU4MP8EiYEP7tG6a3U
	zO6HDODGF2eG1BLLRW+kNYfUm0TUfFsGcbNLEAOAP5OtmRukKMtVQ6qOYtv4icSyIbPv0WpnDvX
	XFB8nlnI5LWQ/99qp/+zO8MO/uFbjA+yA7hSUZoypk5eaIZOrVYt++LCuEH6HsCbb89dFuZmfEV
	kBr2gmIJ0jBzNYEdLP3ZArvPB/6TPYPpGdgDwhaHEf78I5MR5dArt65WkeZ2ArSIxsc6WTm0y9Q
	7+Otg9k3HW26yq4TXmlniAwqXjUI9ko4o6drMOvXWRP6oLI2+GAl9ex2q46F1o7JwdY1iPBDliw
	Szpp2IqvyOncsE7VV1+/AtwXIexgrr1Z4pV1cfjceG7rH9WLE73V2rN2CF8h+0Ojbgc8n7p23mS
	v0KfqOP/ypZuuFBbpnYem228dGJ65Hlx1K/t7D63LhFkxgIwaVHqf9Df1vYhYgb+wLzillS3OUd
	nFDy
X-Received: by 2002:a05:622a:8413:20b0:55d:8490:b561 with SMTP id d75a77b69052e-55d8490bbb8mr532300271cf.62.1796218091635;
        Wed, 02 Dec 2026 05:28:11 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55da87b3ba8sm237111041cf.1.2026.12.02.05.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:28:11 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYkNW-00000003bp0-0chd;
	Wed, 02 Dec 2026 09:28:10 -0400
Date: Wed, 2 Dec 2026 09:28:10 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alistair Popple <apopple@nvidia.com>
Cc: Dave Airlie <airlied@gmail.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Matthew Brost <matthew.brost@intel.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dongwon Kim <dongwon.kim@intel.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
	treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
	Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261202132810.GE351887@ziepe.ca>
References: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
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
In-Reply-To: <aw-FM7FiJvl3R0El@nvdebian.thelocal>

On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:

> So what I'm hearing is that the exporter should be unmapping as a defense
> against bad importers. I can definitely understand why that might be useful,
> especially as some kind of debug thing, but I don't think we should be basing
> the whole API design around the concept we can't trust importer to implement the
> contract correctly. Especially as that defense might not actually exist in a lot
> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
> trust the importer got things right.

+1

> I also sense there might be a deeper belief that the mapping of a resource
> (ie. the IOVA) is something owned by the resource rather than the user of that
> resource. 

Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
API is owned by its bound driver. In the kernel it is *never* owned by
the memory object being mapped by it.

Jason
