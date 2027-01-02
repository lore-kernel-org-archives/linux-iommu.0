Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891950;
	b=fzKyjWf2UP6MYc8schFGAI77dwiZtsDY4TsTVFg+vxSbMwVG+3XcxDOGUHZqoklL94YS
	 eJ+eznuWYVgc/UNrZ+PVeK3MY2ebOfDlWp+eiHowRMk2ZhQOauXiyUW0NUDxMLqTC3XaD
	 2vxe1I+gADqj4hjxLgwYgxDML5wcNyA1Km20sEmLsR6jwjYSCPr6RkEXe5XKzu07PZOh1
	 DKXxvWML/wB+AiskTMFbqDaTpc8/foNiGkLNPx3vq+26j6P6dRrntanKQAHOtq/UrdBM2
	 So7v+zgJuq1gNOvK8O6DCV5giMgogQzjB8x/G8TgHXKu9a1bO/xRVYrgnarmwpd3OLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891950;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rYploBsNt3vDpfyvn1UNlN2V59C5XcMdbwAB6z4tvtk=;
	b=HKqjC9mRW+kCUezTXCM4IcztxDO5ZifDp4Qw3vnOVd/rzH7gr8PwZATlbtr7QRr/qMcP
	 8iRmHNq5/odRSih2lUgjQ8qPOL0nInIvxNBkWJ2WsOnK519OKdk5+soQ/7c9PIyI2YiVW
	 ydEQ1qNoqd5V+W5TFNv4P2uVw7BR38QAW+JkFeDfNwdl+KEV9qtwyJm8X6Xa+ptd+meLx
	 fE6x7EtNg/uhGIeDqmSXNqSHGaQqsmCmSyJldBMJLU3w3Tlwd9dO6kbC1Y2qhrhRNtB1E
	 3dbY/XJlH5PuguWUAlTdYcM6aXpuclGfkmVf3OtENcwcls9huwZt59b4JExZGEQYtZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJ1xI7Ik;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32321606A31F;
	Sat,  2 Jan 2027 12:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJ1xI7Ik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 351501F000C4;
	Sat,  2 Jan 2027 12:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891949;
	bh=rYploBsNt3vDpfyvn1UNlN2V59C5XcMdbwAB6z4tvtk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RJ1xI7IkYuzhICANC/Q62bI5xR2Kmpi3lCgb5gtX6MBcEhBBSTZSwMwQajquqsYZM
	 e4fJaANkpMxAxZQ/fZboWE4mPXiN8eKPnZwZCfXtwVZGVHOHMojjzeOZBGyQAl5RyR
	 h/Hai+AmE5XBwshlmMTHNCCRuxC+YacIoFkDdtySgfyfjJmPwmYbMH4CJLPF2R5Y1l
	 3Rxg5/S4FSLe5bbPYRbU9XQ+Fc8YAW/GHrGQjXMp+QErXPURB/jGKyndkQX35VLycp
	 k+JFRH5RrbwQA57T7O9VjvfgCdqOUEPCEDhXduvldE8L0TtF75ceii9v0/xVBLebk6
	 VSBykKGLKnmDg==
Date: Sat, 2 Jan 2027 14:12:25 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>, logang@deltatee.com,
	krzysztof.karas@intel.com, sebastian.brzezinka@intel.com,
	joerg.roedel@amd.com, iommu@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] iommu/dma: Only restore the scatterlist entries that
 were prepared
Message-ID: <20270102121225.GN20225@unreal>
References: <20261224064103.3521954-1-gopikrishna.garmidi@oss.qualcomm.com>
 <20261228162338.GA20225@unreal>
 <0f405033-614a-4d17-80da-76f270165080@oss.qualcomm.com>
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
In-Reply-To: <0f405033-614a-4d17-80da-76f270165080@oss.qualcomm.com>

On Thu, Dec 31, 2026 at 10:48:28AM +0530, Gopikrishna Garmidi wrote:
> 
> 
> On 12/28/2026 9:53 PM, Leon Romanovsky wrote:
> > On Wed, Dec 23, 2026 at 10:41:03PM -0800, Gopikrishna Garmidi wrote:
> > > iommu_dma_map_sg() stashes the IOVA offset and length of each entry in
> > > its DMA fields and adjusts offset and length in a first pass. When that
> > > pass fails part way (P2PDMA not supported, or a length overflow),
> > > __invalidate_sg() is still run over all nents entries, and it adds
> > > sg_dma_address() back to s->offset and replaces s->length with
> > > sg_dma_len() for every one of them.
> > > 
> > > Entries the pass never reached still hold whatever the caller left in
> > > their DMA fields. For a list that was mapped and unmapped before, that
> > > is the old IOVA and length, so the caller gets back a list with
> > > corrupted offsets and lengths.
> > > 
> > > Restore only the entries that were modified.
> > > 
> > > Fixes: 30280eee2db1 ("iommu/dma: support PCI P2PDMA pages in dma-iommu map_sg")
> > > Fixes: 1c8f6308e557 ("iommu/dma: Catch scatterlist length overflows")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> > > ---
> > > Found by reading the code with the help of an LLM.
> > 
> > It is overly optimistic to expect some entries to remain valid after mapping
> > part of an SG fails. iommu_dma_map_sg() is called by dma_map_sg_attrs(),
> > which returns 0 for nents, the number of valid entries. Callers can no
> > longer do anything with this SG.
> > 
> 
> Thanks for the review.
> 
> Agreed that the SG can't be used for DMA after a failure. The concern
> here is the CPU view (page, offset, length). The caller still owns the
> list, and some drivers, sh_mmcif for example, fall back to PIO on it
> when dma_map_sg() returns 0. For entries the first pass never reached,
> __invalidate_sg() can rewrite offset and length from stale DMA fields.
> 
> This was found by reading the code; I have no reproducer and don't know
> of an in-tree caller that hits it. If you think it is worth changing, v2
> restores only the prepared entries and still invalidates the DMA fields
> of all nents entries.

I think this should remain unchanged in the current code.

Thanks

> 
> Thanks,
> Gopikrishna
> 
