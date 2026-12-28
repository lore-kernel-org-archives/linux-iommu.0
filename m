Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475026;
	b=AGhLqauzetH/JA910pVHQNjK22JuVKG3n2orjrqcPjgXRcmd1si1LxOpAEi8DpfQRlYp
	 U5w5D4kaCZbCXQ2T6wfmWXX3ZxQzI5q/tQPWpvijb/zy5wgDbXyaCg1WGshM/79hl2Ua5
	 TcDxzmIdwqEVDd7urTokP6QYs/pwtEjpAkkO1NS+NOufxSlcVQWvW+X4TQzuiFNDtCMvf
	 0dolY94LlrCl3owl+VMYxiSXaDS2vngB18WTUDxfrtr6PpiVSJvgR+u+gR1ENW5+7VV2c
	 BE2QmD37RledXvWYIdTbJMIm4LeKnNDVXy2njkYH0X+wGK6TiTIiRLqJy2yA67tH4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475026;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0Hk7ldU9VroBQst4KT7Y0y1FWFh3GH04r2FJn7qZ3HM=;
	b=I3P4XFZAgAVYSNqFmTVm5L3fk5rWWdlCiengUXNg+O7Tj+xLyWdly/b9qnkda0phzPIZ
	 o3eGUbUoFCpGKz5xIeUGw4Vi9DwYj3SRzwzAaOo3NK5C/uDmMKyXQdf7QsSvTBmc2phQe
	 EHsWDIafUgxxHL/JNJYtYbcH+8A4pZrVqDf+h9bLplJ28qhci5qqVa8Ms4YQMvGeBRI1Q
	 0CLWiC33OQvDibYcGO+43D+1fafWknYBIBiFCXocNtpmZ3ZPNfD7P/CMCUItPDjroIB65
	 B81r0gc0Fy7XGz997/9EhgLDwruWFf/Q6aqYWbEVM6EtHxxN3ZsHgVYhwbgOGc6lg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCWz8BYO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B25606A682;
	Mon, 28 Dec 2026 16:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCWz8BYO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8BF1F000D9;
	Mon, 28 Dec 2026 16:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798475026;
	bh=0Hk7ldU9VroBQst4KT7Y0y1FWFh3GH04r2FJn7qZ3HM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hCWz8BYOgUMipenCwsv6Aq+wOdrnWp4c8gwto/3cp62uB89KyabUn2ae7zjhboytl
	 YYqYSAJbKN6U7Jc+O2OUCgQ5RVTdBYHM83b+/XKj+57kMYJMORQLVJiz8A02WsIEL5
	 GdJBdtzln+f9zJaUwSn9bDSWgqh7ckOZUlgHh5XCN0uTaXW1qHUr7SlCzRRTSTVN2n
	 xgb/9PsTu/8b4SIRnOj2HwBqkEk0g/AQnHA0rpKfEb+Cg2o0UmdbsVyF1CUhasz3yF
	 tLGXwplSeH9XQxv/j/Vl/7Na/4GklvZB/72kO+OslPHYgGkXepo2ctUtbQeVNU5tGb
	 cuuUwosFwSL6Q==
Date: Mon, 28 Dec 2026 18:23:38 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>, logang@deltatee.com,
	krzysztof.karas@intel.com, sebastian.brzezinka@intel.com,
	joerg.roedel@amd.com, iommu@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] iommu/dma: Only restore the scatterlist entries that
 were prepared
Message-ID: <20261228162338.GA20225@unreal>
References: <20261224064103.3521954-1-gopikrishna.garmidi@oss.qualcomm.com>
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
In-Reply-To: <20261224064103.3521954-1-gopikrishna.garmidi@oss.qualcomm.com>

On Wed, Dec 23, 2026 at 10:41:03PM -0800, Gopikrishna Garmidi wrote:
> iommu_dma_map_sg() stashes the IOVA offset and length of each entry in
> its DMA fields and adjusts offset and length in a first pass. When that
> pass fails part way (P2PDMA not supported, or a length overflow),
> __invalidate_sg() is still run over all nents entries, and it adds
> sg_dma_address() back to s->offset and replaces s->length with
> sg_dma_len() for every one of them.
> 
> Entries the pass never reached still hold whatever the caller left in
> their DMA fields. For a list that was mapped and unmapped before, that
> is the old IOVA and length, so the caller gets back a list with
> corrupted offsets and lengths.
> 
> Restore only the entries that were modified.
> 
> Fixes: 30280eee2db1 ("iommu/dma: support PCI P2PDMA pages in dma-iommu map_sg")
> Fixes: 1c8f6308e557 ("iommu/dma: Catch scatterlist length overflows")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
> Found by reading the code with the help of an LLM.

It is overly optimistic to expect some entries to remain valid after mapping
part of an SG fails. iommu_dma_map_sg() is called by dma_map_sg_attrs(),
which returns 0 for nents, the number of valid entries. Callers can no
longer do anything with this SG.

Thanks
