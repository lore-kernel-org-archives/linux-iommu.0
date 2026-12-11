Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949831;
	b=C3lDEtNN1uMIZN6S6DNbAthrnucncXfUhbu8YLZ0UbZZH+t/2BqUl2TEIfkcxBTteR5N
	 BlDEcV22plWpvmXL7TSdq1NEGODRr3rmzQCMXZDTpI3lb7imaTZ6Iy5dY/AzG/b0lHB4/
	 HMlJOCKsS+qo9oqC2QOBYUXC/wX36+W7Q50t0CdXguHqgv4cgpTqakpraOYcu2hAkzR7u
	 7c6ETmu05hDODX72HLtTLXqZmxngR5MMX0g3Z38jX6mtiaGJrB8KyN6amoIPHkfZfNT6h
	 DXGLoRvqkvzkDRCRPRx0Gs4+M8aLmeKFmuttwdbjHsqv4mB48vS+qmJGuOktgkPncWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949831;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=gATCfxk9/lZPpP4Jx2hiBIIrufJiekvr4Gwmy743RYU=;
	b=kVDl3GYXLrMgrnq074nX/BibRQ+ONwg9b4Qp/ERz9ZW+oE++5DFz5Cl7U/uaiUAeoL+5
	 71MfG/1DdYrdWcD4gchZ4GegDV/G2jlC58rcGfgFdl5gw96dHzRDEmhmOG7+r7PS2aqp1
	 GIkymFu3JHxs4Pt3362ATFyp6too/m3mge1YKjZ7xqgP8d6hFqrTFCwkDowbrVIpLbIqA
	 grOrO+plHLnvGwRE9pog5c1np1EzAApieXv492MXn1M0Zwksv31U4BYIauBKYSyd0nxAo
	 Ig81lFD0bwTyvOCGqH0uCD/wDiWFV4VvPgWFWM+Ew/tWfsdAYrycxY32yY3Kw0KU7VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=tFPrghGT;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2FBA606A31D
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 00:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=tFPrghGT
Received: from localhost (unknown [4.194.122.170])
	by linux.microsoft.com (Postfix) with ESMTPSA id AA71020B7167;
	Thu, 10 Dec 2026 16:43:38 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com AA71020B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796949826;
	bh=gATCfxk9/lZPpP4Jx2hiBIIrufJiekvr4Gwmy743RYU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=tFPrghGTc3cum0ABb3c1Ir8i2M2husW6tKlvsxMXJ15HssJZ6QC2ieY25cIpF1Kmt
	 SLdotWrIKe0AubcF0huq0mbckdcsXfT/sBInyjltebSIKjU2UATcrE9PBXmBf2ejdI
	 bq/7p7AfVHMBimxYuzFwNndA5bBgJbKMngJFdiEQ=
Date: Thu, 10 Dec 2026 16:43:36 -0800
From: Jacob Pan <jacob.pan@linux.microsoft.com>
To: Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 iommu@lists.linux.dev, linux-arch@vger.kernel.org, jgg@nvidia.com,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, arnd@arndb.de,
 jacob.pan@linux.microsoft.com
Subject: Re: [PATCH V4 5/5] x86/hyperv: Implement root partition IOMMU
 kernel only driver
Message-ID: <20261210164336.00001c6c@linux.microsoft.com>
In-Reply-To: <61a85f4b-b2c9-1b31-b978-318d5c2b86b3@linux.microsoft.com>
References: <20261105020106.3496339-1-mrathor@linux.microsoft.com>
	<20261105020106.3496339-6-mrathor@linux.microsoft.com>
	<20261110221905.000009e2@linux.microsoft.com>
	<61a85f4b-b2c9-1b31-b978-318d5c2b86b3@linux.microsoft.com>
Organization: LSG
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Mukesh,

On Wed, 9 Dec 2026 17:49:21 -0800
Mukesh R <mrathor@linux.microsoft.com> wrote:

> >> +static int hv_iommu_map_pages(struct iommu_domain *immdom, ulong
> >> iova,
> >> +			      phys_addr_t paddr, size_t pgsize,
> >> size_t pgcount,
> >> +			      int prot, gfp_t gfp, size_t *mapped)
> >> +{
> >> +	u32 map_flags;
> >> +	int ret;
> >> +	u64 status = 0;
> >> +	ulong npages, sav_iova = iova, done = 0;
> >> +	struct hv_iommu_domain *hvdom = to_hv_domain(immdom);
> >> +	size_t size = pgsize * pgcount;
> >> +
> >> +	map_flags = HV_MAP_GPA_READABLE;	/* required */  
> > Why required? If the core asks for write-only, this still grant read
> > access? VT-d S2 PTE has separate R W bits.  
> 
> Hypervisor will fail the mapping hypercall if this is not set.
> 
> > Maybe reject write-only if mshv cannot handle it.
> > if ((prot & IOMMU_WRITE) && !(prot & IOMMU_READ))
> >      return -EINVAL;  
> 
> That would require urgent addressing of the iommu core to pass R.
> But, in general, if entry is writable, read has to be ok imo...
> so i agree with hyp team that this should be ok.
Actually, I think adding R=1 permission does not further violate DMA API
expectations in that S1 PTE (when used for paging domain) has only 1
bit for R/W, when write permission is given, read is already allowed by
the HW. See vt-d spec 3.6.1 Access Rights, AMD v2 has similar rules
Maybe just add the above as a comment.

Thanks,
Jacob
