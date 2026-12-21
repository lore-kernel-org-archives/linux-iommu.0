Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818395;
	b=FCw84FjrLEL8naPXlcStBtF8vbLqvJxpyKg0rY2kKWNtBtuNv9L+FGufsrpERbHJJoH7
	 cdei2OlyQ4hSnaVZmW9qG98+NiGHOOmpHkPmQs/aX1TTmh/35AZeqpo2gcNPUTZ3tor30
	 joKq2TLgwbE0TvkYM2TERRdfSq/7pO69YLuWfM39s0QyB+vBdqRcviuIvVTardvbxnFFC
	 A5r0q8V3G/zJ92LT/hbdiIhfkHQeR8XKwPLq9EL+IBwezlj3F0++D6YE5yoigK8C2rDO5
	 a9FrbQ/nH77g+/IjcVBhiiOGnVKcv6LtwmbbM5hhsTzRsI2YJeyqdHC1TybplSPJp6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818395;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nbi1FpPE/ybUgdE6eDPb2tRuHyCch+XZQV4e8164dCM=;
	b=QqbrdCLmFWWisiB1AySUnE1I/gSn+QRlXWR2/BY1M0ND+hH8zgHBptrDJ15tMqwErAY6
	 5pjPi+FuR4BRUuswsqSCgi/EtqssAXfNmx9yxgtwi4f47F+5aZOChPULAZbx1iwm2hfcA
	 PP45msZ5nWF5+CvnYPmNxG8ovxI8Jgb4QBnhRueHMA4pNcr53W+vEv+IB3eYkIPw1zb9W
	 oEQAGQdLBcero4Jn8Q2ui8JKro6+7Iq8qCdwVK4QOx7m3QXRNJakRVwlE/Xg8Oh1LclzN
	 HCETi6xP1eRC0s0X7ZNMfH2BNDC67ueMk/ij2Ko9+Wk/08efftY74EEL595LPYYM0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIe4zOJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA271606A33C
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 01:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIe4zOJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C3AA1F00AE9
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 01:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818395;
	bh=Nbi1FpPE/ybUgdE6eDPb2tRuHyCch+XZQV4e8164dCM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cIe4zOJzmugzLza08sBpz6Qv85ejWPKHnV974KQOq7AWNSRdPcGpqRo7iCDLhEtWF
	 Ie5JVbZ2k+7MaqJ2ZKlzH+i4vbj7cvd/pENcuB3RRoNbeytREANCMqK3huAXvIKQpB
	 mBfyIrXL7ubZMMYcFo/lArXSrKdA2C1uI7ZdiJay6kEm0GenxhF/f+75+/f8dmKYeD
	 i5TMf+/gy6f9CWxA16ZsWq4oiJ4ugQpvdCrusUcWb6T+WrTvCT8bUKEqqU+i9/1LV8
	 /Uc4CjcSk6ZkvyQQyuOzHz1leYLb2z7515U3lwWj83lFH3Kp8I728c1sR1F9wcNbbR
	 LSkEkr9/EM1Uw==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95275a6db79so135436685a.0
        for <iommu@lists.linux.dev>; Sun, 20 Dec 2026 17:59:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHmn4suEneL33nfNAm0sbIROEcPIZQWUFX8bfpX4FUqsfJzPENgKJsFbU/Qj3VvhMer9P7AYQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHej2PkVUfvDYx0L5QS9FAbgg8gEab1N1pmmud2F5FLtCLwt/q+
	lv4u51B0017YMSY44ALVgjSQ/YCN4H0wnIFxp/5mt4kYNnF50C9RFKMkW8AI+QWb3XGQh1Ciuws
	GljfkeOIpwnKz0pHiwrvXV1QrYXpwEGE=
X-Received: by 2002:a05:620a:a408:10b0:949:7b15:95c9 with SMTP id
 af79cd13be357-951dd1d6861mr721685085a.39.1797818394419; Sun, 20 Dec 2026
 17:59:54 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261220231616.2142382-1-dakr@kernel.org> <20261220231616.2142382-9-dakr@kernel.org>
In-Reply-To: <20261220231616.2142382-9-dakr@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 09:59:42 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zByD5ETZU1efHUcMkQqBmRa27_CQPunRjuk6dDrgp_ig@mail.gmail.com>
X-Gm-Features: Aa3M54qXDeb29lX1EWWgeJOUVfQ4uqJ9KT5dmbMaUKfDngqo7l8rSDizDne4rec
Message-ID: <CAGsJ_4zByD5ETZU1efHUcMkQqBmRa27_CQPunRjuk6dDrgp_ig@mail.gmail.com>
Subject: Re: [PATCH 08/10] dma-mapping: benchmark: Allow untainted use of driver_override
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, 
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, iweiny@kernel.org, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com, 
	jgross@suse.com, sstabellini@kernel.org, oleksandr_tyshchenko@epam.com, 
	xiaqinxin@huawei.com, m.szyprowski@samsung.com, robin.murphy@arm.com, 
	u.kleine-koenig@baylibre.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-spi@vger.kernel.org, linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, 
	kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	xen-devel@lists.xenproject.org, iommu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 7:17=E2=80=AFAM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> Commit 65789daa8087 ("dma-mapping: add benchmark support for streaming
> DMA APIs") documents how to use driver_override to bind
> dma_map_benchmark to a specific platform or PCI device. This lets
> userspace benchmark the DMA mapping implementation used by that device.
>
> Neither benchmark driver opted in, so the driver core now rejects
> matches via driver_override for both drivers by default.
>
> Set .support_driver_override for both drivers to restore this binding
> path.
>
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> ---

We rely on driver_override, as this is how the DMA benchmark is
designed to work.

Acked-by: Barry Song <baohua@kernel.org>
