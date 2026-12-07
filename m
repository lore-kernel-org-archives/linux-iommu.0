Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679951;
	b=YcVyGnMKVGc2/Z98e0r9Pwi5PrVLV6HxmvhnLqDvOvdF3AQ0fR2AZ3Hbqj4ngnayighA
	 Xd2ly4h+I4ipeCnETqpKeKHqtsoXR7BQxhc7y8K4WXdPw+PeRGWz7dhbjfaCJuDUa5IlS
	 7J3zZL3Vs4Etd1M25D0XH9+K8govKMMQxsW8R9DPq/SI1fCt8g7dN6TDIUbyycTF1EYuX
	 e+01JlCrtqSWX1m0WYnf2UdJ1b3G1WD+toG/0BikvsoxhHWeqXB+mKiDIb9xUZD011cpW
	 B4dmgbtlhVs86AWw4L1PATA1opg8NRUXpq0OnKVZa8WfmxNjNodvOPvoC5ZnlRyBndw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679951;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=6WIGZfo+/tjPJraxZSv6/+a4kCO6dRAsNSvkENTo3+c=;
	b=Ai8SYTnFAaehgBDDaKQk+Csz9Uhx73nIapmlgBgQ22n9uH64i/arvbmF1RIu+QTYvUqx
	 borpJR7waXH/omMXgSwwnCWe5SqLV8gLHa+EHtpsr78Lu+EL/ZtouK+ukYZYBwpWFuCYN
	 HYrWf2WdTpTRDTitVtXdMFmhvkG0GQlCNhd5e+RvJkIcdmc3oPQFyKfCJ/LjQ/DgSJRYK
	 dmfAPYApwPU4gDO10Zepkh06YbZG0cjIY0CkiElKRzlIbt7DjjIuTP41ACBD/+UOmLkZB
	 cjejn9Eu4TgFQeUvYcvHcEdE4N0zPNBaTpor64AgkKHAVvhI5UQxxPYoYzRrrTv5MQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJUcsn4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DF1606A32F;
	Mon,  7 Dec 2026 21:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJUcsn4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E489A1F00936;
	Mon,  7 Dec 2026 21:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679950;
	bh=6WIGZfo+/tjPJraxZSv6/+a4kCO6dRAsNSvkENTo3+c=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=HJUcsn4Isrg3w1ITJ5iDXRmptHSJ20zI14FtZfn6wboB2l9XspL0Nc2yq6d3k4x3H
	 +to68I+P3llnPWDtRr0sVKosTfYRwAHlBw4FSHDs+uPenOCJC2eEImuSN7EqEmfsNi
	 74lq7W24IalYhkSAYsSMbeMZE8+i0izMAVnF3gcfsf/ZKvAkc3Oq44sJwdOUnOT49U
	 525t0cx0mwp0jrzmIMgNDsruCHqohDNI4CkOi5iWnhMYfNOtIXDrxvFL2o0IoEHPj0
	 bXCjG/NWgBWakqa9zo4bOWzPF+8JLOMMkG/ocNNJC+Nfdqjq+5EJXLcLTQKDCJPH7S
	 zbCjn/uZyBmig==
Content-Type: multipart/mixed; boundary="===============5303547049099669808=="
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <84ee85fadd7b8e4e28e21dd43427ddeb94fd415f9017864afbfbc7d15b97a73b@mail.kernel.org>
In-Reply-To: <20261207205900.4033348-4-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-4-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 03/12] net: bpf_nic: Add the netdev and the data path
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,linux-pci@vger.kernel.org,iommu@lists.linux.dev,torvalds@linux-foundation.org,gregkh@linuxfoundation.org,kuba@kernel.org,bhelgaas@google.com,robin.murphy@arm.com,saeedm@nvidia.com,leonro@nvidia.com,tariqt@nvidia.com,mbloch@nvidia.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 21:45:48 +0000 (UTC)

--===============5303547049099669808==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> net: bpf_nic: Add the netdev and the data path

TL;DR: Race between bpf_nic_set_link() and a concurrent driver-op failure may
leave the carrier on while the device is marked failed, so the link reports up
but all tx frames are dropped, for up to 30 s.

> diff --git a/drivers/net/bpf_nic/netdev.c b/drivers/net/bpf_nic/netdev.c
> --- /dev/null
> +++ b/drivers/net/bpf_nic/netdev.c

[ ... ]

> +int bpf_nic_result(struct bpf_nic *nic, const char *op, int ret)
> +{
> +	if (likely(!ret))
> +		return 0;
> +
> +	dev_err_ratelimited(&nic->pdev->dev, "%s failed: %d\n", op, ret);
> +	WRITE_ONCE(nic->failed, true);
> +	netif_carrier_off(nic->dev);
> +	return -EIO;
> +}

[ ... ]

> +__bpf_kfunc void bpf_nic_set_link(struct bpf_nic *nic, bool up, u32 speed)
> +{
> +	nic->speed = speed <= SPEED_1600000 ? speed : 0;
> +	if (up && !READ_ONCE(nic->failed) && nic->opened)
> +		netif_carrier_on(nic->dev);
> +	else
> +		netif_carrier_off(nic->dev);
> +}

Can the carrier end up on while @failed is set?

bpf_nic_set_link() runs from service() under the instance lock, but
bpf_nic_result() can run at the same time without that lock, from NAPI
poll(), from ndo_start_xmit() and from bpf_nic_tx_timeout():

    CPU0 service() -> bpf_nic_set_link(up)   CPU1 NAPI poll() fails
    READ_ONCE(nic->failed) == false
    nic->opened == true
                                             WRITE_ONCE(nic->failed, true)
                                             netif_carrier_off(dev)
    netif_carrier_on(dev)

After this, @failed is true and the carrier is on.  bpf_nic_service() stops
calling service(), bpf_nic_napi_poll() skips poll() and irq_enable(), and
bpf_nic_xmit() drops every skb without calling bpf_nic_result(), so nothing
turns the carrier off again until the restart.

In bpf_nic_work() (pci.c, fe0b6a2fc502), bpf_nic_restart() returns early
while 'since < nic->pause', and a failed device_trylock() skips the restart
entirely.  For a driver that keeps failing the pause doubles up to
BPF_NIC_MAX_PAUSE (30 s), so the link can report up while every transmitted
frame is dropped.  The tx watchdog ends this early only if a tx queue
happened to be stopped.

This conflicts with the commit message ("error from an op ... turns the
carrier off, asks for a reset") and with bpf_nic.rst ("Then the carrier goes
off").

Would it work to re-check @failed after netif_carrier_on() (with the needed
ordering) and call netif_carrier_off() again if it is now set?  No later
commit in the series changes bpf_nic_set_link() or bpf_nic_result().


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47919704757
--===============5303547049099669808==--
