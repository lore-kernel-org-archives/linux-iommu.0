Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577050;
	b=C+YzglYPXeL/ivIksPgw2gQrJ8LRFqixSooPRJOlqoSzLCqseeNHMFGH7JJkv0OQcudM
	 Fx/RKxfQErVRql8IH9R7s2g4JbkXI/qdJthHJMivUJQiYz3CS7haqIaqG+w0vWd52u45q
	 Vp31HX7/hJnpa++mrRgmJ5+/YmC7Rpv/q8+98Lke38BV6w/FVZJrA5FI2rdRb+Rt+8KPy
	 AtL/BPzfJl2ZM4WIWvvlJ8wAyf2sxEzOYJcwTsDTvp/StRdobF1SbOI64yYWkJVa6iHqv
	 yTbvlJi/1OB6UGlSvgCwlV1w3GYqVtH/y+idCq4plH9hhUm7j2uiPFk/9qYaJLqoETg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577050;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
	b=I93Pm/E4QxSHDdjFkE+Drnzox9gLlEZwgUtc+UTbH2BWgVgZ5AcZ4462tK7VM/H0l3to
	 J5tB+WRfUrhG7mptmxsj6PADuEnAlTA3R3tuTrKzb4+J8CprlerNqQT0+X2b4nszTjpPw
	 NSYgoN4taoNbI07m79VdPsxwFTi8OU2goXORnI/QjD7k+gi45O/m25+d5p2Zk4HtH5ep2
	 2dpHJ4KViTl7CHKY+mm0JIukJD9WZhenM/45g2Mc/HSIxe6KI53La/kEWPCuwu0yUdhPr
	 uqbTAtxl2Q2hpz83AX1t2JAGfK2S0NURp+BKUkVGZFnVK3qqjtNxxjny+KnWccyIOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2227C606A31F
	for <iommu@lists.linux.dev>; Sun,  6 Dec 2026 17:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2227C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso1493085e0c.0
        for <iommu@lists.linux.dev>; Sun, 06 Dec 2026 09:10:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577049; x=1797181849;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
        b=dkNmNfaqyvVqLRLm4K4vfwp8l5BYCltcO/C9dxdxC20snQzdSe/wXRzW7AewUg+Rfy
         JK326KKGPgPYlzpFX8GmPlFa6CLK4hinzOfgZy3N3E3KjRr9jHGvTjLxuZXNa2VZRjhi
         9+5DsjS1tPQdQ6uOd0fxabft0X3wQdIzkoZIH03SbASd19U8fXmK49BbusiNwf/Fsfva
         2C7f+N6X8eVOY4Zq3MaNJ38bYrOFxOadEgMjmObAAb1MQijH0kRzgko/7uew6b52dw9c
         A+iYjiDpZE2Hzw2UgxtFaJb/Ifkf4TuRndMTFG0l3ULtQ3KwKXRAL+o3K7e1LXH1Tifg
         UBcw==
X-Forwarded-Encrypted: i=1; AL+hErE+uZ5jphzDztfzRpGblttHFp9aupDJ1my0I8VgfpAvrJ0w/spYoCBxJ/ezqSIer75QKof5rw==@lists.linux.dev
X-Gm-Message-State: AB4q+uElPo22GxCa2HjUZ64/KnJf8t0aKcdw7c6SNfMuee1zFrKFSviq
	yuszQtyG37tx7INbUbdpLxs8UrTHrcrxngE2D4am8qNqJuEQB6S8mFtI3Bf09FEO
X-Gm-Gg: AZFdTZeyw8BhSp6W0hyTPfImdJnKonGSbAlUxs/4yBvv+YMWKDw93JQKfJEcXG0ny8/
	Vb7YdyEYShadxEZwZha+dz/V7YTfmT0Jmh/BC2u6IBrFFzuVkF3u8atuGXd6ozAvNl9N8/bl75Q
	59NICNL3HTVL3fqN4TNZ4VdreIJtSOtXcNDq6vQ/SHKShZGOFq7nsLdY2Q6TacU3UGAtKs91Qge
	HIh/+sIc2pED5l3H+nTtiRI5jE0T6svKH23qX2BANkWlNkJoe1TwcYAE1puI4abKBYtiZlzksaI
	XCdfXlQwelY7oFb3xkYocY6ITL+hRwxZ2/wMNg1Zvw/iwwl9qrqo97Zc7wNSEV6AE4WTBuX+jKn
	KB/H3PVXmZoJ8C7XkXwOlThCbQAUuWjfySHQkRGC36Kzw1vuuRSAnJ/Wre3Is15XDMwM9wldOqh
	6PQJZwBytFPZK5J5wQNKUFcRgN8HdsBcuiluXvb4l+zRpNFt72eyHMyL+vqvVmSsSUmBGeSmSLG
	xWmYDaI2MfL+5Q5RWN19tHTf6bZXtZN5HC+oEWTYShGDjF+MFvO48JvVsy+ZFlFi6OHxEQdt1bN
	X+qXTeQZVArxRLseeTRbiSC7GVmqSoQls3DUofFvZ8QXtnxY3ke89TNm6dYwXvxk8Q==
X-Received: by 2002:a05:6122:6313:b0:5f0:3389:14ff with SMTP id 71dfb90a1353d-5f0338915e9mr1935000e0c.17.1796577048876;
        Sun, 06 Dec 2026 09:10:48 -0800 (PST)
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com. [209.85.217.41])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d50987dsm5124461e0c.15.2026.12.06.09.10.48
        for <iommu@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:10:48 -0800 (PST)
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db1ef651e3so12262137.2
        for <iommu@lists.linux.dev>; Sun, 06 Dec 2026 09:10:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEiAN1+qdvRDsRUyl1uz2dCLIhZjyIZ5xbIojPdz1+dnRriqviNZt0p+C/tEtKZV9aT83pqWA==@lists.linux.dev
X-Received: by 2002:a05:6122:179c:b0:5ea:c722:b3a with SMTP id
 71dfb90a1353d-5f01cfa71e6mr7880764e0c.7.1796576596615; Sun, 06 Dec 2026
 09:03:16 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
 <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 18:03:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
X-Gm-Features: Aa3M54okaRYTOYzVCrKLcRHtLjgZ1WFjwdlwXxYT1fu5-sIdY3J6jFlBUyf-FSA
Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
Subject: Re: [PATCH RFC 02/16] dma-shared-buf: Add struct dma_shared_buf
To: Alistair Popple <apopple@nvidia.com>
Cc: Karol Wachowski <karol.wachowski@linux.intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Matthew Brost <matthew.brost@intel.com>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Alex Williamson <alex@shazbot.org>, 
	Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, dri-devel@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
	Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
	Dongwon Kim <dongwon.kim@intel.com>, Felix Kuehling <felix.kuehling@amd.com>, jhubbard@nvidia.com, 
	Karl Mehltretter <kmehltretter@gmail.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com
Content-Type: text/plain; charset="UTF-8"

Hi Alistair,

On Tue, 1 Dec 2026 at 08:08, Alistair Popple <apopple@nvidia.com> wrote:
> Currently the sg_table is used by dma-buf exporters to describe the
> range of physical addresses to map to the DMA API. This is then passed
> directly back to importers.
>
> This is problematic for a number of reasons. It exposes exporter side
> information to importers and doesn't have the capability to describe
> memory that isn't backed by struct page which is what MMIO such as PCI
> BAR needs.
>
> Add the dma-shared-buf as a library to handle this. A new type to
> replace the exporter's sg_table, struct dma_shared_buf, is added
> to describe a range of physical regions for mapping by the library.
> dma_shared_buf_map() can then be used to map this for a particular
> device.
>
> The mapping function handles either direct P2P mappings using the PCI
> peer-to-peer core if a p2pdma provider is listed, or system memory
> otherwise. This allows dma-buf exporters to use common logic to
> create mappings instead of open-coding it which is hard to get right,
> especially for P2P cases with complex routing and IOMMU requirements.
>
> This is kept in a file of its own as none of it depends on a DMA-buf and
> it could be a library elsewhere.
>
> Signed-off-by: Alistair Popple <apopple@nvidia.com>

Thanks for your patch!

> +/**
> + * struct dma_addr_list - Memory as a list of ranges of a device's DMA address
> + *                        space
> + * @size: Sum of the range lengths
> + * @nr_ranges: Number of entries in @ranges
> + * @priv: For the owner of the list, which is whoever called
> + *        dma_shared_buf_map() or built the list itself
> + * @state: IOVA state when the list was linked into a single IOVA
> + * @attrs: The DMA attributes the list was mapped with
> + * @bus_addr: True when @ranges are PCI bus addresses, which needed no mapping
> + * @ranges: The DMA addresses covering the memory in order. For a mapped
> + *          dma_shared_buf that is one entry per range of it, or a single
> + *          entry when it was linked into one IOVA.
> + *
> + * Returned by dma_shared_buf_map() and released by dma_shared_buf_unmap(),
> + * which is all @state, @attrs and @bus_addr are for. Anyone the owner hands
> + * the list to reads @size, @nr_ranges and @ranges and nothing else.
> + */
> +struct dma_addr_list {
> +       size_t size;
> +       unsigned int nr_ranges;
> +       void *priv;
> +       struct dma_iova_state state;
> +       unsigned long attrs;
> +       bool bus_addr;
> +       struct dma_addr_range ranges[] __counted_by(nr_ranges);
> +};

Please keep nr_ranges and bus_addr together, to reduce holes.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
