Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234645;
	b=NdyTl+3NnX1YzXnBwIJ8QvtRdOg6McnH40DWI9KK8rMnuKPLyPGskP+1fYkeSAJSXExh
	 N6xfO4+KCDcBlojOrShhwbsmcOMsuT6BVGs9y/usyqozmwXyb8N1/42eaaPnGO1O+cpA7
	 kfh212zWtOiZ8B+JnGh5X7Dtx5Yq0qYC1NiSqqUXnLmQWctkNGvaCZj7o3meOyWDl0MvI
	 8X3z11miqjLoX8/Mh9n5LatQfAQn24Xqf5LpeXrWzU6eDamygDONo2AptpZjaB62CJ6Cg
	 RLAMnY4eXABIkTfJ3t5NpTgPiFv922oqxbYV9D1UmQqlZbeZU4GtJDTvYZoF4HVgopg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=B+DOWlvOIMPWI3qRWNAi+PYEz2LEO7teQnuHAjtFT80=;
	b=KC6RbthUVV1p+JMJ923TT3PboGpvJMn+5i/f0VaQCgER1w9NbwKcH7tsuxCfmttl3N27
	 ZfjkJVdrXjQSwOqbGaP9FG9iYamtw0xeLD6Z305XGTOVkO99DuBASOVAbQoDVqcOhsjow
	 rCQOo5wiF+npE8CwtILTOTkya/ck5ieykH0v9p5MOADS3F2xmVCzPhMOl+JFSOGCb71ui
	 8H3j3oMjQEy8Za4SrfmTvAHaAOoNqoQpcHWpOPKbCodLaeuBMxZ16PVAFnhirZPUly8Mw
	 SiYIaTcg2tjfRR8n1GZqv0zsq02Ltt5FPN11KP9mAWcQ+CnvBAoohvHbl3HqTgYYRAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tailscale.com;
	spf=pass smtp.mailfrom=tailscale.com;
	dkim=pass header.d=tailscale.com header.i=@tailscale.com header.a=rsa-sha256 header.s=google header.b=MtF+h2wj;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCF2606A31F
	for <iommu@lists.linux.dev>; Fri, 25 Dec 2026 21:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tailscale.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tailscale.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tailscale.com header.i=@tailscale.com header.a=rsa-sha256 header.s=google header.b=MtF+h2wj
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso1373229a91.3
        for <iommu@lists.linux.dev>; Fri, 25 Dec 2026 13:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tailscale.com; s=google; t=1798234644; x=1798839444; darn=lists.linux.dev;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B+DOWlvOIMPWI3qRWNAi+PYEz2LEO7teQnuHAjtFT80=;
        b=MtF+h2wjfVZfYMJUKO+2tERAdZQYiwkWjn5BzW3jag+vj/fay5U3rK6iX3tgNjcFBW
         jA8yvMSt5YCiDYkK7eelPR5wzgQ75b+uj5xZVUTr3PLQUXSVw3g9JazX891WcNX3fsmj
         SUrLpz5WJlIH8mogZtrjKQEyu5rUk1tK0C6pnyax9pMgCYbnUZf5d3spR7yMkJgegIHg
         dKI8FyZKltMQhIx/Qr0exSfyY0rgp5e03gp75MLGYkCeKFtCPOKN6Posx29N0jRKVK5T
         Y/XL/iMAHskKIZdO90fkSVMELgFHAb3XY5WE8teldKZZIHo+7yC+AbPoyLIHdaANev4e
         dGsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234644; x=1798839444;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+DOWlvOIMPWI3qRWNAi+PYEz2LEO7teQnuHAjtFT80=;
        b=WHcyL2ZaZpSMFx2jV90LgRssju9o9/1ipU6ByaSPb5mkfsGSl3WTTn7kYR5JsHDL9R
         spuUhBQ6JEW+6ZJpHiFDJ1ZZ4I5ryBi+yzyMJAS9Hi0/JICfhhbHy84Ff2in5W4G6ViU
         W85StDTgpWQi4t4nqTAp6pGhPDXq0Kv6vWoxAEXxZliXwM3abphGNtrHShCfyD1aGsfx
         t2CRwMftS/0SS/i+6HigKyVnr8PfiuyxC8nVdud9j03xtRVLJE3UWPqrJgmH/cP9+/Z4
         ZmaXJsPZW+EVP8NZvDpY9Rsykk7CnzlaXSHBHTcQiA/ubrLsQJKUFgoUH9UfGvuUtpBh
         +8aw==
X-Forwarded-Encrypted: i=1; AL+hErHmbl23n7LHDMOEMCKEQqVLg3nNcfTDkY/gEAGR+BG0kBxHusJa0Y7bGYRW+l7x8acOuoN+fQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFiwjiX+fXqadNQZuOxtKU4XhAnyFC5AsB7qukT0fAs83Qs2Qhr
	kg8ZXaFhMfglIgPkhnwxDJkKRW7nI62cxM5xn5tifT8gAhaNxsFEYWyeQH/JngZ3u3k=
X-Gm-Gg: AZFdTZclHNPHPY1YisZ69GQ+NGlrn/VZA7RZSWYBgN1wlDxInyWNu8rkAL6N+67LUXQ
	xKmK5rAfpmNZw2sA/n2waq3tic7hKCmYlJievIw4Z5AVO4LmmjuTpv/g7RrDgX/lcApI1G+ronJ
	1j5mTXvrrx5mJszOAWv8z3o5FcYac7WPBNN11wgnilQfK/DG6snLSlho4tG5eUgSKx3URbwMnHP
	xt4jjcM8dhS+ZoiCtb4LxzWCz0UiupMt/DPCRdhNmkbtSlNWXhmTYzuOwstY0fn1id5ZFp2rAAf
	8162619l0FNuLdxXqPH02qI5dVwaoXXb7z5UrPV7ide/Qln2Q1heJYyBSzhnNyxf5HZm6qBohDX
	PVmim0meZhVIjgIxZyYfV/e+b1p6+Uumyz1XyWpd9OBbrG78UEeViGfhlEDrJBfi4lpbTxvZtvr
	bgxVw7XMlrduXW+nCI0pmLWxjryhHT+uxIQ+EQ2OWixSjBjgK5eriI7Aw78jOPIpton97ASb2tL
	xbFffDtxD0Z81yS2hKz14m3F1hK0MnZOtUKaQu1Aq97PJIaN/x4zBh78zbMnB73iFMA+VMQ/ytL
	qrYACGZhjTRtxO/r+tSpL23fbw4O5RExpKsSJjBd176XgVtcLMPnnEjv7V846xojRtgaXAguZtn
	Z5uXlWPK+jaZ5cTnOt/tGwnOptMHq5ovAEqwLScg=
X-Received: by 2002:a17:90b:35d1:b0:3bb:ca6b:1d74 with SMTP id 98e67ed59e1d1-3bbca6b2668mr9032427a91.35.1798234643702;
        Fri, 25 Dec 2026 13:37:23 -0800 (PST)
Received: from smtpclient.apple ([2602:d1:b4cf:c100:e520:4061:4381:a774])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm13716719a91.4.2026.12.25.13.37.22
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 13:37:23 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH v2 00/40] nitro_enclaves: Add support for Nitro Sandboxes
From: Brad Fitzpatrick <bradfitz@tailscale.com>
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
Date: Fri, 25 Dec 2026 13:37:12 -0800
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Arnd Bergmann <arnd@arndb.de>,
 The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>,
 linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org,
 iommu@lists.linux.dev,
 Paolo Bonzini <pbonzini@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 diapop@amazon.com,
 mancio@amazon.com,
 mknaust@amazon.com,
 nh-open-source@amazon.com,
 kvm@vger.kernel.org,
 virtualization@lists.linux.dev,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <4B8DDBBF-D36F-4489-B5B3-D46AF2D6C7AD@tailscale.com>
References: <cover.1797062402.git.graf@amazon.com>
To: Alexander Graf <graf@amazon.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)

Hi Alex,

Exciting stuff! We hacked up our internal VMM used for CI jobs to use
this (instead of nested virt on m8i instances) for a dozen different
OSes and we're loving the speed-up by avoiding nested virt.

Some feedback: (much of it was found by an AI agent, and I tried to
remove 90% of its useless and awkward wording, but some likely
survived, sorry)

1) NE_ALLOC_MEMORY zeroes everything twice, and serially (6/40)

On a kernel with CONFIG_INIT_ON_ALLOC_DEFAULT_ON=3Dy (the Ubuntu config =
we
used), cma_alloc() -> alloc_contig_frozen_range() ->
split_free_frozen_pages() -> post_alloc_hook() has already cleared the
pages. ne_alloc_memory_ioctl() then clears them again with
ne_walk_run(ne_zero_span). The comment about residual data from earlier
movable use is only true when init_on_alloc is off.

The first clear also serializes. It runs inside cma_alloc() under
cma->alloc_mutex (and under ne_contig_search_mutex). With cma=3D or
numa_cma=3D there is one area per node, so every enclave allocation on =
the
host queues behind whichever one is currently being cleared.

On a 24 GiB CI runner VM on an m8i.4xlarge (nokaslr cma=3D32G),
NE_ALLOC_MEMORY(SHARED, nid 0) takes:

                                       1 ioctl  16 threads
  init_on_alloc=3D1, v2 as posted         4.44 s     2.48 s  (0.185 =
s/GiB)
  init_on_alloc=3D0, v2 as posted         2.25 s     0.45 s  (0.019 =
s/GiB)

We also measured the split directly on an m5.2xlarge (6 GiB, cma=3D8G) =
by
rebuilding the series with two runtime knobs on top:
 - zero_skip_inited skips the driver's clear when post_alloc_hook() did
   it: want_init_on_alloc(GFP_KERNEL) && !want_init_on_free().
 - zero_workers clears an allocation's runs with N system_unbound_wq
   workers.

                                        1 ioctl  6 threads
  init_on_alloc=3D1, v2 as posted       1.83-1.99s    1.09s  (0.32 =
s/GiB)
  init_on_alloc=3D1, skip 2nd clear         0.93s    0.93s  (0.16 s/GiB)
  init_on_alloc=3D1, 2nd clear 8 wkrs       1.18s    1.09s
  init_on_alloc=3D0, v2 as posted           0.92s    0.27s
  init_on_alloc=3D0, clear on 4 wkrs    0.26-0.33s    0.25s  (0.05 =
s/GiB)
  init_on_alloc=3D0, clear on 8 wkrs        0.28s    0.24s

Some takeaways (both self-contained in ne_misc_dev.c, no mm/ changes):
 - Skipping the driver's redundant second clear when
   want_init_on_alloc(GFP_KERNEL) && !want_init_on_free() is a one-line
   predicate and halves the cost on init_on_alloc=3D1 kernels (the
   remaining clear is post_alloc_hook()'s under cma->alloc_mutex).
 - When init_on_alloc is off (upstream defconfig, or sandbox hosts
   booted with init_on_alloc=3D0), cma_alloc() itself is essentially =
free
   and all of the cost is the driver's clear outside the locks. Clearing
   across system_unbound_wq workers lets a single NE_ALLOC_MEMORY ioctl
   hit memory bandwidth (~53 GB/s on m8i DDR5, 0.45 s for 24 GiB) and
   return one fd without VMMs having to split allocations across threads
   and stitch mappings with MAP_FIXED.

It shows up directly in VM startup time: on m8i.4xlarge, a 14-vCPU /
24 GiB Linux guest goes from about 5 seconds to 1 second until the
guest is up and running.

2) Device config: 64 bytes, and no driver writes

max_config_size is 64 (NE_GET_CAPS, and the device_config[64] array in
ne_add_device_args, 24/40). virtio-input's config is 136 bytes and
depends on the driver writing select/subsel and then reading back the
union. The hypervisor serves a static config and doesn't forward config
writes, so neither Linux nor Windows virtio-input drivers can
initialize. NE_UPDATE_DEVICE_CONFIG (39/40) covers device -> driver
updates only. Could the UAPI leave room for a config-write
notification: an eventfd bound like the info notify index, plus a way
to read the written bytes and answer? That way the parent can emulate
devices whose config is request/response, and a larger max_config_size
would fit virtio-input and other devices with bigger config spaces.
We'd like keyboard/tablet input for interactive desktop guests
(virtio-gpu already works), which is what's driving this.

3) Hypervisor behavior that shows up as guest bugs

These aren't driver issues, but a VMM author hits them through this
interface, and documenting them in ne_overview.rst (or relaxing them on
the hypervisor side where easy) would help:

 - 8-byte MMIO writes to virtio_pci_common_cfg (queue_desc, queue_avail,
   queue_used) terminate the sandbox. Virtio 1.0 section 4.1.3.1 permits
   64-bit accesses to 64-bit le64 fields; some of our guest OSes issue
   64-bit MOVQ stores there and die until patched to use two 32-bit
   writes.
 - Every NE_ADD_DEVICE function reports PCI class 07:80:00
   (Communication controller) regardless of its Virtio device ID. Guests
   whose boot-disk or network scan filters by PCI base class (0x01 /
   0x02) before driver attach skip virtio-blk/scsi/net.
 - Each queue raises a fixed MSI-X entry (the ne_vq_info msix_entry),
   whatever the guest writes to queue_msix_vector. Guests that share one
   vector across queues (such as OpenBSD) lose interrupts. On Windows,
   virtio-win caps virtio-serial at 2 MSI-X messages, and host->guest
   data never arrives; we suspect the same cause.
 - Writing queue_select >=3D num_queues doesn't yield queue_size 0; the
   previous queue stays selected. Drivers that probe for the number of
   queues end up overwriting a real queue's ring addresses.
 - The legacy 8259 doesn't deliver interrupts. That's fine for UEFI
   guests, but an OS that uses it before switching to the IOAPIC gets no
   clock.
 - hypervisor_matched_flags reports 0x3fc0 here, i.e. bits 10 and 12 as
   well, which the UAPI doesn't name.

4) Smaller things

 - Guest RAM hot-add: NE_ADD_MEMORY_REGION is init-state only. For
   hibernated guests, resume requires the original RAM size, so being
   able to add RAM later would let one image serve several VM shapes.
   We understand this is likely a hypervisor feature first.
 - Mapping a SHARED allocation 2 MiB-aligned is left to the VMM (we
   reserve and trim). A sentence in the docs on whether alignment =
matters
   for the mapping, as opposed to the allocation, would save the next =
VMM
   author a round trip.

In any case, we're loving this new AWS feature. Thanks!

Tested-by: Brad Fitzpatrick <bradfitz@tailscale.com>

Brad


> On Dec 16, 2026, at 1:54=E2=80=AFAM, Alexander Graf <graf@amazon.com> =
wrote:
>=20
> Nitro Sandboxes [1] are a new EC2 feature that build on top of the
> technical foundations of Nitro Enclaves - an EC2 feature that allows
> you to spawn a virtio-vsock-only VM sibling constructed out of =
resources
> donated by the VM you execute in.
>=20
> Nitro Sandboxes build on that concept and the same hypervisor =
interface,
> but add the ability to implement virtio devices in the parent, run =
vCPUs
> oversubscribed, add device hotplug support and allow to spawn a =
sandbox
> without attestation, but shared memory. They also boot a full EC2-like =
VM
> that runs with a UEFI stack and executes the EIF-wrapped kernel as =
UEFI
> executable.
>=20
> In combination, Nitro Sandboxes provide a way to create a confidential
> compute VM for almost all workloads, but without the biggest gaps that
> other confidential compute offerings have: The parent has no timing
> control and the parent also has no control over the base device model,
> such as timers, PCIe, UART, etc. All base devices are implemented in
> Nitro.
>=20
> This series adds parent-side support for Nitro Sandboxes to the
> nitro_enclaves driver.
>=20
> This supports adds a few non-obvious technical foundations:
>=20
> guest_memfd like CMA allocator - With Nitro Enclaves, memory came from
> hugetlbfs and user space maintained visibility into it. That led to a
> few problems. With this new enablement, we add a guest_memfd like
> allocator that seeds from CMA, allows the parent to seed the EIF =
before
> hand-over and then loses any mechanism to access donated memory. =
Thanks
> to CMA, it also provides much larger contiguous chunks than 2M huge =
pages.
>=20
> Virtio notifications - To implement virtio in the parent, we need to
> handle notifications in both directions. Parent to sandbox goes =
through
> a BAR write; sandbox to parent through multiplexed IRQs. We provide
> eventfd support in both directions, which also enables vhost support.
>=20
> NUMA - With Nitro Sandboxes, NUMA became a first class citizen and all
> APIs now support NUMA targeting.
>=20
> Memory Donations - Every sandbox requires hypervisor memory. To allow
> for a larger scale of sandboxes you can run, we add a way to donate
> memory from the parent to the hypervisor. The user visible effect of
> that is that there is a slot limit sysfs file which you can increase.
> On write, we allocate physically contiguous CMA memory and donate it.
>=20
> This series depends on v3 of "nitro_enclaves: Fix enclave release, =
command
> retries and the CPU pool", which I posted earlier at
> https://lore.kernel.org/r/cover.1797062400.git.graf@amazon.com
>=20
> I used Kiro, an AI coding assistant running Claude Opus and GPT =
models,
> to draft the initial code and patch descritptions.
>=20
> I validated all new functionality on x86_64 and arm64 as well as =
ensured
> that Nitro Enclaves are still fully functional after this patch =
series.
>=20
> [1] =
https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nitro-sandb=
oxes.html
>=20
> Alex
>=20
> Changes in v2:
>=20
>  - Rebase onto v7.4-rc6
>  - Allow NE_ALLOC_MEMORY on a running enclave
>  - Say "flags" instead of "flag word" in the uapi header
>  - Rebase onto the reworked CPU pool fixes (Sashiko)
>  - Say the slot pool granule size in the donation patch
>  - Charge NE_ALLOC_MEMORY to the user instead of to the mm
>  - Copy from user space before taking a lock the event worker waits =
for
>  - Show slot_pool only on a device with a slot pool, and make limit =
root
>    only
>  - Refuse NE_SET_INFO_PAGE, NE_ADD_DEVICE and NE_UPDATE_DEVICE_CONFIG =
on a
>    slot without NE_ENCLAVE_PCIE_MODE
>=20
> v1: https://lore.kernel.org/r/cover.1794300002.git.graf@amazon.com
>=20
> Alexander Graf (40):
>  nitro_enclaves: Allow the CPU pool to span NUMA nodes
>  nitro_enclaves: Add NE_ADD_ANY_VCPU
>  nitro_enclaves: Expose CPU pool state under sysfs
>  nitro_enclaves: Document multi-NUMA CPU pools
>  dma-contiguous: add dma_get_numa_cma_area() accessor
>  nitro_enclaves: Add NE_ALLOC_MEMORY ioctl
>  nitro_enclaves: Add NE_MEMORY_SHARED
>  nitro_enclaves: Add NE_ADD_MEMORY_REGION
>  nitro_enclaves: Document the memory pool
>  nitro_enclaves: Add NE_CREATE_VM2 with a launch flag word
>  nitro_enclaves: Add NE_ENCLAVE_PCIE_MODE launch flag
>  nitro_enclaves: Name the device's error codes in the UAPI header
>  nitro_enclaves: Log a reached device limit at info level
>  nitro_enclaves: Add NE_SET_INFO_PAGE
>  nitro_enclaves: Document the info page in the memory pool
>  nitro_enclaves: Turn the command reply into a per-command union
>  nitro_enclaves: Add the slot pool donation commands
>  nitro_enclaves: Donate memory for the slot pool
>  nitro_enclaves: Add the slot pool growth commands
>  nitro_enclaves: Add a helper to grow the slot pool
>  nitro_enclaves: Document the slot pool
>  nitro_enclaves: Expose slot pool state under sysfs
>  nitro_enclaves: Add the device add command
>  nitro_enclaves: Add NE_ADD_DEVICE
>  nitro_enclaves: Read the interrupt multiplexer geometry at probe
>  nitro_enclaves: Donate a bitmap page per multiplexed vector
>  nitro_enclaves: Dispatch multiplexed interrupts to per-queue bindings
>  nitro_enclaves: Add NE_SET_NOTIFY_EVENTFD
>  nitro_enclaves: Report the device's info notification
>  nitro_enclaves: Count multiplexed interrupts under debugfs
>  nitro_enclaves: Map the doorbell window at probe
>  nitro_enclaves: Add NE_SET_VRING_CALL
>  nitro_enclaves: Assert the layout of the ioctl argument structs
>  nitro_enclaves: Pass on the Nitro Sandbox launch flags
>  nitro_enclaves: Add NE_ENCLAVE_DIRECT_MODE
>  nitro_enclaves: Add NE_ENCLAVE_PCIE_HOTPLUG_MODE
>  nitro_enclaves: Add NE_ENCLAVE_CPU_OVERCOMMIT_MODE
>  nitro_enclaves: Add NE_GET_CAPS
>  nitro_enclaves: Add NE_UPDATE_DEVICE_CONFIG
>  nitro_enclaves: Document the driver side of Nitro Sandboxes
>=20
> .../sysfs-devices-virtual-misc-nitro_enclaves |  235 +
> Documentation/virt/ne_overview.rst            |  256 +-
> MAINTAINERS                                   |    1 +
> drivers/virt/nitro_enclaves/Kconfig           |    3 +
> drivers/virt/nitro_enclaves/ne_misc_dev.c     | 5071 +++++++++++++++--
> drivers/virt/nitro_enclaves/ne_misc_dev.h     |  206 +-
> .../virt/nitro_enclaves/ne_misc_dev_test.c    |   22 +
> drivers/virt/nitro_enclaves/ne_pci_dev.c      | 1600 +++++-
> drivers/virt/nitro_enclaves/ne_pci_dev.h      |  599 +-
> include/linux/dma-map-ops.h                   |    7 +
> include/linux/sched/user.h                    |    2 +-
> include/uapi/linux/nitro_enclaves.h           | 1184 +++-
> kernel/dma/contiguous.c                       |   36 +
> samples/nitro_enclaves/ne_ioctl_sample.c      |   10 +-
> 14 files changed, 8546 insertions(+), 686 deletions(-)
> create mode 100644 =
Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
>=20
>=20
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> prerequisite-patch-id: 258b8c18168db49aacbda5156e33978b539666ab
> prerequisite-patch-id: 542b3d78fda912095b75a49becd1b93109befdbc
> prerequisite-patch-id: d7dba80cf6cdbf80d26679dffff1d65cfb3792ac
> prerequisite-patch-id: 318368e966c1925652b7976948f435d42b87c72f
> prerequisite-patch-id: eb35b5d713e7f50f6d1d02310c9afe10b1628fc6
> prerequisite-patch-id: 39a95bffd55d3e0bd5a182da5693a56feb3458de
> prerequisite-patch-id: 3e5dd7616829c0abbb67e96bb0a85e70d2ffa595
> prerequisite-patch-id: 759b5920f842d70e675770608d9088639c10559e
> prerequisite-patch-id: 99c6606e7b7703701a4eb6f3143d5594e148ec62
> prerequisite-patch-id: 9ddb5b971ed5bc15b8d3299b2d8a1be6a02e8263
> prerequisite-patch-id: e9cc48b0a3df828a115fbca1614cb9e0db1739ea
> prerequisite-patch-id: cd88e7e7f3fc9f53d05c980425b3a4495bf2a4be
> prerequisite-patch-id: a0c3a56907acac2297c800209faa2849a8df0e48
> prerequisite-patch-id: 5b5b5f137ac6385c24e6fe7e4a3a0aafe2194e19
> prerequisite-patch-id: ddda591788e29d6e811920b733ff00e7064bb806
> prerequisite-patch-id: b94dfc8bb1039740d88a30535445bb7b3dd1fe74
> prerequisite-patch-id: 35f5f0582930d62f9976cfc2dbb093e98d99b632
> prerequisite-patch-id: 883f545a287b207705785ae2b7043dc17c6b83ab
> prerequisite-patch-id: 9085d4b799e82556e746b9804f2cb6330edc6953
> prerequisite-patch-id: ea86014bb784ac8a8e69a1ccc60cbbcbdb412f13
> prerequisite-patch-id: 63dff43da52934a6e6f5e65c3e235a7114b6b4dc
> prerequisite-patch-id: 6474ee2f62b79962a32f166348518d172cfcb938
> prerequisite-patch-id: f53ee22764b5f13708cacd3e48a59a82d71a270c
> --=20
> 2.47.1
>=20

