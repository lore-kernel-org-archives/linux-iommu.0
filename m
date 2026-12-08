Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705100;
	b=BVs6zR+wBe3XZhZi6HNjpFtpxjhQb5g5iU6oplgxGCc7EBefWhVRnKA6Lmdyma/T/8om
	 bx1xbTY2VONdSL5obfNcTNL3s0oRs7XatkHcx/axbNMQFULIVknN/hXuxkkM6rkk748L2
	 mMfm97fkoT+vJVCwWky/1OhhfRTlkIEDDulV3cGf9OSYjkt21julqXHmXi3cgsVIf2clT
	 wbRjUAAp2zjKh0uLYYVt+qhBSZr3SqyaKj4Rq4KnFNL1MMg9G6sXGShaX5kU60IQt6Yjd
	 x+OATc3MnEsKU6w+pK49/dzjqGHKQqmJbf7OwNG1MoLb8yNfUWDmJD5EKQZAtxz7fcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705100;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2M8tA2X05k4wvATHVt3pHkUJFIYGDElGH09ukQJZsWA=;
	b=TeQ0H0UP+vgV3E50oIyHB8YWNsm8X8nGTikkQ0M3SkFeHUmm4N5nnAnt7UZWwjW67d4x
	 NqBAh94vGzPf4ik9jg0MFrccKF5dujWD+zEMDdZLnDicSHPvt7B2RBR3YHAq3pGdf4iV7
	 n2kI0nPrPBulXcTr3l0uAxsdPFCbuJNLMr1cAvWv/6z9xMDyfa/Z5TcqlCRc0+0NAfCer
	 kbuvXDXBlxTzsFHqhqPx2noF8iKdD0qUU/T3eshmjmTa2jn+KfJb311+lCpypQxPP3gve
	 QLpThwoxhedb/HI88lN8rsHGLmq+QRVIeOA6nIzFsSWucCFtHd2cDUXYj/rVGo+rUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d7PQDC6m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E199606A32D;
	Tue,  8 Dec 2026 04:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d7PQDC6m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1FE1F00A04;
	Tue,  8 Dec 2026 04:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796705100;
	bh=2M8tA2X05k4wvATHVt3pHkUJFIYGDElGH09ukQJZsWA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d7PQDC6mq64MRB5bJx01G4Lt11zTUm8LBj9FwNdleV20Ej4ZQfeVPAqrIII0l0e/3
	 jV09gUMUASv2t905+E3xqOPKMaQKhp+PgackX3+SjBKSY018m+phVw2MsX6ypYW43l
	 7Dv54mNnzf3+yEf+CVAwMRDmoPtyBLnyYmIUeJOg=
Date: Tue, 8 Dec 2026 13:44:53 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, torvalds@linux-foundation.org,
	kuba@kernel.org, bhelgaas@google.com, robin.murphy@arm.com,
	saeedm@nvidia.com, leonro@nvidia.com, tariqt@nvidia.com,
	mbloch@nvidia.com
Subject: Re: [PATCH bpf-next 04/12] net: bpf_nic: Add the PCI driver
Message-ID: <2026120810-triumph-email-a8ab@gregkh>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-5-alexei.starovoitov@gmail.com>
 <2026120844-marlin-abroad-828f@gregkh>
 <DNF04W61TCGH.P1DUPLYG91Y9@gmail.com>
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
In-Reply-To: <DNF04W61TCGH.P1DUPLYG91Y9@gmail.com>

On Tue, Dec 08, 2026 at 02:39:36AM +0000, Alexei Starovoitov wrote:
> On Mon, Dec 07, 2026 at 04:01 PM Greg KH <gregkh@linuxfoundation.org> wrote:
> >> Add the PCI driver. It owns BAR 0 and the MSI-X vectors. It has no table
> >> of devices, and binds through driver_override.
> >
> > Ugh, really?  We are trying to get rid of driver_override and want to
> > taint when that happens.  Please use a real pci device table, that way
> > you get all the proper functionality of autoloading and the like.
> 
> I cut autoloading out of v1 to minimize the diff.
> I didn't realize driver_override is frowned upon.
> Will drop and use real pci table.

Great!

> Say, vmlinux ships with two drivers: mlx5_core and bpf-mlx5.
> The question is which driver takes the card.
> xe and i915 had the same problem, so I'm thinking to do what xe did:
> 
>   bpf_nic.force_probe=0000:01:00.0       this PCI function
>   bpf_nic.force_probe=pci:15b3:a2dc      all devices with this ID
>   bpf_nic.force_probe=*                  all devices in the table
> 
> It can be a comma separated list with kconfig default.
> bpf_nic_probe() will be built into vmlinux and gets to probe the device first:
> - if bpf_nic.force_probe -> load bpf_prog
> - else -> ENODEV, mlx5_core takes the device
> 
> By default the list is empty and mlx5_core takes all devices.

Yeah, this has been an "issue" for 25+ years, ever since we added
autoloading of modules.  We've never really come up with a solid general
solution, sorry.

But yes, that seems sane to do.

> > Otherwise you are attempting to do all of that in userspace and that's
> > only going to cause problems in the long term (i.e. look at the mess
> > that dpdk and virtio does with overrides...)
> 
> I don't quite get the dpdk concern. People used it forever and
> will keep using it. The only way linux can compete is to be better:
> more flexible, faster, etc.

Ah, no, sorry, I was just trying to compare this to the fact that dpdk
uses the 'unbind' sysfs attribute to rip away a driver from a device and
take it over.  I'm all for what you are doing here, it looks both crazy,
and very cool, nice work.  No objection from me at all, it's interesting
to watch how a bpf program can control a PCI device.  If this lands I
can see other types of drivers being able to also do much the same, very
nice work.

thanks,

greg k-h
