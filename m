Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120361;
	b=n4cvDpZPg9WFE8yMEipr7gGmr3/iTQHzhrMb83iVS+YsalhS0XGLgTgS+PuVEXd0v4ct
	 0PwPcg6OW5ZQgkA9NqHloihl04zm37rd7jEv6wfHfOmgSM4u9z7X56qddc2Pi8+nVpuXZ
	 HeljkT86QUCazSXK5hlgYDUyHK+d90hk45lxPqvzerUtKx2QGu7Y7DH9Nd+hN3K3nUDm5
	 QojztNDW/MDoPtYtLbv3ofPvKsbCS/y6nHg/jr7ZUbRPkYUU6+TaQctsNQRiaSsrV/4rq
	 QANMyB+T0KBWg8vY9lJDNaGwdcv1hEHERDPb4LCGzmcM23nZ+4F5QmODV+iV5fjA6gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120361;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5nfO5t2ApkSfyVF5pmK1opSlqMozpMoJ1VvA39OEuiY=;
	b=RJMO5b9+FTpp073NNkZyZK+cURWUzy2R0/zho1+D6fq1vw3aXgBRjSY/1TANtyPz7Twq
	 0MvFCe83WmM+CAgMjg+q72t2Lp8Bq4/Y01kATDWWQURkKmYEH4M05SZ0MlILXdoblvKBm
	 8Y12cuMPP1OAu7+feMen9OTWr6jXFVm7Ym4Ioi79NEe82lmQmihVl95jorTNZ/LiKWDwr
	 cyf+zV7aE61m6X6GWZyB3aX9ahkhX7bWnCi5cuPHHCwFwIwJahO+vDBckCzHbzx6V27FJ
	 7IGIwmjVx9thdo5J2vZqHCZRY+UvoKsElwR43OCjOpXNBEPoXNIelUdo5i59Jt0xopw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecCPOhVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A35A606A31A;
	Thu, 24 Dec 2026 13:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecCPOhVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B3C1F000D9;
	Thu, 24 Dec 2026 13:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120360;
	bh=5nfO5t2ApkSfyVF5pmK1opSlqMozpMoJ1VvA39OEuiY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ecCPOhVf0KVRfnnKYJGCg9VTr8kl1IwEDYMfzJ2J+3U3EyE1cqgWy3eHsZzcwMHlZ
	 Gz3Dje6H0+miYkaTttKQbdtf1IcDSvhfk1THgap7RUP9Ja0gl8vF3HbdVGv+amWDBF
	 Xc2HhzqjIUM2zIRT2/Dot9VCIBCunidiUFxyRiRVtoHvZfVcX5DGwvIkw/DKBV2Idt
	 6HTob4dpejwXEI8I0Grlnbl8iVyHFILHUFIuW+EzA9whb4ygqK3lrtnF3qMAblhEHK
	 RvoPbwxPioztpD2nTBJw6438YldCPSfTxrZdOpSG1i12Hxuo1J/Uk5+FR7SMNRe93L
	 gRhBWdFKbBNpQ==
Message-ID: <bd22ad5c-b49c-4673-949c-d1ed1d40146f@kernel.org>
Date: Thu, 24 Dec 2026 14:52:30 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] mm/gup: check write access in memfd_pin_folios()
To: Ding Feng <dingf3ng@gmail.com>, Andrew Morton
 <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
 Keenan Dong <keenanat2000@gmail.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Kevin Tian <kevin.tian@intel.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, linux-mm@kvack.org,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org
References: <20261223153916.31285-1-dingf3ng@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261223153916.31285-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/23/26 16:39, Ding Feng wrote:
> memfd_pin_folios() pins the folios of a shmem or hugetlbfs file without
> checking that its caller may write to them. udmabuf and a writable
> IOMMU_IOAS_MAP_FILE both let the pinned folios be written, yet neither
> checks that the file is open for writing, and iommufd ignores the write
> seals.
> 
> Pin for writing unless the caller passes MEMFD_PIN_READONLY, and apply
> the checks of a new shared mapping: EACCES if the file is not open for
> reading, and for a writable pin also EACCES if it is not open for
> writing or is append-only, and EPERM if it is sealed against writing.
> For a writable pin, i_mmap_writable stays raised for the duration of
> the call, so F_SEAL_WRITE cannot be added before the folios are pinned.
> After that, memfd_add_seals() sees the pins.
> 
> A caller that leaves the flag out gets the write checks, so forgetting
> it cannot skip them. udmabuf exports a dma-buf that its importers may
> write, and passes no flag. iommufd passes MEMFD_PIN_READONLY for a
> mapping without IOMMU_IOAS_MAP_WRITEABLE, so QEMU can still map a
> read-only memory backend, which it does with IOMMU_IOAS_MAP_FILE for
> every shared, fd-backed RAM block.
> 
> memfd_luo_preserve_folios() does not use memfd_pin_folios(). It takes
> its own references to hand the contents to the next kernel and never
> writes through them.
> 
> Yiming Qian and Keenan Dong reported the iommufd case and sent a fix
> there, where Jason Gunthorpe asked for the check to live in
> memfd_pin_folios(). David Hildenbrand and Christian König asked for
> every pin to count as a write.
> 
> The udmabuf case was found with the AI coding assistant Claude, which
> was also used to write the patch and this text.
> 
> Fixes: fbb0de795078 ("Add udmabuf misc device")
> Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
> Reported-by: Yiming Qian <yimingqian591@gmail.com>
> Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
> Reported-by: Keenan Dong <keenanat2000@gmail.com>
> Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
> Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
> Suggested-by: David Hildenbrand <david@kernel.org>
> Suggested-by: Christian König <christian.koenig@amd.com>
> Acked-by: Christian König <christian.koenig@amd.com>
> Cc: stable@vger.kernel.org # 6.11.x
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>
> ---
> Resent with the lists on Cc; the first copy reached only the To:
> recipients.

I'll look at this after the holidays season, as I am sure it can wait a bit
longer and is not super urgent :)

-- 
Cheers,

David
