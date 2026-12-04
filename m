Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389277;
	b=rQgROOBNfs8mzleiMa4ftBHxXuUfOGjAxjCQtIi3pH5J7f6i/BkCDe3q97ItVAraObby
	 u2H8e8cVZe4EARCmqoBn6fl94d/WaGdctnK1wM5Ek38eMw0yoGodOJiqInofj1MOkEqWO
	 r+vP47Ub34ZWNfVyQStr2lIMxvIHgSJVNdrpV7dwCHQYSd+GntczaB0ZHKJHoufyjPThU
	 qeacLGHeVdU8loqUbVUQxIcUtTj4BpWOTmSyYYdWSzkXMozmmzKidhQml/haNUJ0Di/MT
	 s8CJW/40DgIpxmFVBScRvDer4amopxx0MU+phhZ9C5IVp9Zz4sYze12cF9UXvC8yQrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
	b=ZcfQMNpr/qt7iVN6D6QMiH++exOfVc7Uv+fxTG3QjdG3K2rQSWLKTpPMvn8UDLE0hHbU
	 ZKgHgdBeTzNT18FQnGZgvtkoCYn77tW0W6OmyYuu8A9MOc2aByfzfY/SSiByQ8X0ab7uP
	 NCOyphKG6iqtfLLIGqPdAHzYIuDQBBnK+cnYVpfowheIR/7zx+ehQiCmtTcEvnEADP0Fn
	 2leY75B//t2hhAW6d3bLMc64n8VQL+RNN+7kgnYqnf3+sYYbu++s/IX39OXfCpf5kOfZm
	 2LavQPtP9NZXy4Xq/wvb/0bgLjAmYqN01KskLsbRa0wN9Zee99acM7hnMshgKz+aaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=eVHYOlgn;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7792F606A32F
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 13:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7792F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=eVHYOlgn
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso1113701eec.1
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 05:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389277; x=1796994077; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=eVHYOlgng1lfg1XWxxwQ86PNxwqxV3MKNqdIImKmHo3khwz6ODcCEFTsbYq0k1o7tZ
         9a+xl6DTYiTC8FGdrw1R/T92tZlN+jjx4wkxMKf/FXZAAyTPuRWLOgQ+R7JknL8YkFhl
         4LPLkE8a8TmYgM4z5fItCYlvpQS82w8nTl60DHL8ZW6jGzsuGgReGvN2jkyZUC7lCUqh
         O9zxfoWYrQBIgl8093i5WpDOfusJ387Yub50tDBVoGYg5/XgOwY/oQ8O6UHUPphdtPKC
         GPPv5UUQdVoES+oFn4QJNVz2zX3iKUPtw/Q2TxpbAYfKqca1aPDcZWtRnnjD9k3U5j9o
         ys8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389277; x=1796994077;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=loOQIWdYQATiPikehNXrKKFsZB67SjQAFNMYevoU1/gE7psOuEQ5pWxsHf4jnwnyAS
         V3WdpCxdGz3juEjZsji3Q0vqwyBh2BCKlRUlgrfaeb2H5fNLiqUSyDjC32itph92crH0
         vQIJ5rvqo300fu/DYSuD65BUNTOlehyPgLh+ECZTaMd5JEVDft7TmBJU2YZPJh0ioiz1
         E+7iv7BVQOaXnlKB+MdO+tn+B/NW3FW7m82XVBo3BQtC2mnI4Y+ACXoiZ2IytX+ClTy1
         D0PRtijLRnsODeI9Uq0JdTjMXnojmFJXZcmoGXqBFu/GnZ1S3D+ekqwVCUr1RbteAUxe
         mL6g==
X-Forwarded-Encrypted: i=1; AL+hErELD/BvJzGdYtMrJIS4UahRcTJvaql34soECc3gW1ZUjCt1vsBRL1P+O8dopmu6RWoXMDwUAg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+sqbmBBPeY2zXgq5zsvWTqbxPinnAwsCsCITI4BRoi5FYlSpRo
	A5uD28RLrl95Kqw98yExbguf5qCMTeBK4QDihJaKW56UGNNOzAlrb125Di8EfRAUsw8=
X-Gm-Gg: AZFdTZcG3HP7Q/4+CCZg7Vl63dfChGd4KRoFInoh//6qgtnWYSvIhRAG0xS78p9jEP5
	r3JG2rSW54M5WUY2YB/RmPOqv7+PJ7qtESBZejmBcK/jpwnyiT3yMarN2ce3F/oCtZLHP3b1DWk
	1P9ihYV6QOMN6nqcSVV12+CJqUt/z1yiRSr4jzas5QF+53NOIOEsoWjiwjKgVLugO1Bc+iUiJGk
	nL2Ap4DLNXAczinpYy6ceOUMRnUAVfevaXMhGVFYckQBdRxJrDrPlfOp1Ma8/wBp31wFvDYpsiV
	YwozHxDhMx7g186HmEAIRx8JYjcaVtRtU5UEd2OMfmILIEW3FiLZMLVXU7UALtOxV2cfYep827I
	bBISWokCZRWIolUoxuqq8PQnnJuQ/q3DfwarcapxccG5lFD3ZEtaiOmU47HP3Nw58p6b3q/HQZD
	s1ezEZZ6fG5uU7YKvMNV1IgmbDuIv+9AoDDPXKVsBGrbW9ywy5D0vtWxxoFyMvUJmy70jQmDD7N
	xq09EWI2qrltQa/kXzqDX2r8SeJPdlGl9ZoBGzLj67RjCFS23HqxHSKmE6coXliRNHPaqdwtwMQ
	WIg=
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-38751e585ddmr1912937eec.0.1796389276099;
        Fri, 04 Dec 2026 05:01:16 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm8031675eec.20.2026.12.04.05.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:01:15 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZSuY-00000009FUI-1gIH;
	Fri, 04 Dec 2026 09:01:14 -0400
Date: Fri, 4 Dec 2026 09:01:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
	Alistair Popple <apopple@nvidia.com>,
	Dave Airlie <airlied@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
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
Message-ID: <20261204130114.GI1074888@ziepe.ca>
References: <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
 <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
 <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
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
In-Reply-To: <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>

On Fri, Dec 04, 2026 at 11:29:13AM +0100, Christian König wrote:

> In the meantime we had a call with a couple of people and that
> helped quite a bit to exchange the different views.

Personally I hope we are close to a breakthrough, everyone has put in
a lot of effort to understand each position in this last few weeks, so
thanks to all for that

Waiting to hear the readout from the call..

Jason
