Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980639;
	b=TC61/raVV0oJPazs5e6ryouzWuVbYLpaKUyg1Kbs9oCzYUa1cjk7zHmITBA13H7lKNtO
	 PBW+DdpfgQqonLjvy0/q4tGFvONUQ8gqWYCcMwAvzNcuY9bp43LWF3KJpIFd27CqDfCav
	 J3vaLtC2QJj5S67FddMgSN5V/wuOlL14IPLxM76/SoOAcl9EYmOD0D1SHivaGflPV1kgG
	 TkraNx6m8btWvpd8aMsSOM5qmshzvhtdhaNKANbbnsMlMCabYus5ZA7DWrkSaUeINT/qw
	 Zray8WBsL97h3wdMJ9JbKLUxGu4cAxVcPsqLkfYmcYpU1Jp68s6stUItSSIUvXY5fVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980639;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Organization:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=F6iwOAkBDRHLTS5tLNK3iGjwFDKvxY999IKu8IJ9jOc=;
	b=EYJ59N+2wvfrXPTBuxydzXnzDh+8vLNAa1GfKf0oug9g2Jt1fS4CqsuZnoMk/s0+gNYy
	 ol9Fxa0pLfSP4ipqMTK8u0tNErxfI2KT0MFCqn9sojPkXDbj8ubFz/CqDlEVAA94FsO0Z
	 yxfLMRRqVo2/eVXOjr+sts/bLURvfZcSgIOevaMLQEbfrkKG7K8ScbwIFNd3d68cV/VAq
	 7i+qHSzFxZukRbLNPl64sM5AeTnirTmOKthEumO3Q8WSRjZiy1rE8qd3r661+jkiCl/gL
	 cjgqRJRoIF3qvfZIE3IrqONZxXwPnmKlPjMutYeVYiwgMbXwAGLIv7l84fXdnNPAMZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wkq3ewXV;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473EC606A31D
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 09:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wkq3ewXV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796980640; x=1828516640;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=F6iwOAkBDRHLTS5tLNK3iGjwFDKvxY999IKu8IJ9jOc=;
  b=Wkq3ewXV8Q0Fy+yP7wdpjpaHBWrdHMFzwZdEfZhcMo20EeJpHIFKjWRP
   D5bWtHJXkx/sI6hqfVG24iA0tq0q/Czlc13mu51aYUjed4w6fAIGKCgHP
   asmA0RwztOPtCh2ZgncC3JLEOKv1804uAL00+h0PhscYBajQaH+t00P1r
   BBJaTiPKNtlPMOU2jGNlnbFZPM+ZKWjN/qqpoFj99OviE1EulR9IfgIpc
   PuObL1YfZN8dXR/Co9BjgXisSt4fK+JlhBpis/VEKdmXsxTn7fjp2A/yx
   IBxLEFgGj/r2XURtqbDxYjqzntOx9YY94KCiZK3gIGAcaxqAPl1QmWFZb
   w==;
X-CSE-ConnectionGUID: 5jzrRlY6Qrab+7fyFblg1w==
X-CSE-MsgGUID: tbONpxdNSAye76UEF+3jpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6007181"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6007181"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:17:19 -0800
X-CSE-ConnectionGUID: ylZPUTV7T+qcEU8TUbqnsw==
X-CSE-MsgGUID: kkDhY6CiSoOg+QbcV8BdAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16003824"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO [10.245.244.175]) ([10.245.244.175])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:17:11 -0800
Message-ID: <429082c4b6a5f340439c77b864eb01df518cec56.camel@linux.intel.com>
Subject: Re: [PATCH 00/17] dma-buf: Introduce dma_shared_buf and
 dma_addr_list to replace sg_table
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Alistair Popple <apopple@nvidia.com>, Karol Wachowski	
 <karol.wachowski@linux.intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
 Christian =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>, Philipp
 Stanner <phasta@kernel.org>, David Airlie	 <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Rodrigo Vivi	 <rodrigo.vivi@intel.com>, Matthew
 Brost <matthew.brost@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Leon
 Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, "Gustavo A. R.
 Silva" <gustavoars@kernel.org>, Alex Williamson <alex@shazbot.org>, Kevin
 Tian <kevin.tian@intel.com>,  "Joerg Roedel (AMD)"	 <joro@8bytes.org>, Will
 Deacon <will@kernel.org>, Robin Murphy	 <robin.murphy@arm.com>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, intel-xe@lists.freedesktop.org, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, kvm@vger.kernel.org,
 iommu@lists.linux.dev,  Alexey Kardashevskiy	 <aik@amd.com>, Mina Almasry
 <almasrymina@google.com>, Baolu Lu	 <baolu.lu@linux.intel.com>,
 chaitanyak@nvidia.com, Dongwon Kim	 <dongwon.kim@intel.com>, Felix Kuehling
 <felix.kuehling@amd.com>, 	jhubbard@nvidia.com, Karl Mehltretter
 <kmehltretter@gmail.com>, Vivek Kasireddy	 <vivek.kasireddy@intel.com>, Xu
 Yilun <yilun.xu@linux.intel.com>, 	zhipingz@meta.com, Danilo Krummrich
 <dakr@kernel.org>, Vinod Koul	 <vkoul@kernel.org>, Frank Li
 <Frank.Li@kernel.org>, dmaengine@vger.kernel.org
Date: Fri, 11 Dec 2026 10:17:08 +0100
In-Reply-To: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
Organization: Intel Sweden AB, Registration Number: 556189-6027
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi, Alistair.

On Fri, 2026-12-11 at 19:31 +1100, Alistair Popple wrote:
> This series is a continuation and rework of the DMA-buf mapping types
> series based on feedback from the DMA-buf maintainers.
>=20
> It aims to allow removing sg_table usage from dma-buf whilst also
> removing the private interconnect hack in iommufd. This also allows
> iommufd to map other dma-bufs. The aim of this initial version is to
> gather further feedback on the design direction.
>=20
> It is a simplification of the dma mapping types series [1]. Instead
> of
> trying to solve both the data-type and buffer placement problem in a
> single series it focusses on the data-types and the usage model for
> those. Buffer placement can be dealt with at a later time.

Does this mean that any interconnect negotiation and re-negotiation is
intended to bolted on top of this if implemented? That is, included in
"Buffer placement" in the above sentence?

Thanks,
Thomas
