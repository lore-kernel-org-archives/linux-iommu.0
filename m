Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239090;
	b=uK01vanu8BkjQ14PeuqavexNYfXJnfVFF9hP/J6U3MKfIBtxiMEHRwfEfJpJ7DZ27Mur
	 qlhrMfsmg7LezYZGCvr519OIuADV7tUIhMbajfuuEBREzF64+/eC1oFm3LU/EYGgNyH8c
	 x0TrBqODyEOUCuC9sSriW6hwaR1rknVUTG4fk/jPBZ3M4jtkiGI+D/8gugy3/RAaio2tu
	 rMDgTMPge25vtTmoQxu/1EowUooT2jG2EkcERgox/Ec8Vsqhyqa6FOcza171CEaIBBJpz
	 W0+WLRvquofeY1DtziUuIvVTKt1LGGUQfhif27niES4qhiHoge6KEPpEQaKuFGQm3sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239090;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j9Ytr0syVX3bIn7LO4Xg943fJynNlSsbQedewQXh16Y=;
	b=WaehpT2KkMu66KIHD04l7ZX7tgqqEaylK6cNDfHEclBpFCVTup9fA+pB/HO0cHYqffoP
	 3MxFfgdVxfP+zk0WSoIwqv4j/jHtn+ttUzAL3tqlVi3AsqyHMdd3tknHQUcSLx5gPCofP
	 m9Ua+7Kh/5w6jyzdGUR11MgtJrA8p7fxTs3+iZScxpgBRf0hHG1ziQMiBKa34ntkefoOP
	 73eV36itlmgVvavs6dURMf8ZrYzK/iUDusOK4GrPqot4BQ8/zk7V4gUW6/X5qC4aGy254
	 rBklWvYYbY1wELqUm+4blQl8teeboqrhOlyse0WOK05Faw5XlLHxg7zaJURs+rrQMkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7csE3Pk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DADE606A31D;
	Mon, 14 Dec 2026 09:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7csE3Pk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE9311F00936;
	Mon, 14 Dec 2026 09:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239090;
	bh=j9Ytr0syVX3bIn7LO4Xg943fJynNlSsbQedewQXh16Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J7csE3Pkwq8oI2HDSxe5TAa96IRDwQrl84KtzqJnC33JMPIV3bOCbKfwbxuZXBvXX
	 xEClS4janavW6PzYuyVwuB530FD3tLodw0HSojfg0nzKka1BOldTTXvJ54gi/njlAr
	 GCM3l7ELzhxsUm6YkAk0ynzcWLWeb9URcOj28sQgdxbRCRJVxnVp+RvOXCR00zIUcu
	 ZY6fNWq/bZBfvTBUM+BfD/M6GGnutDMobM6qpdVIVdYXeNO8akYswA9tcGvfLItNE5
	 9l3ssKADQ4G4ahAnFVMUfHstbtLmELwCG93tzEoeHXyS60ZpXJkPp9e9l6U4lpNBiF
	 ouYMd+1gkeVBg==
Date: Mon, 14 Dec 2026 09:05:23 +0000
From: Jean-Philippe Brucker <jpb@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>, virtualization@lists.linux.dev,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/virtio: Set vdev->priv before filling the event
 queue
Message-ID: <20261214090523.GA850449@myrica>
References: <20261213063823.1524567-2-oss.patchbox@gmail.com>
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
In-Reply-To: <20261213063823.1524567-2-oss.patchbox@gmail.com>

Hi,

On Sun, Dec 13, 2026 at 06:38:22AM +0000, Yuho Choi wrote:
> viommu_probe() posts the event buffers after DRIVER_OK, but sets
> vdev->priv only after iommu_device_sysfs_add().  If the device reports a
> fault in between, viommu_event_handler() gets a NULL viommu from
> vdev->priv and dereferences it.
> 
> Set vdev->priv before the device is made ready.
> 
> Fixes: edcd69ab9a32 ("iommu: Add virtio-iommu driver")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Thank you for the patch. Unfortunately this fix alone isn't sufficient:
viommu_event_handler() could still use a NULL priv when running on
another CPU. I have a patch that reorders the probe and
viommu_event_handler(), that I'm planning to send next cycle along with
other hardening patches (this does not need to go in -rc7).

Thanks,
Jean

> ---
> An LLM helped me write and run this reproduction test.
> 
> Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM q35 guest
> with virtio-iommu-pci. A test-only QEMU change reports one fault as soon
> as event buffers are available, and a test-only 100 ms delay right after
> viommu_fill_evtq() widens the window. Without this patch (3/3):
> 
>   KASAN: null-ptr-deref in range [0x0000000000000038-0x000000000000003f]
>   RIP: 0010:viommu_event_handler+0x2bc/0x440
>    vring_interrupt+0x204/0x560
>    vp_vring_interrupt+0x83/0xf0
> 
> With it, the guest logs "unknown fault from EP 0" and boots (3/3).
> Without the delay, the fault came after vdev->priv was set in 3 of 3
> runs, so the real window is narrow.
> 
>  drivers/iommu/virtio-iommu.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
> index 7fde3ddf231a..d8883316cc51 100644
> --- a/drivers/iommu/virtio-iommu.c
> +++ b/drivers/iommu/virtio-iommu.c
> @@ -1221,6 +1221,7 @@ static int viommu_probe(struct virtio_device *vdev)
>  		viommu->first_domain++;
>  	}
>  
> +	vdev->priv = viommu;
>  	virtio_device_ready(vdev);
>  
>  	/* Populate the event queue with buffers */
> @@ -1233,8 +1234,6 @@ static int viommu_probe(struct virtio_device *vdev)
>  	if (ret)
>  		goto err_reset_vdev;
>  
> -	vdev->priv = viommu;
> -
>  	iommu_device_register(&viommu->iommu, &viommu_ops, parent_dev);
>  
>  	dev_info(dev, "input address: %u bits\n",
> 
> base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
> prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
> prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
> prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a
> prerequisite-patch-id: 065a07a3e95732911c550f9ab6c82c5311d70c59
> -- 
> 2.56.1
> 
