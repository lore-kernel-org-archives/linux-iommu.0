Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142161;
	b=2ELEco0Lj6MTDEhE4ruQoWvJ6C4h7E+0oPg02EYPyCF0ZTOdpCsFBjBGZEySJJHbxuYC
	 F/VHbpg30TNG93chP1+BB3AahyLxWgFU372NiNyrMkILwJSyMJGys0W7A4I7Srjqs8bJJ
	 2oph3QmfN74cHQUqyh6abjApRI1bg/EdkRmPh8wbm0nofUF0QB6MVG47Nyxaf8Mj1vFqU
	 JcOj+HNvnXNnHmwiXUJkMh451SwbGTpaDpMqTlge5v/l1VH7hkjkGmXLBuIAoIFH+Raj1
	 KEwO9mmLrUIssJE3hkCa/BdMgYVlPMtazZDdssQlC+OxLNxsSBggwMu9DFKwB9PSvLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
	b=BkTsuXfD9OvUk++DAXJLZKyiumfnX8Y2628b8TNhsbpUMqsCg1zKfcVJ+HFNuB6af8bB
	 JL4WCvEB5RsrAa21ebCxbHlfrUh9moAEnhmop9luJWI4BvZkFgxY+wwBQg8fYDlbyRjLl
	 ZlkXOL/4VzxjjNo4BdyOH1R/bq648W49oZyLf+eeR/6NEOxS8Pe82cTBtKs/qsIHYiqLQ
	 5GEIKYEpY/JArVaNcq8W54r88wPI3dat+XuXU/7LPncDcyuMv38fnf/BQfR1b50exYQ+9
	 YNmTS2rx0UUI76cQgNtuMtBdpcwj5xGCnxdqU6x5+OPoyGkaa6OETzqi4MnfxBFb98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=K+6R51l9;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9982606A692
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 16:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9982606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=K+6R51l9
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-536717a4d83so99835051cf.2
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 08:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796142160; x=1796746960; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
        b=K+6R51l9LLfJw1kdWBwZ539NuyFs0dXrH15ESVvl3W6vao3l6WHsGRjyfjegKSAsEu
         28EtLvEZjFdd/kACayFx26FRsQ1uZSQ0Uc6oVjKqfjTD0WNTVn9rW+C4G5Thzo+4PYeL
         fPLTP0m9ruqn+AdtjY/T9Pv4odwLxaVGmoNerlaXS9MptP69BQkQd6ZraZW4TM2191j3
         VtXt8Zqb1BbH7nRXlQCYuA1G4Dv26Q9evJn2vaV3P/nJ0TlAVb+MRZnsJ4hvazuF7Ss0
         MAqkgTwhUOlr4A3qCwn20qb49vKFKXPdgNt7AtIn77pERBQKxd+HEU4fL9iU4FFh7eRN
         kdsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142160; x=1796746960;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
        b=Kg9qEsaPf2OqoBrrMCfGca0XzbkY3KIrMJCIyBTap8Qyy3rtVnmRm9F/yWl+6i324h
         1qzQnOBHWyXrgp3U62cFrg+L9HfL8ZMJobv3NTmyvfIb0ZETfgGr/czLYrQw1WfXbCWr
         5fChXY2do3guJTNHNmAaOoda3+pZYBPR8bZ60j+AFtfnBCkPkWhSvbV6GuYOygBiq4GA
         7uvU0DcEi5KDYrC9mbpsC4JlnF7CxtgdGwO/7G4LKxuq8KL0+rY1bHJkROt+lsOwWsPf
         2lLQjOmwJD6JpWJVMEi020ocsgeaHkEPYIW1xK3/oHSPPWq9eCk+jtP+N0bigQvjeb+G
         gu0Q==
X-Forwarded-Encrypted: i=1; AL+hErHwyV0o7StpVMpxg+2/nU9GqdIVmF+KiH7BJq5XnLcgfdEsNqOVJ/O3meW20g+F4Qp0AnLAVQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Vz4L8Ql3JtmZNNivjiwe2zw5mw1u0IeRXtrhJEdaB+e8TsMKi
	MootOiFhm66jevk3o217C6BlRs3sQz6KDvwmq6o89vcvCnk7s0WzWycuDwufiZg+HsM=
X-Gm-Gg: AZFdTZfObl1RoM93Jvsa6U6KC4lhf5IE82bK0dY4EoM/z7oRucTyu93ntBxnWHz1tLE
	4M698fnR0sesgOvNQZJzfgftkCcCmduRQK+bGBryryGxD4P95O3oqyw0p1DE6YqFTrgyBO3OdF3
	4VvbWX2+4aR7ycH8kaW0EDIsD54UA+jWucMMQquT0lfQEqRf7z+Bz17ZiIjeEiIwu2BO4wzIyTk
	DaUWel7ME7x1nO56P1Ye8KfKXrlHs3w0M8PALkQKKJDCPAbwBM6zcBSSODgvsnNDPuwxCshgca5
	sfy4wLDIioRUKpYAelJbreCuT90CvvQIrQ+OJpWAAp0ukrto06FeAi7N8F52f+vtgSQ+HzDManH
	SwX8OYZpIgzGwrSlXYKqBEieai0Aa6tkLWcXTRtikhSH4OXWWyBoxhZLzdqW5/7D4QUNsecLLMX
	Y4AGJAEq0yUqSyDEwMG+mhOqGPBM57y2ZmYHaq0BIV9TSlrshKCiWPDxmXltg+xBfFCNZJPB0yA
	mMKJLhTyaNekolbKnclFhQIT5LaTEMNM17awSA9auAoPfTzH129iAyqnkd9dvkuYF/Bvo/3PfuF
	f6On18EqGLxmarDxvw5pq+0RGg==
X-Received: by 2002:ac8:5a46:0:b0:533:2ef6:d98a with SMTP id d75a77b69052e-55d76a518c8mr735735561cf.29.1796142159801;
        Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884c35dsm309236071cf.16.2026.12.01.08.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYQco-000000019hR-2jDf;
	Tue, 01 Dec 2026 12:22:38 -0400
Date: Tue, 1 Dec 2026 12:22:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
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
Message-ID: <20261201162238.GJ1856591@ziepe.ca>
References: <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>

On Tue, Dec 01, 2026 at 02:24:49PM +0100, Christian König wrote:

> First of all a physical address is only what the CPU can see, but
> there are a lot of use cases where you need to access resources the
> CPU can't reach. For example hidden device memory or even system
> memory where the CPU intentionally has no address for because of
> digital rights management reasons etc... Taking a look at all the
> use cases I have seen I would say that DMA-buf actually contains
> more non CPU accessible resources than CPU accessible ones.

I think these cases are the private interconnect like "XGMI,
GDS/GWS/OA, I2C, I2S" you mentioned.

It is really clear any solution needs something for DMA API users that
must be phys_addr_t based, and something to negotiate the universe of
botique interconnects that cannot use the DMA API.

Jason
