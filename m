Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450184;
	b=XXQHnwCqviYUKV7Z2TRf0UTwLm6fTbTcpaTyfxkteWMNwpS4H9T43KmFGOFeccdoAHeR
	 OzOvHT+o74dN3aPIwwPQmxGZNyyTDdb+Cy084/CcCZ0vLGP1AEFrx4yqtVYQ4io24DWZ3
	 MDVzhGEb/3z65NlDpEDACLqz9mQZqaXIn75aaShju3OjQdPyGOHxYZGs4Ps5jsI6v8D+5
	 VSI5GQBzukZyz+HXVDUXXKcAcAe2X7rXVsaP5cuQ3y4MAF5+xHvfEl3Dc+50gkxEKJXVy
	 DbLm4UYsQs+Oa8STdpixkeux3eU3eJZ3Oa7uKhZMhaWn6w0CAfXtHD5c1Rpa3KMUVmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=D2EjgxIX3QK3Uary96geyTiHT+FYqnndMArb8U1rlk0=;
	b=HV93ad3XOE6eL8pjUaAeQqZARFTxxQflGF8nPmhD9u210ge5esUx22HwTGQjn0xPfMdE
	 aGeT343ZFltS++Gl+naKHxBxu/DGuuoLmU/epobXyOHuF//pPEAHO0FQvLc0FDxY200RV
	 VQdi+rdfapS+C6fj7JnVwERBnqU6RlQ5i/GjnKUU1uiPGl1hZ4svHqBY5zEnYZV+GvUIC
	 bUnRu7Sz/fqQcJyt3BuU44q53otsne1JJ/NK9ESVeCXbFLvU4FozG71Xv5Quoxh+JEOgk
	 T5noTxBzVIVKm0HZHzqBouqrD0gArxpnee1CV7S3jjPiP4UUd8h0mBB++G8MNvhcLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TH+ZWTqv;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE78606A320
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 19:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE78606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TH+ZWTqv
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd7ee932ffso13775e9.0
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450182; x=1798054982; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D2EjgxIX3QK3Uary96geyTiHT+FYqnndMArb8U1rlk0=;
        b=TH+ZWTqvrsuiyPy0DLPYeGV0+pkXeHV4HdGZ1UtE7UnvOvjd1Cs9JHOAm5SU3nvf2G
         /7ss8rFrUHSWrEdtu7tbDODqqRsvnkIV1QVjyPO4UFBeSOO0fKX7mvZz9P4g50BTwPNs
         7hWPz/0Vftgc/o4hgog4ypAStQanuKwuMV5GP64oCiYd43n+NEGDt5266oktPmRcMChS
         H2tlx9BKItDu3A+YLktj8O+JUZsiO230jtP0+P5Kbv8qPQSU7knz0w7zdVDnFptSJ02p
         I3kQ28UG6k6XH6jOvnSNY9dMmUb/DRUWe8e/ciGQBkXbtVFpWxuLDvGMfJdUGqi0JOxi
         Vz8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450182; x=1798054982;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2EjgxIX3QK3Uary96geyTiHT+FYqnndMArb8U1rlk0=;
        b=YjAhpLLw0838xP8vNl6tBjBo9zU23mVnZtJsJMdN/kcgmFb/CaixdMF/Fy2sMPdRyI
         S/lsE0rFfKDSUVoJQAsCW5w6AhWPz2ZFTg6pU4uZKWxf99tuZ4tcYD/IYr3HVd02GO49
         OIKXm2yjA0GHMBlmMTjXa5vgcHUrCUXC9Yc7j1+RcKxnDSAqBwynv3gOzmoimvIOQiME
         f7/S5dgIdtihXDP9+A0d1Sm7oMqL1BhBwaLLHQQZ5Nz24dgRY4eMKOQpd0NiV0PIl7gU
         3lBBgNDea2HoSgmj+gBbiIgcFhkXsDc4YrKmlesM8UzWSGuEDJp302xzeYIOgQqHhA6G
         j9gA==
X-Forwarded-Encrypted: i=1; AL+hErEC2k7Z25USCKjhZx8vPKl6EH4ZKj/KBTCYn2cfp0T6l131wKSdeXb0+5KjDH7Lkfsf0+d1xQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2g3PgB/bX0D058qUpmduX4UgMbpUkLCiJVMgyJghQUaRMoucz
	JA5ELV0Ht0+ajY/tkDIx0uNQpKbEKPyiCExzGvozVSmtttXwxbob9LbSBCkVk3tJ2A==
X-Gm-Gg: AZFdTZd7qq52e24rgZXUZuWejGyALxeMs1UUer124Cxl7YJeURPZQmj2ZB6MMGie6oV
	EZ8PM/07qdyYdzR4D1nvsQwIP6AJblJld0nYqY7jTyJ8pOc2n+i0uSe5qH0qCa0tpMVMDlezWXQ
	LPgccOEm2PYwfMxfAi6XDxJFvyS9AHkiyhuob5ro8dQsmLwtz1Vp6uDMQlJrN/B5jSWFEjfViCS
	YD5/QevEPKT+TASkW30DXa2M7iLSBrnk5ReybPh/PDqf7I5Ur01dKci/ywUQg2W2JZUjz0offHq
	B/oO0KLbLNSL3xFtGqhb6nCXZk49hA9JljXAiE1sY4w1toEXelwTi8sWzF2JNrM1ngNsDTHz5L4
	i2AdLGjKcLPKv0rxwWRM3EmzK8C2FB2XaoKuuCzhyAHYV13x7Ixkjjc9ONYHyys92MbReMxj9EN
	uwie5TuI/8le0KDVLSYMiDmuNpV9b5csVeYajI8G4mfJUa67HsUF5djnByQSIGnuS9/ZMZRo6rI
	wIVlXsrCyx4pAYZoyvjeHuQAUTiODsPXvid69AmhY1Vq1pT5RawebxfCxZLVmooXGZLVhrR7dsL
	VrzCnB88brlPn+vZsLwpBzsx6owvJVaLxZCMlDx8x4gce+q0tzliYEfbFO9FFS+8VrRdAgh0MXY
	yzwBWfldpj9pxO7PY
X-Received: by 2002:a05:600c:a30a:b0:4bc:899:729b with SMTP id 5b1f17b1804b1-4bd9a243ff2mr22105e9.32.1797450182196;
        Wed, 16 Dec 2026 11:43:02 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm150215885e9.5.2026.12.16.11.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:43:01 -0800 (PST)
Date: Wed, 16 Dec 2026 19:42:58 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	aneesh.kumar@kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	driver-core@lists.linux.dev, Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <ayLpwmTtdOXym2V_@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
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
In-Reply-To: <ayLb0nMus7Nw6dHx@nvidia.com>

On Wed, Dec 16, 2026 at 10:43:30AM -0800, Nicolin Chen wrote:
> On Wed, Dec 16, 2026 at 05:20:27PM +0000, Mostafa Saleh wrote:
> > On Mon, Nov 30, 2026 at 11:33:58PM -0800, Nicolin Chen wrote:
> > > @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
> > >  	struct platform_device *pdev;
> > >  	struct device_node *np;
> > >  
> > > +	/*
> > > +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> > > +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> > > +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> > > +	 * standard SMMU for now.
> > > +	 */
> > > +	if (is_realm_world())
> > > +		return;
> > > +
> > 
> > This seems like the wrong place to have such checks. Shouldn't the RMM
> > or the guest bootloader enforce that and not the driver code (i.e
> > there is no handle for it and this function will return anyway in the
> > next line?)
> > 
> > For example in pKVM, pvmfw will check the DTB to reject any silly
> > configs from the untrusted host.
> 
> But CMDQV is not a "silly" config. The SMMU HW supports CMDQV in
> both T=0 and T=1 world. Rejecting in the firmware would be wrong.
> 

By silly I mean inconsistent, if the guest can see a cmdqv, it should
be able to use it, otherwise it shouldn't be in the firmware tables.
The device tree describes the virtual topology of the guest not the
physical one, and then make the guest rely on some heuristics.

> > I'd expect that CCA to have something similar or it can attest
> > it from RSI?
> 
> That's the missing piece. RMM spec needs to define the RSI first.
> We'll have our CCA team working on this. So, until the kernel can
> attest via RSI, it has to avoid enabling the feature like this.

But that's more than just the cmdqv, if the device tree is not trusted,
what happens if the VMM adds "arm,instdata-override", or add/remove
"dma-coherent"... at some point it becomes hard to reason about the
guest correctness.

I am also curious, is there any sort of validation done on the DT/ACPI
(for virtual devices, GIC ...) in CCA?

Thanks,
Mostafa

> 
> Nicolin
