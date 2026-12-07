Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679000;
	b=hHOSOiQxhiWR8u2Dm+acHO1ubofhLqxYIkoeso37AOjDZNa215q74H1MT0a3FKrw6vpd
	 dwIyiTpe7aaNhgBKjb2m9rLc5hf7j6pxVkNSO8cdGS92QoeaLuZ8k117ouMo0m5mg0UC2
	 G5BzzK/msiFiv4yAhAEsIeGiy5G+6h+JPs86HFFCdUd7DMds4jnUWeafll4DNmUB4SJGS
	 VhW3AHaGsViJXfbtl0KMp60vvKFF5cCTWXLU2gsS+Kp/ZLyolspkdw2ZTkxGrXF45zGTC
	 krM5l16Oz9w8NONTou73Ma3lHyYpZD+0NynQfXby7HOX1SYCRxyigcle7d3vqO2pdFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679000;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=mk3pprF3F9a7STbxnnjUXNkQMjG7Zk9gN3uKKSbC0KM=;
	b=k3ANM7hpH/lad7kn9CYtdGDQpfip4yfDMdsmWD73CLg7mIZD+fl9C+1zyGR1x3UChKFI
	 Ks9Zj2NEOVDfqyquTUyQ7sIG1YXnmcEMQQqhZNiLc7HZ1UneYOkOD4okI85eUvPHI63g/
	 aEN50rXWTfBgVnRpooJENiRuEc/E2iEOpeoBvAauIpfBNBq/hrkIa+qKSIN7kAjAN2zX1
	 00YBcZhOEXS4ZlMU+Lt2RmSU8aUEb9q+vpwCQb13vSPQcD0RuEwjXMdcFqpUweQLyzzZd
	 GvqKRGRIXycKIJeqD2dc1QUr6drhPlpw1f1RL7L2mIyPMHLtjPwYujhZOabF6wnHvbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6Xx7adE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546A6606A31C;
	Mon,  7 Dec 2026 21:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6Xx7adE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590A31F00A04;
	Mon,  7 Dec 2026 21:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679000;
	bh=mk3pprF3F9a7STbxnnjUXNkQMjG7Zk9gN3uKKSbC0KM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=a6Xx7adE3JapDJpIw6777NCL82DvTD+Rk0bUMYzeSdXcOhcBKu2Pyyu5/ghYNA2OR
	 cmzwmOxEFlh9GqgYDzrQaIsRO8XO1w1nwnhFlL0g/GG5uPmUu4SJ736PLhJr1WvzeH
	 oJTGYCC3cUIojtho2Vq8lwg+jDj/AZ/p86UqitAnvyY+NwGmYLT1bA94yQd2s2f6mt
	 wMU011lXfXh/YYv/0b7SsAGYjUNye5Ur+nA9tRJcYowK4KsPZlLYwFshccWFOdul2R
	 P9u3xLxLcTQ7FSFOISaqOmUAj9OhAGbQstKc2fwF/PDbbmMRve9iPyTr3dMCZT1S74
	 hHkdUU9n/EgFQ==
Content-Type: multipart/mixed; boundary="===============5838660633897250981=="
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <1789a3bb515850e10f829211a50cd9973a958794ae614eddd2bab2fcd412ac6e@mail.kernel.org>
In-Reply-To: <20261207205900.4033348-3-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-3-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 02/12] net: bpf_nic: Let a device reach the arena and nothing else
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,linux-pci@vger.kernel.org,iommu@lists.linux.dev,torvalds@linux-foundation.org,gregkh@linuxfoundation.org,kuba@kernel.org,bhelgaas@google.com,robin.murphy@arm.com,saeedm@nvidia.com,leonro@nvidia.com,tariqt@nvidia.com,mbloch@nvidia.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 21:29:58 +0000 (UTC)

--===============5838660633897250981==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> net: bpf_nic: Let a device reach the arena and nothing else

TL;DR:
- bpf_nic_dma_unmap_all() page_ref_count() > 2 may wrongly uncharge arena
  pages shared by devices or user mappings, or skip socket-held ones
- isolation check may miss IOMMU_RESV_DIRECT_RELAXABLE identity mappings, so a
  bad descriptor could reach RMR/RMRR memory

> diff --git a/drivers/net/bpf_nic/dma.c b/drivers/net/bpf_nic/dma.c
> new file mode 100644
> --- /dev/null
> +++ b/drivers/net/bpf_nic/dma.c

[ ... ]

> +int bpf_nic_check_isolation(struct pci_dev *pdev)
> +{
[ ... ]
> +	else if (dev->iommu->require_direct)
> +		why = "the platform has mapped memory for it";

The commit message says the driver refuses a card "for which the platform
has mapped other memory".  Does this test cover all of the platform
mappings?

dev->iommu->require_direct is only set for IOMMU_RESV_DIRECT regions.  In
iommu_create_device_direct_mappings():

    if (entry->type == IOMMU_RESV_DIRECT)
        dev->iommu->require_direct = 1;

    if ((entry->type != IOMMU_RESV_DIRECT &&
         entry->type != IOMMU_RESV_DIRECT_RELAXABLE) ||
        !iommu_is_dma_domain(domain))
        continue;
    ... iommu_map(domain, addr - map_size, addr - map_size, ...)

IOMMU_RESV_DIRECT_RELAXABLE regions are identity-mapped into the DMA domain
as well, but they do not set require_direct.  bpf_nic keeps the default
DMA domain (iommu_is_dma_domain() is required above, and bpf_nic_attach()
uses dma_iova_try_alloc() on it), so those mappings stay live.

Such regions come from IORT RMR nodes with ACPI_IORT_RMR_REMAP_PERMITTED on
ARM64, and from RMRRs of USB and graphics functions on Intel.  For such a
card every check passes, yet a wrong address in a descriptor can reach the
RMR/RMRR memory instead of faulting in the IOMMU.

Should this also refuse devices that have IOMMU_RESV_DIRECT_RELAXABLE
regions, for example by walking iommu_get_resv_regions() for both direct
types?

[ ... ]

> +void bpf_nic_dma_unmap_all(struct bpf_nic *nic)
> +{
> +	static DEFINE_MUTEX(uncharge_lock);	/* devices can share pages */
[ ... ]
> +	xa_for_each(&nic->dma_pages, index, page) {
> +		/*
> +		 * A socket can still hold this page. Uncharge it, so that the
> +		 * cgroup does not pay for it and for the next driver too.
> +		 */
> +		if (page_ref_count(page) > 2)
> +			memcg_kmem_uncharge_page(page, 0);
> +		put_page(page);
> +	}

Is a fixed threshold of page_ref_count(page) > 2 right here?  It assumes
exactly one arena reference and one bpf_nic reference, and treats any
extra reference as a socket.

If two devices have mapped the same arena page (the uncharge_lock comment
says devices can share pages), the count is 1 (arena) + 1 (device A) + 1
(device B) = 3.  At A's reset this calls memcg_kmem_uncharge_page() although
no socket holds the page.  The page is still owned by the arena and mapped
by B, and memcg_data is cleared, so the later free in arena_free_pages()
does not uncharge it.

arena_vm_fault() also takes a reference for each user space mapping of an
arena page, so a DMA page touched by user space (the drivers use
BPF_F_MMAPABLE arenas) is uncharged the same way.

The opposite case also looks possible.  The commit message says "bpf_nic
holds a reference to each mapped page, even if the driver frees the page".
If the driver freed a mapped page, for example in remove(), and one unread
skb frag still holds it, the count is 1 (bpf_nic) + 1 (socket) = 2.  The
page is not uncharged, which is the case the commit message describes:

> Otherwise sockets that nobody reads fill the cgroup of the driver, until
> its probe() runs out of memory.

Could the decision use a known count of owners instead of a fixed
threshold, for example by checking whether the page is still in the arena
with vmalloc_to_page(arena + offset) == page and counting how many bpf_nic
mappings hold it?  The same "== 2" assumption is reused later in
bpf_nic_rx_busy() in txrx.c.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47919704757
--===============5838660633897250981==--
