Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389211;
	b=IWd7MgExe6t4WVKpQ1ZZHNwnKWrgIwFFjaBiqEZtFd1e5wBotp7U4IFwxoG8VvyEuDQD
	 errDi06YEGXndaKrRFQ5AhDP1LT56Em/WCi6/SWzyHryRAO410lbCaszJrkx4puy5ALyJ
	 XnR2d+oKyTPPSJxZkQ+73/FK8wEQcOuJ258SSavCJHBFUonZ8De+W6MRaEjBnXXXgmgE9
	 IyZoXDe4hQBSuwkqIzzY86CJA528pJryeRft56g90gV9fOsyova1Ab2RzZVUy3xgzDI0N
	 qqAXzPZ06dNiKsihIvyDE3pRSXy/6YaNCxoEXWUuO5tOsgUiLe9ETExUMFrHHYxnJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
	b=qUkl8uXwRQhTGf9/i97F+YCN29I3P4jR9RYMytGESqXHDUbgsRLhpVcGucduwPQdpnLN
	 q9acwdAWdYAE8wLch2CJu9PbjXLGCGnzEXbkyad8/oLt1nIG3bR8Vo9j1xRYYDW7ndAMB
	 HLsmf8TGxBqYalEjE6R/RuKl9Un9WgJw2P8gOrI/m4T7PNxYxXHWIfop+W+vthUE5kmzg
	 lVztIHesoZM0lI4e956VN7xFbnLGtK+RRmDAx+DETP8pWveiJuIpFQ7suCr3O4kahjkAT
	 7JXisCmrJTBJDavv46LFrSox56hhqOjRmMDAGljrWhsLpleQXp/KSpZ0AVAu4abmXVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=g6QgHM69;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE22606A32D
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 13:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE22606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=g6QgHM69
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so943097c88.0
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 05:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389210; x=1796994010; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
        b=g6QgHM69KeqeNlf9mByM9bvpPOv+FnymbrSsOBtlfK8Dw8jDlkRUU6o4M3iZ05d+ZC
         K+L6ja1ihKadO8vG02nWFDxVxCmcuEMTbWhRGmTfJr4xd2rnO8vdv20dcT3kltVfc78i
         yl15aGXUx8jTPvzOwMjROYrQOJq7lPaPtyN/kyX6zrApvag+gWpRPAX0XXHZ+IlEheTX
         bDFbREp2GTxBqSOZvbZWp/G/lvXouqjYqw03I+no4j1dYBVazq0zYtxxKPWjJrUaV7wB
         lo0G8isOCtjGdpFD+NkabyG+mnJ2rM0UWdMXH/ude1c7tJp54iA3iuPNJ7hPTyICLV3t
         tvog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389210; x=1796994010;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
        b=r+xc6bAQ6OkYMOAbDjk6jUecazzkvR1+6MYWABk/F1BHwvGXoqiQuysf6ffyn5wS7n
         fMYLc3whh5EzwzgprJWjQGOIF4K6QlU4PbojJEonVGpyC28GAFyRGYJghUShfRXprXtG
         ppcJJTIpJZMNxVqO9VBbTGeZr8UsEYir65QoBQ/DNz8EYU+9APVDnJps0fBhVKYk8B2/
         MX4KYJTvZVh3pB7aV/AR2XFdvWvVl4quaSdsemkpdmUuJp9YNhOL6vwXJ7MxAbec+073
         IiSzptRrtXo3wxSb4vl6o/rBorqOCd+zAU4qKfr0xbpFHID4qf523Prds0Hwi3iVJAak
         bWjQ==
X-Forwarded-Encrypted: i=1; AL+hErEBC4BIW0GQmIS7VHzWSoPNOExb4GKmwDAMJMyB7l37w4JYfiEk+CLp/tdyFB/mOMPyvMrICw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Wfwx+F3Y0rJVb92kdOFciQzy/JHMP6KRtLkn2GdFuCTkOgVxG
	bmLj1JvBNpAEW2iLW+BNyx5m+IkIVs0SAH5ddP8r9l+rhc3g7blsX5+A3+3fyf+A3h4=
X-Gm-Gg: AZFdTZcKv26rBVyvtDNCH4aEy3jqBBJKC5V+hYpVAjlNnE/EW3AExOcW5i+EE0w3J4Z
	/tD8Tgz+eV22HWzSecqcMxechG0/h8F6ZKgrtaq30rXLhVKi33Y86BTqrHS+lnxaQOfTNrYUup6
	+H7VHvjilY33mlVj6jFYZWY6q0gcX8wDsLZufSOvokz5nbhcXSEWbN09cMjfTrvCAh0ob8Fe1rq
	rZjBnvppOjIrhwqcBNjDFD2+2E4A1WQT/fKMgEOFqhh5Bc7zu4ES1jVasmXcbbRrzDpRB+6Z2iq
	zaAWVVt/VurgHZS495MJLWuLaN8SnLvse6cdSF/V3c/SMZHWTGHYWhLN/+fxNsQ/vRRT4hdIuRa
	sVo5f+4MdPJd2ECWdTjAi6LBdXr0z4tba8fK4qQF/ua7CiWa20MQmPVwjDdZaeb5nymFg1UVEuN
	caO6u5rxXVevnbuJUpaGARC/NrSMAS7KxBxoSGOkgSbh0EHeVVU8L+WiCG7i7OpONZsden4h2Oy
	ab7G7pnIxlys9zPW79sGFi1cOsVgRUNMjaIAMBeZTf19RlgBWZVtopf9rLEn+DNXBVYlCJ6lson
	3aM=
X-Received: by 2002:a05:7023:e4b:10b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5d705e2d9mr1965389c88.5.1796389209725;
        Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm9263297eec.14.2026.12.04.05.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZStU-00000009FGT-0Sit;
	Fri, 04 Dec 2026 09:00:08 -0400
Date: Fri, 4 Dec 2026 09:00:08 -0400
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
Message-ID: <20261204130008.GH1074888@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
 <axEBLdsRSxIauygL@nvdebian.thelocal>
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
In-Reply-To: <axEBLdsRSxIauygL@nvdebian.thelocal>

On Thu, Dec 03, 2026 at 05:33:54PM +1100, Alistair Popple wrote:
> > I can see this working for the common cross-device ones, but I'm not
> > really sure what to do about transport specific things like ualink or
> > protected VRAM. Since who would write/control the swiss piece of the
> > library in those cases?
> 
> That might come back to what Christian was suggesting earlier - separate those
> cases out and for them dma-buf for ualink/nvlink/XGMI is really just a way to
> hand some opaque data back to the importer.

They probably have to provide their own swiss library for their own
protocols.

A library for phys_addr_t, a library for ualink, etc.

They have different opaque types and there is clarity when they are
being used.

Jason
