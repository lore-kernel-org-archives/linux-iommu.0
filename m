Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679943;
	b=OTFwSiKHtDYAjIXZw5+8jPuLdiR3TLjv/GJE4vgKJV81qczvCoOOIEJd3Yctdnt1Zp+8
	 Gcgwka7fhBQmLfDq/7Pzqod2Ya0DreDOySb7giIO/ATn7ZjlgLWsH0d8Zj4rfsxL2gvP1
	 BcaF5MT/p45uQObYDV5smrYFxakBJKkKdHgV2baBF2yq8Cr2wqBDmOIPIm7H/Ag/8Hzj6
	 T6xFcOrzIVjVMxNGO+naECLLDhkf4x63V9k5LUsmIDJck1eDO4iePgwCbxSvoDPptzWjR
	 nS8deAy68yxt9E/fj3zodA2Fbb3vxd54LLII8fWxiWHfIlq9vbNE/1b/UjPMMBlwTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679943;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=wEgdXZSHoW7MF3ByI9nWqaAQx30MWFoLms1ba8cO6D8=;
	b=ZxGhSUUTXhuVpSz2k4a0mQz8QsXhx0sstfuPN/csDV/kIln9+ngbY2Q1PkQCP8qWHYCl
	 zp3owU284yU4BMl/+26Ph7VcPYmK6ZoBXzgt03VHvJC4AgUDH0mmlh7VCf2iYjc+Yxm4t
	 Zyrtc7vYL4SAE0aq96vXjWwWmelZTwEQWZetGRR/6AgOJ3oGki4WWegwDcJMh887OEMPi
	 VZNrqiuu5KSDgQyGI03VCE9dksPcbKZgUcCJfIRXFhD6TYsua5bblOz5bEo/mNkox6HgP
	 kRNmuil1tJbD+Mfg6G8Exg+oi/EZxtomzKDUxp8Hjoy7YPZb8cNUJ9to1XMOlS7YTEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7m7z2Nh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31EE606A32F;
	Mon,  7 Dec 2026 21:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7m7z2Nh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90691F00936;
	Mon,  7 Dec 2026 21:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679943;
	bh=wEgdXZSHoW7MF3ByI9nWqaAQx30MWFoLms1ba8cO6D8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=X7m7z2Nhx3xlsrIyo0el9JPyK/0GfRtekNW6kDItc6lBHEYNASJAH2wglL4Gg9v0D
	 knmhbTG7m30n34VS3cAw4debXGfne1LG5UqbIJR7v0zm2ctFUDJMSWJYG9/6CQhWEm
	 sy8DQz0g8zLaCBIiPoSghkFNaasSkWkZ4kQ8TRyD7Bf4xb2qKoItGAKL37PNCNXXi0
	 VgFrUpN8PLGCNgWg9THO5etAh9hajo/+HakMjOWN4ZiVCna7GH6RCzC28XNBPagX/w
	 42vC6/+AUeo/0qE0FraQ5CaDBxvwzPbYidpWA/VRtHXILIsP0JoGf16xrmzIREbZZa
	 7W48A+fSgV+pA==
Content-Type: multipart/mixed; boundary="===============6239707616706701288=="
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <9283786828e577f3db72edd4a60f8dd150c6e08cbe170334a0d2f3097c577854@mail.kernel.org>
In-Reply-To: <20261207205900.4033348-5-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-5-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 04/12] net: bpf_nic: Add the PCI driver
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,linux-pci@vger.kernel.org,iommu@lists.linux.dev,torvalds@linux-foundation.org,gregkh@linuxfoundation.org,kuba@kernel.org,bhelgaas@google.com,robin.murphy@arm.com,saeedm@nvidia.com,leonro@nvidia.com,tariqt@nvidia.com,mbloch@nvidia.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 21:45:41 +0000 (UTC)

--===============6239707616706701288==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> net: bpf_nic: Add the PCI driver

TL;DR:
- After a failed fatal PCI error recovery, the restart may never succeed and
  loop FLR/probe forever
- Reset path may not lock the upstream bridge's config access; possible
  unlocked bus-reset warning, not a bug commonly

> diff --git a/drivers/net/bpf_nic/pci.c b/drivers/net/bpf_nic/pci.c
> --- /dev/null
> +++ b/drivers/net/bpf_nic/pci.c

[ ... ]

> +/* The caller holds the device lock */
> +static int bpf_nic_reset(struct bpf_nic *nic)
> +{
> +	int err;
> +
> +	pci_cfg_access_lock(nic->pdev);
> +	err = pci_reset_function_locked(nic->pdev);
> +	pci_cfg_access_unlock(nic->pdev);
> +	if (err)
> +		return err;
> +	return READ_ONCE(nic->failed) ? -EIO : 0;
> +}

This isn't a bug in the common case, but should bpf_nic_reset() also lock
config access of the upstream bridge?

This locks config access of the function itself, but pci_reset_function()
from sysfs takes pci_dev_lock() on pci_upstream_bridge() first, while
pci_reset_function_locked() takes no lock.

For a function whose reset method is "bus", the path is:

__pci_reset_function_locked()
  pci_reset_bus_function()
    pci_parent_bus_reset()
      pci_bridge_secondary_bus_reset(bridge)
        if (!dev->block_cfg_access)
            pci_warn_once(dev, "unlocked secondary bus reset via: %pS\n", ...);
        pcibios_reset_secondary_bus(dev);

The bus method is used for a function that has no FLR, AF FLR or PM reset
and is alone on its secondary bus.  On such a card the first reset prints
the "unlocked secondary bus reset" warning, and a concurrent setpci or
sysfs config write to the bridge can interleave with the reset.  This path
runs on every attach, update, failure and detach.

mlxsw_pci_reset_at_pci_disable() locks config access on the bridge and the
device, and vfio_pci_core_disable() uses pci_dev_trylock() on the bridge
and then on the device.

Since the caller already holds the device lock, would the bridge need a
trylock (pci_cfg_access_trylock() or pci_dev_trylock())?  A blocking
pci_cfg_access_lock(bridge) could deadlock against a sysfs
pci_reset_function() on the same card, which holds the bridge and waits for
this device's lock.

[ ... ]

> +static pci_ers_result_t bpf_nic_error_detected(struct pci_dev *pdev,
> +					       pci_channel_state_t state)
> +{
> +	bpf_nic_suspend(&pdev->dev);
> +	if (state != pci_channel_io_perm_failure)
> +		return PCI_ERS_RESULT_CAN_RECOVER;
> +
> +	/*
> +	 * The PCI core does not call resume() after this. But another device
> +	 * can be the one that failed, so let bpf_nic_work() try a restart.
> +	 */
> +	bpf_nic_resume(&pdev->dev);
> +	return PCI_ERS_RESULT_DISCONNECT;
> +}

Can this restart ever succeed after a failed fatal recovery?

Take pcie_do_recovery(dev, pci_channel_io_frozen, ...).
report_error_detected() sets error_state to frozen and bpf_nic_error_detected()
votes CAN_RECOVER.  Another device under the same port can make the merged
status fail (for example an unbound non-bridge function voting
PCI_ERS_RESULT_NO_AER_DRIVER), which is the "another device can be the one
that failed" case in the comment.

The bus is still reset because state == frozen, the status is not
RECOVERED, and the core goes to failed: and calls
report_perm_failure_detected().  That calls error_detected(dev,
pci_channel_io_perm_failure) but does not write error_state, and since
bpf_nic never votes NEED_RESET the slot_reset walk (which sets error_state
to normal) has not run.  So error_state stays pci_channel_io_frozen.

bpf_nic_resume() clears @suspended, and bpf_nic_can_start() only checks:

    return !nic->suspended && pci_device_is_present(nic->pdev);

pci_device_is_present() checks for perm_failure only, so this returns true.
Then bpf_nic_work() -> bpf_nic_restart() -> bpf_nic_reset() ->
pci_reset_function_locked() does an FLR, and pci_dev_restore() ->
pci_restore_state() -> __pci_restore_msix_state() writes the MSI-X entries
through __pci_write_msi_msg() and pci_msix_write_vector_ctrl().  Since
2e2f69fc8ae2 ("PCI/MSI: Skip MSI/MSI-X programming while the channel is
offline") both skip the hardware while pci_channel_offline(), so every
vector stays masked with no address.

Later in the series, 2f01d73e1fb5 ("net: bpf_nic: Register the
struct_ops"), bpf_nic_reg_ok() also refuses every BAR 0 access while
pci_channel_offline():

    return IS_ALIGNED(offset, size) &&
           offset < pci_resource_len(nic->pdev, 0) &&
           !pci_channel_offline(nic->pdev);

So probe() reads all ones and its writes are dropped.  If probe() still
returns success, no queue interrupt arrives and bpf_nic_tx_timeout() marks
the driver failed again.  Either way, bpf_nic_work() would repeat the FLR
plus probe/remove cycle forever with the backoff reaching 30 s, and the
device never works.  The restart in this branch seems to help only after a
non-fatal (pci_channel_io_normal) failure.

Would it make sense for bpf_nic_can_start() to also require
!pci_channel_offline(nic->pdev), as bpf_nic_reg_ok() does, and for the
comment to be reworded?  pci.c is unchanged through 232d54b71f57, so this
persists to the end of the series.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47919704757
--===============6239707616706701288==--
