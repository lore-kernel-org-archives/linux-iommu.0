Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688100;
	b=juvGh3lzibM1j64ZUXHwh3m9FK0pUjTNAzh8XH5y5B0gWfJQW3zVwgkMLBhMhbFkkHGa
	 bHvpKyTeZqEB6p+HkmJnCR74w3QYQIHZlfIZbNzlXu8R9GjJH8zdzCui/LEtVUdwb+B1O
	 VbajBPgfkLric9VoX4bj1QYjEX6NylkF+9Kzu6u4tCJV2/K2G6nkvTz2v5pixI1FweKt/
	 leB8GR9aPzI9ncNTG45DRSLdTbsiI4FHqSK/yYiO4MvrS5k1cr3av1igmyFyQM+od/Q73
	 tSVaNHP32vayxipjLMQSsxtJ1OfbuTbiFVhnnTquOliLQ3Dz0wQR7Db81ocA3r8oS+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688100;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f7Z1JSKoONbfkBVPKFuvYLBQopPQzuCZAKrXakE1yAk=;
	b=37cQdr/3SkOYU69RnqOvwcYYCg/PFtLuua0MnXNXH0OwC0H1Fsv0wxU/RJqA4rQd6hnM
	 alRvy4Jgbat/MUNzvTAAN0gzwS8iV9OGoffpTLhvRBy1DqiKU20qvdhda8MXOb1+lMZnd
	 YFCX12THRTvHWhQ+uHkvSRXdKSwSvx969Eok8hLaoJmz/pM3VLzALxU4dyrtIhRvCp+b9
	 Pb0JvJJVcIizoAfuYD5SRAEPeGTxBdalx/uVvWO/4VMn1dNEBIf9iZUzRYLEsGJVlK5QD
	 2aCu3NfB1JyXCNb6Pmu/vwewwh0TC4o/abV2xC4/oBlHd7ykBB7KPkZSiUmvRMYWQ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CbeONWhh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA1A606A31D;
	Tue,  8 Dec 2026 00:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CbeONWhh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31B841F00936;
	Tue,  8 Dec 2026 00:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796688100;
	bh=f7Z1JSKoONbfkBVPKFuvYLBQopPQzuCZAKrXakE1yAk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CbeONWhhdW5ff8owPL9OQvEjNMaizRiYW6NDuxbCUvzgw1wfmYzgeyUhAmGsE7UcG
	 L4NcUpSNJ2f6HnlOTcuXRb8hGvsI43kuEuuNUombBTqUlyq1CDI7wgbR0KEbDpn3PT
	 +j/Tq8JERIYd2wK+Ru+XzRgCfKLLiHDSc/24AWUw=
Date: Tue, 8 Dec 2026 09:01:36 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, torvalds@linux-foundation.org,
	kuba@kernel.org, bhelgaas@google.com, robin.murphy@arm.com,
	saeedm@nvidia.com, leonro@nvidia.com, tariqt@nvidia.com,
	mbloch@nvidia.com
Subject: Re: [PATCH bpf-next 04/12] net: bpf_nic: Add the PCI driver
Message-ID: <2026120844-marlin-abroad-828f@gregkh>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-5-alexei.starovoitov@gmail.com>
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
In-Reply-To: <20261207205900.4033348-5-alexei.starovoitov@gmail.com>

On Mon, Dec 07, 2026 at 08:58:50PM +0000, Alexei Starovoitov wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> After a bug in a BPF driver the state of the card is unknown. So a driver
> always starts on a card that was just reset:
> 
>   attach ------------------+
>   update ------------------+        bpf_nic_reset_prepare()
>   op failed ---------------+          close(), remove()
>   op was cancelled --------+-->     reset of the PCI function
>   tx timeout --------------+        bpf_nic_reset_done()
>   resume from suspend -----+          unmap all DMA
>   PCIe error --------------+          probe(), open(), configure()
> 
> There is only this one path. If the driver keeps failing, the pause
> between restarts doubles from 1 to 30 seconds.
> 
> Add the PCI driver. It owns BAR 0 and the MSI-X vectors. It has no table
> of devices, and binds through driver_override.

Ugh, really?  We are trying to get rid of driver_override and want to
taint when that happens.  Please use a real pci device table, that way
you get all the proper functionality of autoloading and the like.
Otherwise you are attempting to do all of that in userspace and that's
only going to cause problems in the long term (i.e. look at the mess
that dpdk and virtio does with overrides...)

override was a developer option that seems to have been abused by people
thinking it was a valid solution for ignoring the kernel infrastructure,
let's not keep that going here.

thanks,

greg k-h
