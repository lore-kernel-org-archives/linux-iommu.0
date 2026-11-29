Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971890;
	b=AgXUY4cB2QYFjBDhSlqVOemfrEhhMURAx26vUCu6nOOxliPN722j4NsoiRQ6NMNSY1tT
	 RHcYKQuhMqnZnKbinTMvzf32lGk4m1MBxGQN00MIYJoucm0GyNqSecx+2si24NmeeGx61
	 rOxjszyh/8N1ZahZMj+84zrgEezxyrvKngiVc8VjeqGV6KBW+NGhNlMBOnj7AAz2E8+FV
	 7qnfCuqe79b8hD3Z5Q5DktHUhQp5oA920hkBYhZ+vgk82KG+RUaejN/a74xMGYOg74JhY
	 SjB/6zoqg1cYmh35Z55V/tGaHH2Vdr6EHKKIlIHAiMMrm24ldnbU6513rbuVPBhjyLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971890;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=H+tFeU95p/bbcbL5fwLyLG4cs9XOYfILvhofZP3gxgA=;
	b=0mnUoZfCdEBA4mOUd/ENO8s7oPJwAwTYolMS+hLFKOx7vffAgjcErrn9+rbvubA2fKAw
	 UUsatVl7lLeaOcnZ2TED4z2f8Gz1TcHzzVC5DC5Fh+EA1QH+FgGCFexZu+/ukqTMBQWlf
	 OkY2wEgB/V37/c9iuUdZzRWaIx+pNWk0lrT0qRVAOU7Pao/v+nbDOrFbRumdiXZBD6lNu
	 KT93pJNDGx14qYNnHmWOvZ6xOrY84XcLJFctha2z7u9jZgq55N5gCURULXa8DFtRQRwNj
	 6ftVBV8DSOcUxSMU1IXDMkxXyknZg33zz5NAzt1QtNllwPB481RrHZIJhFGQxCdOfrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=MnXlFeLb;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F08E606A327;
	Sun, 29 Nov 2026 17:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F08E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=MnXlFeLb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=H+tFeU95p/bbcbL5fwLyLG4cs9XOYfILvhofZP3gxgA=; b=MnXlFeLbH5Nm7PX7bTdu6XMDQO
	dRol4uZAalBQRtljJBHiiNEdlNM40OaiH7icjTtcQf1QAkOcwm4DOvoinjk/cB4N4QkLo8sfUNcFA
	F9N9IQzuCJvw4G9n4SU6i3FREVeQaWPZvrWREaXsz11+UPmay1Ho0NorLDoTSNJqh0d4XVCjiSqlQ
	BpWc0qmSz4emlWSPaaF5alJ5NGJhQjk6nJsJ0ZiW0Gm01DXT8mdNsILZyVlkU7X/2VdBOpZw/dZsP
	6KzTiGdicnYiHF5evWDJuwFjzCuQMMIp2E1gXe9uyt7JcCxH7+Et/AznC50WeeJk8oJpuurwHfWcl
	LyzTj9eQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 "open list:IOMMU SUBSYSTEM" <iommu@lists.linux.dev>,
 "moderated list:ARM/Rockchip SoC support"
 <linux-arm-kernel@lists.infradead.org>,
 "open list:ARM/Rockchip SoC support" <linux-rockchip@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>, Lucas Tanure <tanure@linux.com>,
 Robin Murphy <robin.murphy@arm.com>, Simon Xue <xxm@rock-chips.com>
Cc: stable@vger.kernel.org
Subject:
 Re: [PATCH] iommu/rockchip: do not walk the page tables of a disabled MMU
Date: Sun, 29 Nov 2026 18:04:45 +0100
Message-ID: <OBTNjpvQTq66l8fhGByoEw@sntech.de>
In-Reply-To: <20261114133738.52817-1-tanure@linux.com>
References: <20261114133738.52817-1-tanure@linux.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Samstag, 14. November 2026, 14:37:37 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Lucas Tanure:
> A page fault handler running while another CPU detaches the same IOMMU
> can read a cleared RK_MMU_DTE_ADDR, turn it into a linear-map pointer
> and dereference it, which panics the machine. A dummy or firmware-left
> address is as unsafe.

Adding Simon Xue from Rockchip who has worked on the iommu before, because
my iommu-foo is definitly not enough ;-) .


Heiko



> Seen on PX30 at reboot: the display controller still fetched an
> unmapped framebuffer, its IOMMU sat in a page fault, ignored the stall
> and paging-disable commands, and had RK_MMU_DTE_ADDR cleared during
> the handler's second run.
>=20
> No wait works: the master shares the line, the RK3588 NPU driver
> detaches from its interrupt thread, where synchronize_irq() deadlocks,
> and synchronize_hardirq() skips a force-threaded handler. A spinlock
> orders the walk against the register clear.
>=20
> 6.1 vendor kernel log, rk_pagefault_done is the walk, per CPU:
>=20
>   CPU 1, init, reboot path:
>   [ 1069.789374][    T1] rk_iommu ff460f00.iommu: Enable stall request ti=
med out, retry_count =3D 0, status: 0x0002cb
>   [ 1069.791314][    T1] rk_iommu ff460f00.iommu: Disable paging request =
timed out, retry_count =3D 0, status: 0x0002cb
>   [ 1069.830197][    T1] Call trace:
>   [ 1069.830922][    T1]  iommu_detach_device+0xd0/0xdc
>   [ 1069.831483][    T1]  rockchip_drm_dma_detach_device+0x1c/0x34
>   [ 1069.832033][    T1]  vop_crtc_atomic_disable+0xb0c/0xc44
>   [ 1069.832751][    T1]  drm_atomic_helper_commit_modeset_disables+0x348=
/0x690
>   ...
>   [ 1069.836601][    T1]  drm_atomic_helper_shutdown+0xa0/0x158
>   [ 1069.837152][    T1]  rockchip_drm_platform_shutdown+0x18/0x2c
>   [ 1069.837870][    T1]  platform_shutdown+0x3c/0x54
>   [ 1069.838599][    T1]  device_shutdown+0x194/0x260
>   [ 1069.839160][    T1]  kernel_restart+0x40/0x128
>=20
>   CPU 0, page fault handler:
>   [ 1069.790364][    C0] rk_iommu ff460f00.iommu: Page fault at 0x0000000=
0ffee0000 of type read
>   [ 1069.792129][    C0] rk_iommu ff460f00.iommu: Page fault while iommu =
not attached to domain?
>   [ 1069.792184][    C0] rk_iommu ff460f00.iommu: Page fault at 0x0000000=
0ffee0280 of type read
>   [ 1069.794604][    C0] Unable to handle kernel paging request at virtua=
l address ffffff8000000ffc
>   [ 1069.805998][    C0] Internal error: Oops: 0000000096000006 [#1] PREE=
MPT SMP
>   [ 1069.809484][    C0] pc : rk_pagefault_done+0x1b4/0x3c8
>   [ 1069.810548][    C0] lr : rk_pagefault_done+0x19c/0x3c8
>   [ 1069.832390][    C0] Call trace:
>   [ 1069.833116][    C0]  rk_pagefault_done+0x1b4/0x3c8
>   [ 1069.833844][    C0]  rk_iommu_irq+0x64/0xc8
>   [ 1069.834395][    C0]  __handle_irq_event_percpu+0xe8/0x2ac
>   [ 1069.834945][    C0]  handle_irq_event+0x40/0xbc
>   [ 1069.835675][    C0]  handle_fasteoi_irq+0x118/0x28c
>   [ 1069.836404][    C0]  generic_handle_domain_irq+0x44/0x6c
>   [ 1069.836954][    C0]  gic_handle_irq+0x60/0xf0
>   [ 1069.837505][    C0]  call_on_irq_stack+0x3c/0x5c
>   [ 1069.838235][    C0]  do_interrupt_handler+0x4c/0x94
>   [ 1069.838963][    C0]  el1_interrupt+0x44/0xa8
>   [ 1069.839446][    C0]  el1h_64_irq_handler+0x18/0x2c
>   [ 1069.839997][    C0]  el1h_64_irq+0x78/0x7c
>   [ 1071.215224][    C0] Kernel panic - not syncing: Oops: Fatal exceptio=
n in interrupt
>=20
> Fixes: c68a292152d3 ("iommu/rockchip: rk3288 iommu driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  drivers/iommu/rockchip-iommu.c | 28 ++++++++++++++++++++++------
>  1 file changed, 22 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iomm=
u.c
> index 1fa3110b142a..0f40d9678344 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -115,6 +115,7 @@ struct rk_iommu {
>  	struct iommu_device iommu;
>  	struct list_head node; /* entry in rk_iommu_domain.iommus */
>  	struct iommu_domain *domain; /* domain to which iommu is attached */
> +	spinlock_t lock;
>  	const struct rk_iommu_ops *rk_ops;
>  };
> =20
> @@ -543,7 +544,8 @@ static int rk_iommu_force_reset(struct rk_iommu *iomm=
u)
>  	return 0;
>  }
> =20
> -static void log_iova(struct rk_iommu *iommu, int index, dma_addr_t iova)
> +static void log_iova(struct rk_iommu *iommu, struct iommu_domain *domain,
> +		     int index, dma_addr_t iova)
>  {
>  	void __iomem *base =3D iommu->bases[index];
>  	u32 dte_index, pte_index, page_offset;
> @@ -563,6 +565,12 @@ static void log_iova(struct rk_iommu *iommu, int ind=
ex, dma_addr_t iova)
> =20
>  	mmu_dte_addr =3D rk_iommu_read(base, RK_MMU_DTE_ADDR);
>  	mmu_dte_addr_phys =3D iommu->rk_ops->pt_address(mmu_dte_addr);
> +	if (domain =3D=3D &rk_identity_domain ||
> +	    mmu_dte_addr_phys !=3D to_rk_domain(domain)->dt_dma) {
> +		dev_err(iommu->dev, "iova =3D %pad: page directory %#x is not the atta=
ched domain's, not walked\n",
> +			&iova, mmu_dte_addr);
> +		return;
> +	}
> =20
>  	dte_addr_phys =3D mmu_dte_addr_phys + (4 * dte_index);
>  	dte_addr =3D phys_to_virt(dte_addr_phys);
> @@ -593,6 +601,7 @@ static void log_iova(struct rk_iommu *iommu, int inde=
x, dma_addr_t iova)
>  static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
>  {
>  	struct rk_iommu *iommu =3D dev_id;
> +	struct iommu_domain *domain;
>  	u32 status;
>  	u32 int_status;
>  	dma_addr_t iova;
> @@ -606,6 +615,8 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
>  	if (WARN_ON(clk_bulk_enable(iommu->num_clocks, iommu->clocks)))
>  		goto out;
> =20
> +	spin_lock(&iommu->lock);
> +	domain =3D READ_ONCE(iommu->domain);
>  	for (i =3D 0; i < iommu->num_mmu; i++) {
>  		int_status =3D rk_iommu_read(iommu->bases[i], RK_MMU_INT_STATUS);
>  		if (int_status =3D=3D 0)
> @@ -625,15 +636,15 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_=
id)
>  				&iova,
>  				str_write_read(flags =3D=3D IOMMU_FAULT_WRITE));
> =20
> -			log_iova(iommu, i, iova);
> +			log_iova(iommu, domain, i, iova);
> =20
>  			/*
>  			 * Report page fault to any installed handlers.
>  			 * Ignore the return code, though, since we always zap cache
>  			 * and clear the page fault anyway.
>  			 */
> -			if (iommu->domain !=3D &rk_identity_domain)
> -				report_iommu_fault(iommu->domain, iommu->dev, iova,
> +			if (domain !=3D &rk_identity_domain)
> +				report_iommu_fault(domain, iommu->dev, iova,
>  						   flags);
>  			else
>  				dev_err(iommu->dev, "Page fault while iommu not attached to domain?\=
n");
> @@ -651,6 +662,7 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
> =20
>  		rk_iommu_write(iommu->bases[i], RK_MMU_INT_CLEAR, int_status);
>  	}
> +	spin_unlock(&iommu->lock);
> =20
>  	clk_bulk_disable(iommu->num_clocks, iommu->clocks);
> =20
> @@ -921,16 +933,19 @@ static struct rk_iommu *rk_iommu_from_dev(struct de=
vice *dev)
>  /* Must be called with iommu powered on and attached */
>  static void rk_iommu_disable(struct rk_iommu *iommu)
>  {
> +	unsigned long flags;
>  	int i;
> =20
>  	/* Ignore error while disabling, just keep going */
>  	WARN_ON(clk_bulk_enable(iommu->num_clocks, iommu->clocks));
>  	rk_iommu_enable_stall(iommu);
>  	rk_iommu_disable_paging(iommu);
> +	spin_lock_irqsave(&iommu->lock, flags);
>  	for (i =3D 0; i < iommu->num_mmu; i++) {
>  		rk_iommu_write(iommu->bases[i], RK_MMU_INT_MASK, 0);
>  		rk_iommu_write(iommu->bases[i], RK_MMU_DTE_ADDR, 0);
>  	}
> +	spin_unlock_irqrestore(&iommu->lock, flags);
>  	rk_iommu_disable_stall(iommu);
>  	clk_bulk_disable(iommu->num_clocks, iommu->clocks);
>  }
> @@ -997,7 +1012,7 @@ static int rk_iommu_identity_attach(struct iommu_dom=
ain *identity_domain,
>  	if (iommu->domain =3D=3D identity_domain)
>  		return 0;
> =20
> -	iommu->domain =3D identity_domain;
> +	WRITE_ONCE(iommu->domain, identity_domain);
> =20
>  	spin_lock_irqsave(&rk_domain->iommus_lock, flags);
>  	list_del_init(&iommu->node);
> @@ -1051,7 +1066,7 @@ static int rk_iommu_attach_device(struct iommu_doma=
in *domain,
>  	if (ret)
>  		return ret;
> =20
> -	iommu->domain =3D domain;
> +	WRITE_ONCE(iommu->domain, domain);
> =20
>  	spin_lock_irqsave(&rk_domain->iommus_lock, flags);
>  	list_add_tail(&iommu->node, &rk_domain->iommus);
> @@ -1227,6 +1242,7 @@ static int rk_iommu_probe(struct platform_device *p=
dev)
>  		return -ENOMEM;
> =20
>  	iommu->domain =3D &rk_identity_domain;
> +	spin_lock_init(&iommu->lock);
> =20
>  	platform_set_drvdata(pdev, iommu);
>  	iommu->dev =3D dev;
>=20




