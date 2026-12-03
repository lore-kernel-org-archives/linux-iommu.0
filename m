Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317720;
	b=SovRarCjPAnvAiO2SYhsqAgsBrFybuQy9BiOElFPmJVAimU1d7mfelCpHbxBb2I7Yy3p
	 DSGwaDMFIiBMGFe/cqyYAOanJNfZhMJhxNmXwFjWPtkkkkWoEfHaYXP7SJBSDaEWJ5N0s
	 wAtQ8x2VQV1gzozPH3fKWVCuYYTRFDAmQuip3JCT9jxJ9ufJy3DV2gM7WGa1gThA6fArc
	 aM9vurOP9aC5ttECkIi8jQEniYfyigkc/k2z67i9OCLW25x3JrgXxpT3xosTtxaKuBR6p
	 p/7FZYdolbv4vvSc8/Aj4DpLJ1BXsTgCg84CGiMT2lt5fcWtD1g+43McT4kyNuCxwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317720;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+OeTr0GwFpG1933FOR+D2QUDbWzvuRj8J5MXkc5gzMw=;
	b=GunSjWtfsV6ameCSCAOUn+SPP+XNkaE826vVmj4dbvqBvcqGYBczTQVsBFR04Vua09hf
	 lGyI5bGFpaITfKUaq+GfbepwzBg6tHydIGGodh1Ni5H8Ld/+HySDStfHQVodIaTYoSnB0
	 5LyPSfps3IBK07Pg2vtk7WnPbvmhmUUnF5E1HdO7BtNYBjaAH+igI5Q3KIczefsWt6X2G
	 Tke/6ETrgG6k+Pd0vcq+3lTlrJHuvytWqKfiJoNkBCwPLvWkPEyLId0ixNqtTwChNpXBr
	 BHgm23p+Wllt2+Rj9Qpa4y+wfPgVFHQSwnfNQ5UpcH9b38tC3Xz4xBDQmuaberomkTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J876seNv;
	arc=none smtp.remote-ip=91.218.175.80
Received: from mta0.migadu.com (out-80.mta0.migadu.com [91.218.175.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709F3606A32D
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 17:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 709F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J876seNv
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=LWvOFwJhfGY9xmBIKcG4kXiqTwDhy2GSaMEXKK36zdA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796317717; v=1; x=1796922517;
 b=J876seNvv2GQ54lpEKRxDYbrYLCASM4GmK5SGLFOOOtZHZb7KoEEovSqL/9J8LOZVuexllQH
 Str+OxX4KHJbPYkCNUcpfX8CTh/BxPAI6yiQRmr4abdWcw8xN8B3vZVFY6jLa8A2G6MWRpDI6kv
 bjoZpDCZXcBSiLrNdYfp7FRE=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id db02cdf63f77e59a;
	Thu, 03 Dec 2026 17:08:37 +0000
X-Mizu-Trace-ID: db02cdf63f77e59a
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 18:07:49 +0100
From: Andrew Jones <andrew.jones@linux.dev>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-riscv@lists.infradead.org, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca, joro@8bytes.org, 
	will@kernel.org, robin.murphy@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	anup@brainfault.org, tglx@kernel.org, kevin.tian@intel.com, 
	fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
Subject: Re: [PATCH v7 3/5] irqchip/riscv-imsic: Add MSI address list
Message-ID: <axGhqIlxUZxYnclH@orel>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <20261022154603.1374754-4-andrew.jones@linux.dev>
 <179623439658.978469.1721057549250097357.b4-review@b4>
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
In-Reply-To: <179623439658.978469.1721057549250097357.b4-review@b4>

On Wed, Dec 02, 2026 at 01:59:56PM -0400, Jason Gunthorpe wrote:
> > Upcoming RISC-V IOMMU interrupt remapping needs to map every possible
> > host IMSIC target into one contiguous MSI IOVA range. MSI message
> > composition then uses the target CPU's position within that range.
> > 
> > Build an IMSIC physical address array indexed by logical CPU.
> > Require every possible CPU to have an initialized IMSIC page before
> > publishing the array. This preserves physical address zero as a valid
> > target and guarantees the array has num_possible_cpus() entries.
> > 
> > The array size and each target's index can therefore be derived
> > directly, without storing duplicate count or per-CPU index metadata.
> > 
> > Signed-off-by: Andrew Jones <andrew.jones@oss.qualcomm.com>
> > Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
> > Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
> > Acked-by: Thomas Gleixner <tglx@kernel.org>
> > Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
> > Reviewed-by: Anup Patel <anup@brainfault.org>
> > Acked-by: Anup Patel <anup@brainfault.org>
> > ---
> >  drivers/irqchip/irq-riscv-imsic-state.c | 32 +++++++++++++++++++++++++
> >  drivers/irqchip/irq-riscv-imsic-state.h |  3 +++
> >  2 files changed, 35 insertions(+)
> 
> Not sure what to make of the Sashiko comments, but the overall notion
> seems OK

I couldn't find any Sashiko comments for this version
(https://sashiko.dev/#/patchset/20261022154603.1374754-1-andrew.jones%40linux.dev)

> 
> Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

Thanks!
drew
