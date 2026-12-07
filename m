Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679008;
	b=5VVhIwYwy26LJOhWAotUo4PJF2HxkVqi3CrtMaxClRLAqSM8Eq3KZ1C7IydiEtBFikRn
	 w3fCZwSePotQaK+gv8u3t3jq4qyplvd0aWZiugbD6w/nlUd37+LCj7zQ3vxrk6cA5n0tb
	 odX+F+Xze+So+ZGBjtNApHoR05yKZ/4elhtwr9I1ro7upy+bcoMqyBuef9cgWj6y6Ei1K
	 CWeFrHVBFz0CP+IXTFktokz3dWOyWcXl4ggyXFQ2ZuvehhArTVC1h1TpjJujDW5n5dGE0
	 HhYMKPSz2EMLK5tqSsakxHYe1KL77UJWnjnlenylvhEuJscZjmIASEwkfIwd1XobM2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679008;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=6EKx6n3nlt1V9t1MyMXwvOZQmzdbI1GcY0u4NO4L5o4=;
	b=5rwLSuOSqPg/nKeRtYKkY+f1w9ARA5dPKxo1VfOV/qt9R9ye8mxswmYvn05Ir0YUlyCs
	 SShzP2B4L6B0TA8b0LnWrbI0808biMTUGfhGMN17SGejbv7gXVSjquovrY4uRl7iHBlx6
	 fYaRkevDtVyybiX3bVLU4Cz1ueNtkgrnUHiSZZbd7eN76kT9BE2HYACQQv9qgMRXNrb0v
	 2Q/av4A1jLQ+MEUAcVhSWj1oJPKEE0p/bZN3FKYzGB79o9GR0At3VHy5hVb1tdDPtJ3i8
	 RkEdrgchYYxe0RwoSHsl6nkU90eiKDMST/VkLU6ow3pJ6/x9rzsXg6slQ7umYJ13QUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOwKIkvA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86E6606A330;
	Mon,  7 Dec 2026 21:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOwKIkvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3A11F00936;
	Mon,  7 Dec 2026 21:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679007;
	bh=6EKx6n3nlt1V9t1MyMXwvOZQmzdbI1GcY0u4NO4L5o4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=AOwKIkvALNsSKYD66G310+Ya68Auh3cjqUzwD6deWLv84ZjsSRoraS6GzhWJIQO2X
	 GVl50Z71VP9tI5oFzo/MSTpuTr6s9J54kYKzBkOjbVM+3I0OWEeXtYkSuBIf78Jmmz
	 1/Hh0BogthKUB/SfqrXiRuoGFaFyGipwGPFnSEtYMX0NXHdYJ1aHQcWztJrH+4xckx
	 JYhlorxJhc6E26Is9lX1pCc22uXtfSKho/woMb+HXLpEQIZ3dDZ+696OCRrAVAq0wf
	 bkq7EdtO347+yJSZdsvQARZxPIYxKLiK52U9eA6LP9eHfDC9LOXB/CSqx97NSWbXeA
	 ppsSwDLyz0mCw==
Content-Type: multipart/mixed; boundary="===============7501013980524815531=="
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <891c5ce857a3e5e4947f059a6b266bdd5e7e29bf7f715f53212cd71bb274552a@mail.kernel.org>
In-Reply-To: <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,linux-pci@vger.kernel.org,iommu@lists.linux.dev,torvalds@linux-foundation.org,gregkh@linuxfoundation.org,kuba@kernel.org,bhelgaas@google.com,robin.murphy@arm.com,saeedm@nvidia.com,leonro@nvidia.com,tariqt@nvidia.com,mbloch@nvidia.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 21:30:06 +0000 (UTC)

--===============7501013980524815531==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> net: bpf_nic: Add a driver for igb

TL;DR:
- igb_own_phy() release after an op timeout may write all ones to SW_FW_SYNC,
  possibly making later opens fail with -EBUSY
- igb_service() may leave rx_missed_errors at 0 by not reading RQDPC drops

> diff --git a/drivers/net/bpf_nic/progs/igb.bpf.c b/drivers/net/bpf_nic/progs/igb.bpf.c
> new file mode 100644
> --- /dev/null
> +++ b/drivers/net/bpf_nic/progs/igb.bpf.c

[ ... ]

> +/* Take or drop the PHY, which is shared with the firmware */
> +static int igb_own_phy(struct bpf_nic *nic, bool own)
> +{
> +	u32 func = bpf_nic_read32(nic, E1000_STATUS) & E1000_STATUS_FUNC_MASK;
> +	u32 mask = func ? E1000_SWFW_PHY1_SM : E1000_SWFW_PHY0_SM;
> +
> +	for (int i = 0; i < 200; i++) {
> +		u32 sync;
> +		bool ok;
> +
> +		/*
> +		 * Ignore a timeout: an op that was cancelled can have left the
> +		 * semaphore taken.
> +		 */
> +		igb_wait(nic, E1000_SWSM, E1000_SWSM_SMBI, 0);
> +		igb_modify(nic, E1000_SWSM, 0, E1000_SWSM_SWESMBI);
> +
> +		sync = bpf_nic_read32(nic, E1000_SW_FW_SYNC);
> +		ok = (bpf_nic_read32(nic, E1000_SWSM) & E1000_SWSM_SWESMBI) &&
> +		     !(own && (sync & mask << 16));
> +		if (ok)
> +			igb_modify(nic, E1000_SW_FW_SYNC, mask, own ? mask : 0);

Can this write all ones into SW_FW_SYNC when the op has run out of time?

After the op deadline, bpf_nic_read32() returns U32_MAX, while
bpf_nic_write32() still calls writel().  Documentation/networking/bpf_nic.rst
says registers read as all ones after that point.

On the release path (own == false), every test passes on all-ones reads:

    func = 0xFFFFFFFF & E1000_STATUS_FUNC_MASK  -> mask is E1000_SWFW_PHY1_SM
    SWSM & E1000_SWSM_SWESMBI                   -> non-zero
    own && ...                                  -> skipped

so igb_modify(nic, E1000_SW_FW_SYNC, mask, 0) reads U32_MAX and writes
0xFFFFFFFB back.  That marks every software and firmware semaphore as taken,
and on function 0 it does not release this port's own PHY0 bit.

A reachable path is igb_open() -> igb_start_phy() -> igb_own_phy(nic, true)
succeeds -> MDIC write -> igb_wait(MDIC) -> BPF_NIC_OP_TIMEOUT expires ->
igb_own_phy(nic, false).

SW_FW_SYNC is shared by both ports and the firmware, so the next open's
igb_own_phy(nic, true) would see "sync & mask << 16" and fail with -EBUSY
on every restart.  The other port's driver would also be unable to take the
PHY or NVM semaphores.  It is not verified whether a function reset or
CTRL.RST clears this register on real hardware.

Should an all-ones read of E1000_STATUS or E1000_SW_FW_SYNC be treated as a
failure, skipping the read-modify-write?  Alternatively, could the write
kfuncs skip writes after the deadline?

[ ... ]

> +SEC("struct_ops.s")
> +int BPF_PROG(igb_service, struct bpf_nic *nic)
> +{

[ ... ]

> +	bpf_nic_set_link(nic, status & E1000_STATUS_LU, speed);
> +	bpf_nic_rx_missed(nic, bpf_nic_read32(nic, E1000_MPC));

igb_open_queue() sets E1000_SRRCTL_DROP_EN on every rx queue:

	bpf_nic_write32(nic, E1000_SRRCTL(n),
			IGB_RX_BUF >> E1000_SRRCTL_BSIZEPKT_SHIFT |
			E1000_SRRCTL_DESCTYPE_ADV_ONEBUF |
			E1000_SRRCTL_DROP_EN);

With DROP_EN, a frame that arrives when a queue has no free descriptor is
dropped by that queue and counted in E1000_RQDPC(n).  MPC counts a different
case, frames lost because the on-chip packet buffer was full.  The C driver
treats them separately: igb_update_stats() reads E1000_RQDPC(i) per queue
and adds MPC on top.  The C driver also sets DROP_EN only for some queues
(igb_setup_srrctl()), while this driver sets it always.

When NAPI falls behind and a 256-entry ring runs dry, can these drops go
unreported, leaving rx_missed_errors at 0?  That seems at odds with the
bpf_nic_rx_missed() description, "count frames that the device has dropped
for lack of room".

Should igb_service() also report E1000_RQDPC(i) for i < nr_queues?  On the
82576 that register clears on read.

No later commit in the series changes igb.bpf.c.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47919704757
--===============7501013980524815531==--
