Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728277;
	b=nD8+/A53uOc0VeKVxJh3ViwhAvEJqdM/gWkhX3wowT76gohPCW9u4FMmzTOiC+Zd9lOj
	 sTsIEtNyKB96C6nbTwJOGNW+cYJz5icWCwEzL3Bqpxo84YPnelRyNtoJa88zJn2OuW6oO
	 Le21iOfoAxFL+OPSUY2Sgn3hTy2rRfNdXZ0ekRtsBpG74a6A4AQd6rij4n+ORPzm8gblm
	 RMWI1Mlxro65ZuA/1v4ZQ4uG4Oew0wreWXdC8LktUzZ59dZ562FWjJNZ7Dhry0aTcRPAS
	 67T90DwLBEzrl4cVmGmTPCjy4XheWhOYX7ZraSls0pTTDn5D1/YAqshuLj+QY2yo3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728277;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=OMY58xDrumGU/vYMTeta5Bd0fXEaY6taEOMMEGbJ210=;
	b=oRXGylA1y/EDKPrNVOu/VNysAl3++HpAPblqmZqTcXPYe5U7o5B8wAPaZ0Hi3F/EsVxa
	 xlVgn7AyrMZd2uHsBrh5LYXG5u2DCEzkMuNVT2g8UNpSB2po2y0zGLfAtHq5BV7wVkNin
	 MEyBFMHnnGahoczCzCePMM2Tm0DFVnhebSq9YvV7WN9hVox+cRb9V4mOVOrQLegWROVxi
	 AWdq/fsD8X8EK412tCYT/XxyGRHuDe/QSOpXACZTkitD8ChpQsO+fwjjZ4w7wLCRMgPUB
	 7ld8SZBsoPcQByqqbp79oQzBViOvVZL6oQE/hghnpMnNcPDtvYUPoSz0t3ph5MCMKLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.im;
	spf=pass smtp.mailfrom=fastmail.im;
	dkim=pass header.d=fastmail.im header.i=@fastmail.im header.a=rsa-sha256 header.s=fm1 header.b=DYSeIuLO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="P/5e9pln";
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80F1606A32D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 11:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.im header.i=@fastmail.im header.a=rsa-sha256 header.s=fm1 header.b=DYSeIuLO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P/5e9pln
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfout.phl.internal (Postfix) with ESMTP id 6174AEC034F
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 06:11:14 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Tue, 08 Dec 2026 06:11:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.im; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796728270;
	 x=1796814670; bh=OMY58xDrumGU/vYMTeta5Bd0fXEaY6taEOMMEGbJ210=; b=
	DYSeIuLO6byBGd1JDDtuCHM4Xi9t8y4MhOxC85V88ZrAA5gQL89zWeCUjoGzJth7
	MDdoxadHdRPb02Bie0WoR3COCwBKDYsnAi38q+WDNCBuGc6QdCQLAibumfhRRc5L
	ACnpPCzE4zON6RSD6xfG7W7whpmX7xpsQXuSKG2c3gRAroVE6W7hMAK3adVJhNF0
	XXqLHh7pKu6Cbq3eoutoxNcrmfZXw12byVhzH/X46F0biz3YF9vQyVaGj/JZu6ZG
	ke/hiy0FOpiYX861WYOHaXxw7nvO6Rscm8z8+Cime78CPt+iVmG2IWxI0ECV4PBN
	5VKgANe8nwz2x/BpotHmhA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796728270; x=
	1796814670; bh=OMY58xDrumGU/vYMTeta5Bd0fXEaY6taEOMMEGbJ210=; b=P
	/5e9plndeZWGAIqIj/Ak1J/9PYkvKfLhPlLvoXO41RL5tuka4mmNDzs/ZVRRtmCq
	Lfj382p03Hr7gFomuWlrnhJLXTra++N0O+ZEz9M+FT/xhuHWmUs+tZMYlSIfdUv1
	+aTJWDYrkDXVqy7VCVHYnM+woJyLzyBuNTCHAL0W+cwtbP6JwgrREf7BhQoF3dL/
	WtrLHZCv+n5o4UVlHX1XxCkfRAIAX8HodZhsL5UufTK/iLfXUEejHS7VIBY3sIoY
	0+F5UqnKkLvelQG66GfVukqCXzC9r51JXaIWUuUKrgTn9bfQAplbS5cCO2O3hUUL
	bB+AcmgxTyq8DBlz53nsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796728270; d=fastmail.im;
	mf=PGFsaWNlLmtlcm5lbEBmYXN0bWFpbC5pbT4=;
	rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:VIKOCL72QYUDgmbajRWHkXf/eu8nlBTZOf3ZHm3QbpSH9Jb
	AyBKR1R8/jDdUMyFOhSjAkf4Aqku9VjSdXJSiZO2+c0L34a3SwIx35e1fwBVx5GT
	l/nALiraXCXQgzzVtZxl0Cb6Vhl213lFAzy3cwSBjxRjimo42+Dekc1YmnPtfvFj
	Yo7WCgVhCvxUz17c5zlRWE3OTJWHTAX2qNI/4kcZKbuvMWOKZ96nOobO3k3SZTno
	XfwhIHVTIqTesx9ow1A0rsAUktGWGRFxL2E/CWEIzb+r5z4jzpXIa24qY6vio3le
	xoCUsar7Jx3cPPb7bvwZbTk6b/1rWuth20x22GA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IbGtBzf33lqcN3pVm2k1Vo/DFapLZZg8H7Ra5Obl7oM=:mCrx328qZOc8Hq95wTBvTPh7XglMmSEBtmIWRoRVVSg=;
X-ME-Sender: <xms:yuUXa0eQ4CSU1tEWmm_Voa-Mhv5duWwJtXgTFyMnp_98a3_rULq4lA>
    <xme:yuUXaxAMQOQIIo-iCsVpXRKa9eXQrEIdOOifhRjvU0scYMh9tX6cLYOnTdWKxs9Mi
    4wyqjLvv7l4YTMuO0NxqeAprvgDJkDqkUZfKBvnWj_whV8Ykqe2F9SY>
X-ME-Proxy-Cause: dmFkZTEllLcwQpflaOfEYZPOTcbyws8YxoRUEWW1HGZsraKdVLjwVOzllsPpawFeBgtx3T
    SOHUvQfZBEWICQwMviel+4ni6cUtPw5QviqcGrOM3DpIi8zbbvvH2YBemOvyuyCQ9NsoxO
    Ca2GBi3dnuWP+qwLvlNQmIt06IFqK9Bq3vtBwFQB+rE0k5o9chGsk4Auqos74MsE2iOIUB
    UP0UJtmfHn4aiF7pUt/W02WBGujPc5VpErBsX9Hr3Yup7QsTHAwcIGa3rL5jqogCekM7dG
    w34JolDN/seOe1GhVqx7YHPacpY5cC95NoIPXTXdTVaM8br1m/4NOebSuOLrKn/2rrvGB0
    JLZ/5BIasvOAb5b2+re6HUlt67meLfZNH6sYsTpZMT8JTPc3BYinkqaIjA+quPB+yvQpwp
    pibzTmh2iW53G3ru2UEgl4leNp/i0JxLCIRhIZ+mXtB5Y7EUjlMd9tsTH8UWfK0IXRPXOV
    97kh2JSnkFjjp2xVTye4+BSB5DcHnR+Cg+NeKDbqslwZCcjJp9zdKJBOLNXz4FYzqH4WqA
    Ay9Hu0Sx4l6K8q6LdeTeuE4wEIA5VdExqR6PxgdeCEpGtwncK9T2/vOTIvfie2reymPaC2
    UFzNpzAKENXmPfjlY3eWUmq6zbjM+F1WKwAdr5weQHYQRZCOkSl+zvTIX9GA
X-ME-Proxy: <xmx:zOUXa8o7qBTNU4Ui4sHRb-nV6M7S0YtSqFtma5uQFNkgovffi8wT6Q>
    <xmx:zOUXa-mv1YRC6S2kfoLUvvE_ls6Z_VLzhGQqt3f8pKjBH8b9i9YmaQ>
    <xmx:zOUXa3XYtIau-Jgz_lbeYKyHl4jAu1g4zY7CdEi5Xi0dx2RhCWg1tA>
    <xmx:zOUXa6Qg-_mcY0IhWLBzgm0SFIaAuF7fcSk6mtZGnOY7jLcnrQC2VQ>
    <xmx:zuUXayaKsaI3aYL3CG16QHi4PgAPF3mEYx5DqTUZRPCYZ5BqaVqCWBBu>
Feedback-ID: i559e4809:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E8C2A2F8005B; Tue,  8 Dec 2026 06:11:05 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:10:44 +0200
From: "Alice Mikityanska" <alice.kernel@fastmail.im>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 dtatulea@nvidia.com, noren@nvidia.com
Cc: netdev@vger.kernel.org, linux-pci@vger.kernel.org, iommu@lists.linux.dev,
 torvalds@linux-foundation.org, gregkh@linuxfoundation.org,
 "Jakub Kicinski" <kuba@kernel.org>, bhelgaas@google.com,
 robin.murphy@arm.com, "Saeed Mahameed" <saeedm@nvidia.com>,
 leonro@nvidia.com, "Mark Bloch" <mbloch@nvidia.com>
Message-Id: <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
In-Reply-To: <20261207205900.4033348-12-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-12-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 7, 2026, at 22:58, Alexei Starovoitov wrote:
> From: Alexei Starovoitov <ast@kernel.org>
>
> Add the data path. A queue consists of:
>
>   EQ ------ interrupt, one per queue
>    |
>    +-- rx CQ <-- RQ    8 buffers of 256K, each with a spare
>    |
>    +-- tx CQ <-- SQ    frames are copied into the arena
>
> probe() allocates the memory, open() creates the objects in the card.
>
> Receive: the RQ is striding, many frames share a buffer. The IOMMU makes a
> buffer contiguous for the card. So posting one writes a single address,
> and needs no UMR. poll() reads the owner bits of up to 64 CQEs, and then
> needs only one barrier.
>
> Send: xmit() puts the headers that the card needs into the WQE. The rest
> of the frame is one segment, also with TSO. The kernel limits the frames
> in flight. The SQ has room for all of them, so it is never full.
> tx_flush() asks for one completion for the whole batch.
>
> Interrupt moderation is 8 usec for rx and 32 usec for tx. With 8 usec for
> tx, each TSO frame of a stream would cause an interrupt.
>
> If a completion reports an error that stops its queue, poll() returns an
> error, and the kernel restarts the driver. Other rx errors only drop the
> frame.
>
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>
> ---
>  drivers/net/bpf_nic/progs/mlx5.bpf.c | 764 +++++++++++++++++++++++++++
>  drivers/net/bpf_nic/progs/mlx5.h     | 217 ++++++++
>  2 files changed, 981 insertions(+)
>
> diff --git a/drivers/net/bpf_nic/progs/mlx5.bpf.c 
> b/drivers/net/bpf_nic/progs/mlx5.bpf.c
> index c1d02b29f31f..704adb608538 100644
> --- a/drivers/net/bpf_nic/progs/mlx5.bpf.c
> +++ b/drivers/net/bpf_nic/progs/mlx5.bpf.c
> @@ -931,6 +931,733 @@ static int mlx5_function_teardown(struct bpf_nic 
> *nic)
>  	return mlx5_cmd_exec(nic);
>  }
> 
> +/*
> + * The data path. Rings and buffers are in the arena. WQEs are the 
> descriptors,
> + * and CQEs are the completions:
> + *
> + *   tx:  frame --xmit()--> SQ --tx_flush(), doorbell--> card --> wire
> + *                                                         |
> + *        bpf_nic_tx_done() <--poll()-- tx CQ <--CQE-------+
> + *
> + *   rx:  wire --> card --frame--> buffer of the RQ
> + *                   |
> + *                   +--CQE--> rx CQ --poll()--> bpf_nic_rx() --> stack
> + *
> + *   irq: CQE --> CQ --event--> EQ --MSI-X--> NAPI --> poll()
> + *                ^                                      |
> + *                +--arm-- irq_enable() <--no more work--+
> + */
> +
> +/*
> + * Take the next completion, if there is one. Look for a whole batch 
> at a time,
> + * since a batch needs only one barrier.
> + */
> +static struct mlx5_cqe64 __arena *mlx5_cq_next(struct mlx5_cq __arena 
> *cq)
> +{
> +	u32 ci = cq->cons_index, size = cq->size, pi;
> +	struct mlx5_cqe64 __arena *cqes = cq->cqes;
> +
> +	if (ci == cq->prod_index) {
> +		for (pi = ci; pi - ci < MLX5_CQ_BATCH; pi++) {
> +			u8 op_own = READ_ONCE(cqes[pi & (size - 1)].op_own);
> +
> +			if ((op_own & MLX5_CQE_OWNER_MASK) != !!(pi & size))
> +				break;
> +		}
> +		if (pi == ci)
> +			return NULL;
> +		cq->prod_index = pi;
> +		/* Read the CQEs and their frames after the owner bits */
> +		bpf_nic_dma_rmb();
> +	}
> +	WRITE_ONCE(cq->cons_index, ci + 1);
> +	return &cqes[ci & (size - 1)];
> +}
> +
> +static void mlx5_cq_set_ci(struct mlx5_cq __arena *cq)
> +{
> +	cq->db->set_ci = cpu_to_be32(cq->cons_index & MLX5_CI_MASK);
> +}
> +
> +static void mlx5_cq_arm(struct bpf_nic *nic, struct mlx5_cq __arena 
> *cq)
> +{
> +	u32 sn = READ_ONCE(cq->arm_sn) & MLX5_CQ_SN_MASK;
> +	u32 ci = READ_ONCE(cq->cons_index) & MLX5_CI_MASK;
> +	u64 val = sn << MLX5_CQ_SN_SHIFT | ci;
> +
> +	cq->db->arm = cpu_to_be32(val);
> +	bpf_nic_write64(nic, mlx5_uar(MLX5_CQ_DOORBELL),
> +			cpu_to_be64(val << 32 | cq->obj.id));
> +}
> +
> +/*
> + * This can run beside the next poll(), so it only reads what poll() 
> writes. The
> + * card interrupts if it has CQEs that poll() has not seen.
> + */
> +SEC("struct_ops")
> +int BPF_PROG(mlx5_irq_enable, struct bpf_nic *nic, u32 queue)
> +{
> +	struct mlx5_channel __arena *c = &mdev->channels[queue];
> +
> +	mlx5_cq_arm(nic, &c->rx_cq);
> +	mlx5_cq_arm(nic, &c->tx_cq);
> +	return 0;
> +}
> +
> +/* A CQ sends one event each time it is armed, so the EQ cannot fill 
> up */
> +static void mlx5_poll_comp_eq(struct bpf_nic *nic,
> +			      struct mlx5_channel __arena *c)
> +{
> +	u32 ci = c->eq.cons_index;
> +	struct mlx5_eqe __arena *eqe;
> +	struct mlx5_cq __arena *cq;
> +
> +	while ((eqe = mlx5_eq_next(&c->eq))) {
> +		u32 cqn = be32_to_cpu(eqe->cqn) & MLX5_CQN_MASK;
> +
> +		cq = cqn == c->rx_cq.obj.id ? &c->rx_cq : &c->tx_cq;
> +		WRITE_ONCE(cq->arm_sn, cq->arm_sn + 1);
> +	}
> +	/*
> +	 * Arm the EQ here, not in irq_enable(). That can run beside the next
> +	 * poll(), and an old index could get to the card after a new one.
> +	 */
> +	if (c->eq.cons_index != ci)
> +		mlx5_eq_update_ci(nic, &c->eq, true);
> +}
> +
> +static u8 mlx5_cqe_opcode(struct mlx5_cqe64 __arena *cqe)
> +{
> +	return cqe->op_own >> CQE_OPCODE_SHIFT;
> +}
> +
> +static int mlx5_poll_tx_cq(struct mlx5_channel __arena *c,
> +			   struct bpf_nic_poll *poll)
> +{
> +	struct mlx5_cqe64 __arena *cqe;
> +	u32 index, frames;
> +
> +	while ((cqe = mlx5_cq_next(&c->tx_cq))) {
> +		if (mlx5_cqe_opcode(cqe) != MLX5_CQE_REQ)
> +			return -EIO;
> +
> +		index = be16_to_cpu(cqe->wqe_counter) % MLX5_SQ_SIZE;
> +		frames = c->sq.frames_at[index];
> +		bpf_nic_tx_done(poll, frames - c->frames_done);
> +		c->frames_done = frames;
> +	}
> +	mlx5_cq_set_ci(&c->tx_cq);
> +	return 0;
> +}
> +
> +/* These errors stop the RQ. After others, such as a long frame, it 
> goes on. */
> +static bool mlx5_rq_has_stopped(struct mlx5_cqe64 __arena *cqe)
> +{
> +	return mlx5_cqe_opcode(cqe) != MLX5_CQE_RESP_ERR ||
> +	       cqe->syndrome == MLX5_CQE_SYNDROME_LOCAL_QP_OP_ERR ||
> +	       cqe->syndrome == MLX5_CQE_SYNDROME_LOCAL_PROT_ERR ||
> +	       cqe->syndrome == MLX5_CQE_SYNDROME_WR_FLUSH_ERR;
> +}
> +
> +static bool mlx5_csum_ok(struct mlx5_cqe64 __arena *cqe)
> +{
> +	/* In a tunnel the bits are about the inner headers */
> +	return (cqe->hds_ip_ext & CQE_L3_OK) && (cqe->hds_ip_ext & CQE_L4_OK) 
> &&
> +	       (cqe->l4_l3_hdr_type & CQE_L4_HDR_TYPE) &&
> +	       !(cqe->tls_outer_l3_tunneled & CQE_TUNNELED);
> +}
> +
> +/* Returns the number of frames, 0 or 1 */
> +static int mlx5_handle_rx_cqe(struct mlx5_rq __arena *rq,
> +			      struct mlx5_cqe64 __arena *cqe,
> +			      struct bpf_nic_poll *poll)
> +{
> +	u32 offset = be16_to_cpu(cqe->wqe_counter) * MLX5_STRIDE_SIZE;
> +	u32 strides = be16_to_cpu(cqe->filler_consumed_strides);
> +	u32 id = be16_to_cpu(cqe->wqe_id) % MLX5_RQ_SIZE;
> +	u32 flags = 0, hash = 0;
> +
> +	rq->consumed_strides[id] += strides & CQE_CONSUMED_STRIDES;
> +
> +	if (mlx5_cqe_opcode(cqe) != MLX5_CQE_RESP_SEND) {
> +		if (mlx5_rq_has_stopped(cqe))
> +			return -EIO;
> +		flags = BPF_NIC_RX_ERROR;
> +	} else if (strides & CQE_FILLER) {
> +		/* No frame: the next one did not fit into this buffer */
> +		return 0;
> +	}
> +
> +	if (cqe->rss_hash_type & (CQE_RSS_HTYPE_IP | CQE_RSS_HTYPE_L4))
> +		hash = be32_to_cpu(cqe->rss_hash_result);
> +	if (cqe->rss_hash_type & CQE_RSS_HTYPE_L4)
> +		flags |= BPF_NIC_RX_HASH_L4;
> +	if (mlx5_csum_ok(cqe))
> +		flags |= BPF_NIC_RX_CSUM_OK;
> +
> +	rx_buf_pass(&rq->bufs[id], poll, offset, be16_to_cpu(cqe->byte_cnt),
> +		    hash, flags);
> +	return 1;
> +}
> +
> +/* The RQ is a linked list, so one WQE stays with the driver as its 
> end */
> +static void mlx5_post_rx_wqes(struct mlx5_rq __arena *rq)
> +{
> +	rq->db->rcv = cpu_to_be32((u16)(rq->tail + MLX5_RQ_SIZE - 1));
> +}
> +
> +static void mlx5_refill_rq(struct mlx5_rq __arena *rq)
> +{
> +	u32 tail = rq->tail;
> +
> +	while (rq->consumed_strides[tail % MLX5_RQ_SIZE] >= MLX5_NUM_STRIDES) 
> {
> +		u32 id = tail++ % MLX5_RQ_SIZE;
> +		u64 addr = dma_addr(rx_buf_post(&rq->bufs[id]));
> +
> +		rq->wqes[id].data.addr = cpu_to_be64(addr);
> +		rq->consumed_strides[id] = 0;
> +	}
> +	if (tail == rq->tail)
> +		return;
> +
> +	rq->tail = tail;
> +	bpf_nic_dma_rmb();	/* be done with a buffer before it goes back */
> +	bpf_nic_dma_wmb();	/* write the WQEs and free the CQEs first */
> +	mlx5_post_rx_wqes(rq);
> +}
> +
> +static int mlx5_poll_rx_cq(struct mlx5_channel __arena *c,
> +			   struct bpf_nic_poll *poll)
> +{
> +	struct mlx5_cqe64 __arena *cqe;
> +	u32 frames = 0;
> +	int ret;
> +
> +	while (frames < poll->budget && (cqe = mlx5_cq_next(&c->rx_cq))) {
> +		ret = mlx5_handle_rx_cqe(&c->rq, cqe, poll);
> +		if (ret < 0)
> +			return ret;
> +		frames += ret;
> +	}
> +	mlx5_cq_set_ci(&c->rx_cq);
> +	mlx5_refill_rq(&c->rq);
> +	return 0;
> +}
> +
> +SEC("struct_ops")
> +int BPF_PROG(mlx5_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)
> +{
> +	struct mlx5_channel __arena *c = &mdev->channels[poll->queue];
> +	int err;
> +
> +	mlx5_poll_comp_eq(nic, c);
> +	err = mlx5_poll_tx_cq(c, poll);
> +	if (err)
> +		return err;
> +	return mlx5_poll_rx_cq(c, poll);
> +}
> +
> +static void mlx5_set_data_seg(struct mlx5_wqe_data_seg __arena *dseg,
> +			      void __arena *data, u32 len)
> +{
> +	dseg->byte_count = cpu_to_be32(len);
> +	dseg->lkey = cpu_to_be32(mdev->mkey.id << MLX5_MKEY_INDEX_SHIFT);
> +	dseg->addr = cpu_to_be64(dma_addr(data));
> +}
> +
> +/* Add a WQE of @ds_cnt segments, and fill in its control segment */
> +static struct mlx5_tx_wqe __arena *mlx5_sq_push(struct mlx5_sq __arena 
> *sq,
> +						u8 opcode, u32 ds_cnt)
> +{
> +	struct mlx5_tx_wqe __arena *wqe = &sq->wqes[sq->pc % MLX5_SQ_SIZE];
> +	u32 index = (u16)sq->pc << MLX5_WQE_CTRL_WQE_INDEX_SHIFT;
> +	u32 qpn = sq->obj.id << MLX5_WQE_CTRL_QPN_SHIFT;
> +
> +	wqe->ctrl.opmod_idx_opcode = cpu_to_be32(index | opcode);
> +	wqe->ctrl.qpn_ds = cpu_to_be32(qpn | ds_cnt);
> +	wqe->ctrl.fm_ce_se = 0;
> +	wqe->ctrl.general_id = 0;
> +	sq->pc += DIV_ROUND_UP(ds_cnt, MLX5_SEND_WQEBB_NUM_DS);
> +	return wqe;
> +}
> +
> +static void mlx5_set_eth_seg(struct mlx5_wqe_eth_seg __arena *eseg,
> +			     struct bpf_nic_tx *tx, u8 __arena *data, u32 ihs)
> +{
> +	u8 csum = MLX5_ETH_WQE_L3_CSUM | MLX5_ETH_WQE_L4_CSUM;
> +	u8 __arena *hdr = eseg->inline_hdr;
> +
> +	eseg->swp_offsets = 0;
> +	eseg->cs_flags = tx->l4_offset ? csum : 0;
> +	eseg->swp_flags = 0;
> +	eseg->mss = cpu_to_be16(tx->mss);
> +	eseg->flow_table_metadata = 0;
> +	eseg->inline_hdr_sz = cpu_to_be16(ihs);
> +	eseg->inline_hdr[0] = 0;
> +	eseg->inline_hdr[1] = 0;
> +
> +	for (u32 i = 0; i < ihs; i++)
> +		hdr[i] = data[i];
> +}
> +
> +SEC("struct_ops")
> +int BPF_PROG(mlx5_xmit, struct bpf_nic *nic, struct bpf_nic_tx *tx)
> +{
> +	struct mlx5_sq __arena *sq = &mdev->channels[tx->queue].sq;
> +	u8 opcode = tx->mss ? MLX5_OPCODE_LSO : MLX5_OPCODE_SEND;
> +	u32 len = tx->len, ihs, ds_cnt_inl, ds_cnt, room;
> +	struct mlx5_tx_wqe __arena *wqe;
> +	u8 __arena *data;
> +
> +	/*
> +	 * The SQ is never full. It has room for all frames that can be in
> +	 * flight, and for the NOPs below, which take less than one WQE.
> +	 */
> +	BUILD_BUG_ON((BPF_NIC_TX_FRAMES + 1) * MLX5_MAX_WQEBBS > 
> MLX5_SQ_SIZE);
> +
> +	data = tx_buf_copy(&sq->buf, tx);
> +	if (!data)
> +		return -EFAULT;
> +
> +	/*
> +	 * The WQE has the headers that the card needs. The card fetches the
> +	 * rest of the frame from the copy:
> +	 *
> +	 *   | ctrl | eth | headers (ihs bytes) | address of the rest |
> +	 */
> +	ihs = tx->hdr_len ?: min(len, mdev->min_inline);
> +	ds_cnt_inl = DIV_ROUND_UP(MLX5_INLINE_OFFSET + ihs, MLX5_SEND_WQE_DS);
> +	ds_cnt = ds_cnt_inl + (len > ihs);
> +
> +	/* A WQE does not wrap around the end of the ring */
> +	room = MLX5_SQ_SIZE - sq->pc % MLX5_SQ_SIZE;
> +	if (room * MLX5_SEND_WQEBB_NUM_DS < ds_cnt) {
> +		while (room--)
> +			mlx5_sq_push(sq, MLX5_OPCODE_NOP, 1);
> +	}
> +
> +	wqe = mlx5_sq_push(sq, opcode, ds_cnt);
> +	mlx5_set_eth_seg(&wqe->eth, tx, data, ihs);
> +	if (len > ihs) {
> +		struct mlx5_wqe_data_seg __arena *segs = (void __arena *)wqe;
> +
> +		mlx5_set_data_seg(&segs[ds_cnt_inl], data + ihs, len - ihs);
> +	}
> +	sq->last = wqe;
> +	sq->frames_sent++;
> +	return 0;
> +}
> +
> +SEC("struct_ops")
> +int BPF_PROG(mlx5_tx_flush, struct bpf_nic *nic, u32 queue)
> +{
> +	struct mlx5_sq __arena *sq = &mdev->channels[queue].sq;
> +	struct mlx5_tx_wqe __arena *wqe = sq->last;
> +
> +	if (!wqe)
> +		return 0;
> +	sq->last = NULL;
> +
> +	/* One CQE completes the whole batch */
> +	sq->frames_at[wqe - sq->wqes] = sq->frames_sent;
> +	wqe->ctrl.fm_ce_se = cpu_to_be32(MLX5_WQE_CTRL_CQ_UPDATE);
> +
> +	bpf_nic_dma_wmb();	/* write the WQEs before the doorbell record */
> +	sq->db->snd = cpu_to_be32((u16)sq->pc);
> +
> +	/* Ring the doorbell with the first 8 bytes of the last WQE */
> +	bpf_nic_write64(nic, mlx5_uar(MLX5_BF_OFFSET), *(u64 __arena *)wqe);
> +	return 0;
> +}
> +
> +/*
> + * Queues. A channel has these rings, and each arrow is a report of 
> the card:
> + *
> + *   SQ --CQE--> tx CQ --+
> + *                       +--event--> EQ --> MSI-X vector of the queue
> + *   RQ --CQE--> rx CQ --+
> + *
> + * A ring is created after the one that it reports to.
> + */
> +
> +/* WQEs need a memory key. One is enough, since the IOMMU limits the 
> DMA. */
> +static int mlx5_create_mkey(struct bpf_nic *nic)
> +{
> +	void __arena *in, *mkc;
> +
> +	in = mlx5_cmd_init(MLX5_CMD_OP_CREATE_MKEY,
> +			   MLX5_ST_SZ_BYTES(create_mkey_in));
> +	mkc = MLX5_ADDR_OF(create_mkey_in, in, memory_key_mkey_entry);
> +	MLX5_SET(mkc, mkc, access_mode_1_0, MLX5_MKC_ACCESS_MODE_PA);
> +	MLX5_SET(mkc, mkc, lw, 1);
> +	MLX5_SET(mkc, mkc, lr, 1);
> +	MLX5_SET(mkc, mkc, relaxed_ordering_read,
> +		 MLX5_CAP_GEN(mdev, relaxed_ordering_read));
> +	MLX5_SET(mkc, mkc, relaxed_ordering_write,
> +		 MLX5_CAP_GEN(mdev, relaxed_ordering_write));
> +	MLX5_SET(mkc, mkc, pd, mdev->pd.id);
> +	MLX5_SET_TO_ONES(mkc, mkc, qpn);
> +	MLX5_SET(mkc, mkc, length64, 1);
> +	return mlx5_create_obj(nic, &mdev->mkey, MLX5_CMD_OP_DESTROY_MKEY);
> +}
> +
> +/* What all queues share */
> +static int mlx5_create_resources(struct bpf_nic *nic)
> +{
> +	void __arena *in;
> +	int err;
> +
> +	err = mlx5_alloc_obj(nic, &mdev->pd, MLX5_CMD_OP_ALLOC_PD,
> +			     MLX5_CMD_OP_DEALLOC_PD);
> +	if (err)
> +		return err;
> +	err = mlx5_alloc_obj(nic, &mdev->td, 
> MLX5_CMD_OP_ALLOC_TRANSPORT_DOMAIN,
> +			     MLX5_CMD_OP_DEALLOC_TRANSPORT_DOMAIN);
> +	if (err)
> +		return err;
> +	err = mlx5_create_mkey(nic);
> +	if (err)
> +		return err;
> +
> +	in = mlx5_cmd_init(MLX5_CMD_OP_CREATE_TIS,
> +			   MLX5_ST_SZ_BYTES(create_tis_in));
> +	MLX5_SET(create_tis_in, in, ctx.transport_domain, mdev->td.id);
> +	err = mlx5_create_obj(nic, &mdev->tis, MLX5_CMD_OP_DESTROY_TIS);
> +	if (err)
> +		return err;
> +
> +	return mlx5_alloc_obj(nic, &mdev->q_counter,
> +			      MLX5_CMD_OP_ALLOC_Q_COUNTER,
> +			      MLX5_CMD_OP_DEALLOC_Q_COUNTER);
> +}
> +
> +/* Set how much of each frame the card needs to find in the WQE */
> +static void mlx5_set_min_inline(void __arena *vport_ctx)
> +{
> +	u32 cap = MLX5_CAP_ETH(mdev, wqe_inline_mode);
> +	u32 mode = MLX5_INLINE_MODE_NONE;
> +
> +	if (cap == MLX5_CAP_INLINE_MODE_L2)
> +		mode = MLX5_INLINE_MODE_L2;
> +	else if (cap == MLX5_CAP_INLINE_MODE_VPORT_CONTEXT)
> +		mode = MLX5_GET(nic_vport_context, vport_ctx,
> +				min_wqe_inline_mode);
> +
> +	/* The card may take the priority from DSCP in the IP header */
> +	if (mode == MLX5_INLINE_MODE_L2 && MLX5_CAP_GEN(mdev, qcam_reg))
> +		mode = MLX5_INLINE_MODE_IP;
> +
> +	mdev->inline_mode = mode;
> +	if (mode == MLX5_INLINE_MODE_L2)
> +		mdev->min_inline = MLX5_INLINE_L2_SIZE;
> +	else if (mode != MLX5_INLINE_MODE_NONE)
> +		mdev->min_inline = MLX5_INLINE_L4_SIZE;
> +}
> +
> +static int mlx5_query_vport(struct bpf_nic *nic)
> +{
> +	u32 outlen = MLX5_ST_SZ_BYTES(query_nic_vport_context_out);
> +	void __arena *ctx, *out = &mdev->cmd.out;
> +	int err;
> +
> +	mlx5_cmd_init(MLX5_CMD_OP_QUERY_NIC_VPORT_CONTEXT,
> +		      MLX5_ST_SZ_BYTES(query_nic_vport_context_in));
> +	err = mlx5_cmd_query(nic, outlen);
> +	if (err)
> +		return err;
> +
> +	ctx = MLX5_ADDR_OF(query_nic_vport_context_out, out, 
> nic_vport_context);
> +	mlx5_set_min_inline(ctx);
> +	return 0;
> +}
> +
> +static int mlx5_alloc_cq(struct bpf_nic *nic, struct mlx5_cq __arena 
> *cq,
> +			 struct mlx5_cq_db __arena *db, u32 size)
> +{
> +	cq->db = db;
> +	cq->size = size;
> +	cq->cqes = dma_alloc(nic, size * sizeof(*cq->cqes));
> +	return cq->cqes ? 0 : -ENOMEM;
> +}
> +
> +static int mlx5_alloc_channel(struct bpf_nic *nic,
> +			      struct mlx5_channel __arena *c)
> +{
> +	struct mlx5_db __arena *db;
> +	int err;
> +
> +	db = dma_alloc(nic, sizeof(*db));
> +	c->rq.wqes = dma_alloc(nic, MLX5_RQ_SIZE * sizeof(*c->rq.wqes));
> +	c->sq.wqes = dma_alloc(nic, MLX5_SQ_SIZE * sizeof(*c->sq.wqes));
> +	c->sq.buf.mem = dma_alloc(nic, TX_BUF_SIZE);
> +	if (!db || !c->rq.wqes || !c->sq.wqes || !c->sq.buf.mem ||
> +	    rx_bufs_alloc(nic, c->rq.bufs, MLX5_RQ_SIZE, MLX5_RX_BUF_SIZE))
> +		return -ENOMEM;
> +	c->rq.db = &db->rq;
> +	c->sq.db = &db->sq;
> +
> +	err = mlx5_alloc_cq(nic, &c->rx_cq, &db->rx_cq, MLX5_RX_CQ_SIZE);
> +	if (err)
> +		return err;
> +	err = mlx5_alloc_cq(nic, &c->tx_cq, &db->tx_cq, MLX5_TX_CQ_SIZE);
> +	if (err)
> +		return err;
> +	return mlx5_alloc_eq(nic, &c->eq);
> +}
> +
> +/* The heap frees nothing, so probe() allocates rings, and open() 
> reuses them */
> +static int mlx5_alloc_channels(struct bpf_nic *nic, u32 nr)
> +{
> +	u32 eqs = MLX5_CAP_GEN(mdev, max_num_eqs) ?:
> +		  BIT(MLX5_CAP_GEN(mdev, log_max_eq));
> +	int err;
> +
> +	nr = min(nr, eqs - MLX5_NUM_ASYNC_EQS);
> +	nr = min(nr, BIT(MLX5_CAP_GEN(mdev, log_max_rq)));
> +	nr = min(nr, BIT(MLX5_CAP_GEN(mdev, log_max_sq)));
> +	mdev->num_channels = nr;
> +
> +	for (u32 i = 0; i < nr; i++) {
> +		err = mlx5_alloc_channel(nic, &mdev->channels[i]);
> +		if (err)
> +			return err;
> +	}
> +	return 0;
> +}
> +
> +static int mlx5_set_cq_moderation(struct bpf_nic *nic, u32 cqn, u32 
> period)
> +{
> +	void __arena *in, *cqc, *select;
> +
> +	if (!MLX5_CAP_GEN(mdev, cq_moderation))
> +		return 0;
> +
> +	in = mlx5_cmd_init(MLX5_CMD_OP_MODIFY_CQ,
> +			   MLX5_ST_SZ_BYTES(modify_cq_in));
> +	MLX5_SET(modify_cq_in, in, cqn, cqn);
> +	select = MLX5_ADDR_OF(modify_cq_in, in,
> +			      modify_field_select_resize_field_select);
> +	MLX5_SET(modify_field_select, select, modify_field_select,
> +		 MLX5_CQ_MODIFY_PERIOD | MLX5_CQ_MODIFY_COUNT);
> +	cqc = MLX5_ADDR_OF(modify_cq_in, in, cq_context);
> +	MLX5_SET(cqc, cqc, cq_period, period);
> +	MLX5_SET(cqc, cqc, cq_max_count, MLX5_CQ_MODERATION_PKTS);
> +	return mlx5_cmd_exec(nic);
> +}
> +
> +static int mlx5_open_cq(struct bpf_nic *nic, struct mlx5_cq __arena 
> *cq, u8 eqn,
> +			u32 period_mode, u32 period)
> +{
> +	u8 op_own = MLX5_CQE_INVALID << CQE_OPCODE_SHIFT | 
> MLX5_CQE_OWNER_MASK;
> +	u32 i, size = cq->size;
> +	void __arena *in, *cqc;
> +	int err;
> +
> +	cq->cons_index = 0;
> +	cq->prod_index = 0;
> +	cq->arm_sn = 0;
> +	cq->db->set_ci = 0;
> +	cq->db->arm = cpu_to_be32(MLX5_CQ_INIT_CMD_SN);
> +
> +	bpf_for(i, 0, size) {	/* see arena_memset() */
> +		cq->cqes[i].validity_iteration_count = 0xff;
> +		cq->cqes[i].op_own = op_own;
> +	}
> +
> +	in = mlx5_cmd_init(MLX5_CMD_OP_CREATE_CQ,
> +			   MLX5_ST_SZ_BYTES(create_cq_in));
> +	cqc = MLX5_ADDR_OF(create_cq_in, in, cq_context);
> +	MLX5_SET(cqc, cqc, cq_period_mode, period_mode);
> +	MLX5_SET(cqc, cqc, log_cq_size, __builtin_ctz(size));
> +	MLX5_SET(cqc, cqc, uar_page, mdev->uar.id);
> +	MLX5_SET(cqc, cqc, c_eqn_or_apu_element, eqn);
> +	MLX5_SET64(cqc, cqc, dbr_addr, dma_addr(cq->db));
> +	mlx5_cmd_put_pas(cq->cqes, size * sizeof(*cq->cqes));
> +	err = mlx5_create_obj(nic, &cq->obj, MLX5_CMD_OP_DESTROY_CQ);
> +	if (err)
> +		return err;
> +	return mlx5_set_cq_moderation(nic, cq->obj.id, period);
> +}
> +
> +/* The WQ is the last field of its command. The list of pages follows 
> it. */
> +static void mlx5_set_wq(void __arena *wq, void __arena *wqes,
> +			struct mlx5_wq_db __arena *db, u32 log_size,
> +			u32 log_stride)
> +{
> +	MLX5_SET(wq, wq, pd, mdev->pd.id);
> +	MLX5_SET(wq, wq, log_wq_sz, log_size);
> +	MLX5_SET(wq, wq, log_wq_stride, log_stride);
> +	MLX5_SET64(wq, wq, dbr_addr, dma_addr(db));
> +	mlx5_cmd_put_pas(wqes, BIT(log_size + log_stride));
> +}
> +
> +/* Timestamps are not used, but the format must be one that the card 
> has */
> +static u32 mlx5_ts_format(u32 cap)
> +{
> +	if (cap == MLX5_TIMESTAMP_FORMAT_CAP_FREE_RUNNING)
> +		return MLX5_TIMESTAMP_FORMAT_FREE_RUNNING;
> +	return MLX5_TIMESTAMP_FORMAT_REAL_TIME;
> +}
> +
> +static int mlx5_open_sq(struct bpf_nic *nic, struct mlx5_sq __arena 
> *sq,
> +			u32 cqn)
> +{
> +	u32 inline_cap = MLX5_CAP_ETH(mdev, wqe_inline_mode);
> +	void __arena *in, *sqc, *wq;
> +	int err;
> +
> +	sq->last = NULL;
> +	sq->pc = 0;
> +	sq->frames_sent = 0;
> +	sq->db->snd = 0;
> +
> +	in = mlx5_cmd_init(MLX5_CMD_OP_CREATE_SQ,
> +			   MLX5_ST_SZ_BYTES(create_sq_in));
> +	sqc = MLX5_ADDR_OF(create_sq_in, in, ctx);
> +	MLX5_SET(sqc, sqc, cqn, cqn);
> +	MLX5_SET(sqc, sqc, tis_lst_sz, 1);
> +	MLX5_SET(sqc, sqc, tis_num_0, mdev->tis.id);
> +	MLX5_SET(sqc, sqc, flush_in_error_en, 1);
> +	MLX5_SET(sqc, sqc, ts_format,
> +		 mlx5_ts_format(MLX5_CAP_GEN(mdev, sq_ts_format)));
> +	if (inline_cap == MLX5_CAP_INLINE_MODE_VPORT_CONTEXT)
> +		MLX5_SET(sqc, sqc, min_wqe_inline_mode, mdev->inline_mode);
> +
> +	wq = MLX5_ADDR_OF(sqc, sqc, wq);
> +	MLX5_SET(wq, wq, wq_type, MLX5_WQ_TYPE_CYCLIC);
> +	MLX5_SET(wq, wq, uar_page, mdev->uar.id);
> +	mlx5_set_wq(wq, sq->wqes, sq->db, MLX5_LOG_SQ_SIZE,
> +		    MLX5_LOG_SEND_WQE_BB);
> +	err = mlx5_create_obj(nic, &sq->obj, MLX5_CMD_OP_DESTROY_SQ);
> +	if (err)
> +		return err;
> +
> +	in = mlx5_cmd_init(MLX5_CMD_OP_MODIFY_SQ,
> +			   MLX5_ST_SZ_BYTES(modify_sq_in));
> +	MLX5_SET(modify_sq_in, in, sqn, sq->obj.id);
> +	MLX5_SET(modify_sq_in, in, sq_state, MLX5_SQC_STATE_RST);
> +	MLX5_SET(modify_sq_in, in, ctx.state, MLX5_SQC_STATE_RDY);
> +	return mlx5_cmd_exec(nic);
> +}
> +
> +static void mlx5_init_rq(struct mlx5_rq __arena *rq)
> +{
> +	rq->tail = 0;
> +	rq->db->rcv = 0;
> +	for (u32 i = 0; i < MLX5_RQ_SIZE; i++) {
> +		struct mlx5_rx_wqe __arena *wqe = &rq->wqes[i];
> +
> +		wqe->next_wqe_index = cpu_to_be16((i + 1) % MLX5_RQ_SIZE);
> +		mlx5_set_data_seg(&wqe->data, rx_buf_post(&rq->bufs[i]),
> +				  MLX5_RX_BUF_SIZE);
> +		rq->consumed_strides[i] = 0;
> +	}
> +}
> +
> +static int mlx5_open_rq(struct bpf_nic *nic, struct mlx5_rq __arena 
> *rq,
> +			u32 cqn)
> +{
> +	void __arena *in, *rqc, *wq;
> +	int err;
> +
> +	mlx5_init_rq(rq);
> +
> +	in = mlx5_cmd_init(MLX5_CMD_OP_CREATE_RQ,
> +			   MLX5_ST_SZ_BYTES(create_rq_in));
> +	rqc = MLX5_ADDR_OF(create_rq_in, in, ctx);
> +	MLX5_SET(rqc, rqc, cqn, cqn);
> +	MLX5_SET(rqc, rqc, vsd, 1);	/* VLAN tags stay in the frame */
> +	MLX5_SET(rqc, rqc, counter_set_id, mdev->q_counter.id);
> +	MLX5_SET(rqc, rqc, ts_format,
> +		 mlx5_ts_format(MLX5_CAP_GEN(mdev, rq_ts_format)));
> +
> +	wq = MLX5_ADDR_OF(rqc, rqc, wq);
> +	MLX5_SET(wq, wq, wq_type, MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ);
> +	MLX5_SET(wq, wq, end_padding_mode, MLX5_WQ_END_PAD_MODE_ALIGN);
> +	MLX5_SET(wq, wq, log_wqe_num_of_strides,
> +		 MLX5_LOG_NUM_STRIDES - MLX5_MPWQE_LOG_NUM_STRIDES_BASE);
> +	MLX5_SET(wq, wq, log_wqe_stride_size,
> +		 MLX5_LOG_STRIDE_SIZE - MLX5_MPWQE_LOG_STRIDE_SZ_BASE);
> +	mlx5_set_wq(wq, rq->wqes, rq->db, MLX5_LOG_RQ_SIZE,
> +		    MLX5_LOG_RX_WQE_SIZE);
> +	err = mlx5_create_obj(nic, &rq->obj, MLX5_CMD_OP_DESTROY_RQ);
> +	if (err)
> +		return err;
> +
> +	in = mlx5_cmd_init(MLX5_CMD_OP_MODIFY_RQ,
> +			   MLX5_ST_SZ_BYTES(modify_rq_in));
> +	MLX5_SET(modify_rq_in, in, rqn, rq->obj.id);
> +	MLX5_SET(modify_rq_in, in, rq_state, MLX5_RQC_STATE_RST);
> +	MLX5_SET(modify_rq_in, in, ctx.state, MLX5_RQC_STATE_RDY);
> +	err = mlx5_cmd_exec(nic);
> +	if (err)
> +		return err;
> +
> +	mlx5_post_rx_wqes(rq);
> +	return 0;
> +}
> +
> +static int mlx5_open_channel(struct bpf_nic *nic,
> +			     struct mlx5_channel __arena *c)
> +{
> +	u32 mode = MLX5_CQ_PERIOD_MODE_START_FROM_EQE;
> +	int err;
> +
> +	c->frames_done = 0;
> +	mlx5_eq_update_ci(nic, &c->eq, true);
> +	err = mlx5_open_cq(nic, &c->tx_cq, c->eq.obj.id, mode,
> +			   MLX5_TX_CQ_MODERATION_USEC);
> +	if (err)
> +		return err;
> +
> +	if (MLX5_CAP_GEN(mdev, cq_period_start_from_cqe))
> +		mode = MLX5_CQ_PERIOD_MODE_START_FROM_CQE;
> +	err = mlx5_open_cq(nic, &c->rx_cq, c->eq.obj.id, mode,
> +			   MLX5_RX_CQ_MODERATION_USEC);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_open_sq(nic, &c->sq, c->tx_cq.obj.id);
> +	if (err)
> +		return err;
> +	return mlx5_open_rq(nic, &c->rq, c->rx_cq.obj.id);
> +}
> +
> +static int mlx5_open_channels(struct bpf_nic *nic)
> +{
> +	u32 nr = mdev->num_channels;
> +	int err;
> +
> +	for (u32 i = 0; i < nr; i++) {
> +		err = mlx5_create_eq(nic, &mdev->channels[i].eq, i + 1, 0);
> +		if (err)
> +			return err;
> +	}
> +	for (u32 i = 0; i < nr; i++) {
> +		err = mlx5_open_channel(nic, &mdev->channels[i]);
> +		if (err)
> +			return err;
> +	}
> +	return 0;
> +}

I see that the error handling in this implementation is different from
the mainline driver: instead of tearing down partially open resources
and reverting the "open channels transaction" to the previous set of
channels, this driver just bails out (and then the BPF-NIC
infrastructure resets the NIC?). That's an interesting idea, so...

Ccing more Mellanox folks to open a discussion of pros and cons of each
approach (maybe the simpler one is worth adopting in the classic driver
to reduce the bug surface? maybe the simpler one becomes not viable when
there are more features in the BPF driver?).

When a configuration change attempt fails in the classic driver, most of
the times it just stays in its old state, up and running, without
traffic disruption (the new set of channels attempted to be created,
failed, and torn down without affecting the active set of channels).
Rarely, when a preactivate callback is passed to
mlx5e_safe_switch_params (this is the only way for
mlx5e_switch_priv_channels to fail), the existing queues might also be
briefly stopped and flushed (mlx5e_deactivate_priv_channels), though
with the guarantee that the traffic will resume. How would it work with
this simplified init sequence? Does, for example, the admin's attempt to
change MTU to an unsupported value cause a full driver reset?

Would the heavier implementation of the classic driver survive within
the BPF complexity limits? How many features (hardware offloads,
different RQ modes, XDP, etc.) from the classic driver can be added to
the BPF driver before it stops passing the verifier?

> +
> +/* Count the frames that were dropped because an RQ had no room */
> +static void mlx5_update_missed(struct bpf_nic *nic)
> +{
> +	void __arena *in;
> +	u32 count;
> +
> +	in = mlx5_cmd_init(MLX5_CMD_OP_QUERY_Q_COUNTER,
> +			   MLX5_ST_SZ_BYTES(query_q_counter_in));
> +	MLX5_SET(query_q_counter_in, in, counter_set_id, mdev->q_counter.id);
> +	if (mlx5_cmd_query(nic, MLX5_ST_SZ_BYTES(query_q_counter_out)))
> +		return;
> +
> +	count = MLX5_GET(query_q_counter_out, &mdev->cmd.out, out_of_buffer);
> +	bpf_nic_rx_missed(nic, count - mdev->out_of_buffer);
> +	mdev->out_of_buffer = count;
> +}
> +
>  /* The ops that sleep */
> 
>  /* The cards of this driver, for probe() and for the loader */
> @@ -977,6 +1704,18 @@ int BPF_PROG(mlx5_probe, struct bpf_nic *nic, 
> const struct bpf_nic_hw *hw)
>  	if (err)
>  		return err;
> 
> +	err = mlx5_create_resources(nic);
> +	if (err)
> +		return err;
> +	mdev->last_probe_obj = mdev->last_obj;
> +
> +	err = mlx5_query_vport(nic);
> +	if (err)
> +		return err;
> +	err = mlx5_alloc_channels(nic, hw->max_queues);
> +	if (err)
> +		return err;
> +
>  	return 0;
>  }
> 
> @@ -990,6 +1729,24 @@ int BPF_PROG(mlx5_remove, struct bpf_nic *nic)
>  	return mlx5_function_teardown(nic);
>  }
> 
> +SEC("struct_ops.s")
> +int BPF_PROG(mlx5_open, struct bpf_nic *nic)
> +{
> +	int err;
> +
> +	err = mlx5_open_channels(nic);
> +	if (err)
> +		return err;
> +
> +	return 0;
> +}
> +
> +SEC("struct_ops.s")
> +int BPF_PROG(mlx5_close, struct bpf_nic *nic)
> +{
> +	return mlx5_destroy_objs(nic, mdev->last_probe_obj);
> +}
> +
>  SEC("struct_ops.s")
>  int BPF_PROG(mlx5_service, struct bpf_nic *nic)
>  {
> @@ -1003,6 +1760,7 @@ int BPF_PROG(mlx5_service, struct bpf_nic *nic)
>  			mdev->lost = true;
>  		/* Note the last heartbeat. Only a slow command checks it. */
>  		mlx5_poll_heartbeat(nic);
> +		mlx5_update_missed(nic);
>  	}
> 
>  	if (mdev->lost)
> @@ -1014,5 +1772,11 @@ SEC(".struct_ops.link")
>  struct bpf_nic_ops driver = {
>  	.probe		= (void *)mlx5_probe,
>  	.remove		= (void *)mlx5_remove,
> +	.open		= (void *)mlx5_open,
> +	.close		= (void *)mlx5_close,
>  	.service	= (void *)mlx5_service,
> +	.xmit		= (void *)mlx5_xmit,
> +	.tx_flush	= (void *)mlx5_tx_flush,
> +	.poll		= (void *)mlx5_poll,
> +	.irq_enable	= (void *)mlx5_irq_enable,
>  };
> diff --git a/drivers/net/bpf_nic/progs/mlx5.h b/drivers/net/bpf_nic/progs/mlx5.h
> index 3a0848fdcdbb..92d8f3291b4d 100644
> --- a/drivers/net/bpf_nic/progs/mlx5.h
> +++ b/drivers/net/bpf_nic/progs/mlx5.h
> @@ -29,6 +29,12 @@
> 
>  #define USEC_PER_MSEC		1000
>  #define NSEC_PER_MSEC		1000000ULL
> +#define VLAN_HLEN		4
> +
> +/* linux-next renames these fields. Use the new names once that is merged. */
> +#define pci_relaxed_ordered_read	relaxed_ordering_read
> +#define order_write_after_write		relaxed_ordering_write
> +#define mkc_order_write_after_write_ro	relaxed_ordering_write
> 
>  #include "linux/mlx5/mlx5_ifc.h"
>  #include "linux/mlx5/mlx5_ifc_macros.h"
> @@ -72,8 +78,10 @@
>  #define MLX5_ISEG_HEALTH_COUNTER	0x1010
> 
>  /* Registers in a UAR, which is a page of BAR 0 */
> +#define MLX5_CQ_DOORBELL		0x020
>  #define MLX5_EQ_DOORBELL_ARM		0x040
>  #define MLX5_EQ_DOORBELL		0x048
> +#define MLX5_BF_OFFSET			0x800
>  #define MLX5_CI_MASK			0xffffff
>  #define MLX5_EQN_SHIFT			24
> 
> @@ -151,6 +159,7 @@ struct mlx5_cmd_prot_block {
>  #define MLX5_LOG_EQ_SIZE		8
>  #define MLX5_EQ_SIZE			BIT(MLX5_LOG_EQ_SIZE)
>  #define MLX5_EQ_POLLING_BUDGET		64
> +#define MLX5_NUM_ASYNC_EQS		2
>  #define MLX5_EQE_OWNER_INIT_VAL		1
>  #define EC_FUNCTION_MASK		BIT(31)
> 
> @@ -166,6 +175,158 @@ struct mlx5_eqe {
>  	u8	owner;
>  };
> 
> +/* Completion queues */
> +#define MLX5_RX_CQ_MODERATION_USEC	8	/* short, for low latency */
> +#define MLX5_TX_CQ_MODERATION_USEC	32
> +#define MLX5_CQ_MODERATION_PKTS		128
> +#define MLX5_CQ_MODIFY_PERIOD		BIT(0)
> +#define MLX5_CQ_MODIFY_COUNT		BIT(1)
> +#define MLX5_CQN_MASK			0xffffff
> +#define MLX5_CQ_SN_SHIFT		28
> +#define MLX5_CQ_SN_MASK			3
> +#define MLX5_CQ_INIT_CMD_SN		(2 << MLX5_CQ_SN_SHIFT)
> +
> +#define CQE_TUNNELED			BIT(0)
> +#define CQE_RSS_HTYPE_IP		0x0c
> +#define CQE_RSS_HTYPE_L4		0xc0
> +#define CQE_L3_OK			BIT(1)
> +#define CQE_L4_OK			BIT(2)
> +#define CQE_L4_HDR_TYPE			0x70
> +#define CQE_FILLER			0x8000
> +#define CQE_CONSUMED_STRIDES		0x7fff
> +#define CQE_OPCODE_SHIFT		4
> +#define MLX5_CQE_OWNER_MASK		1
> +
> +#define MLX5_CQE_SYNDROME_LOCAL_QP_OP_ERR	2
> +#define MLX5_CQE_SYNDROME_LOCAL_PROT_ERR	4
> +#define MLX5_CQE_SYNDROME_WR_FLUSH_ERR		5
> +
> +struct mlx5_cqe64 {
> +	u8	tls_outer_l3_tunneled;
> +	u8	rsvd0;
> +	__be16	wqe_id;
> +	u8	rsvd1[8];
> +	__be32	rss_hash_result;
> +	u8	rss_hash_type;
> +	u8	rsvd2[11];
> +	u8	hds_ip_ext;
> +	u8	l4_l3_hdr_type;
> +	u8	rsvd3[14];
> +	__be16	filler_consumed_strides;
> +	__be16	byte_cnt;
> +	u8	rsvd4[7];
> +	u8	syndrome;	/* the reason, in a CQE for an error */
> +	__be32	sop_drop_qpn;
> +	__be16	wqe_counter;	/* in a striding RQ: the first stride */
> +	u8	validity_iteration_count;
> +	u8	op_own;
> +};
> +
> +/* Work queues */
> +#define MLX5_SEND_WQE_DS		16
> +#define MLX5_LOG_SEND_WQE_BB		6
> +#define MLX5_SEND_WQE_BB		BIT(MLX5_LOG_SEND_WQE_BB)
> +#define MLX5_SEND_WQEBB_NUM_DS		(MLX5_SEND_WQE_BB / MLX5_SEND_WQE_DS)
> +#define MLX5_WQE_CTRL_WQE_INDEX_SHIFT	8
> +#define MLX5_WQE_CTRL_QPN_SHIFT		8
> +#define MLX5_WQE_CTRL_CQ_UPDATE		(2 << 2)
> +#define MLX5_ETH_WQE_L3_CSUM		BIT(6)
> +#define MLX5_ETH_WQE_L4_CSUM		BIT(7)
> +#define MLX5_MKEY_INDEX_SHIFT		8
> +
> +#define MLX5_CAP_INLINE_MODE_L2			0
> +#define MLX5_CAP_INLINE_MODE_VPORT_CONTEXT	1
> +#define MLX5_INLINE_MODE_NONE			0
> +#define MLX5_INLINE_MODE_L2			1
> +#define MLX5_INLINE_MODE_IP			2
> +#define MLX5_INLINE_L2_SIZE			(ETH_HLEN + 2 * VLAN_HLEN)
> +#define MLX5_INLINE_L4_SIZE			128
> +
> +#define MLX5_LOG_RX_WQE_SIZE			5
> +#define MLX5_MPWQE_LOG_NUM_STRIDES_BASE		9
> +#define MLX5_MPWQE_LOG_STRIDE_SZ_BASE		6
> +
> +struct mlx5_wqe_ctrl_seg {
> +	__be32	opmod_idx_opcode;
> +	__be32	qpn_ds;
> +	__be32	fm_ce_se;
> +	__be32	general_id;
> +};
> +
> +struct mlx5_wqe_eth_seg {
> +	__be32	swp_offsets;
> +	u8	cs_flags;
> +	u8	swp_flags;
> +	__be16	mss;
> +	__be32	flow_table_metadata;
> +	__be16	inline_hdr_sz;
> +	u8	inline_hdr[2];	/* it goes on in the next segments */
> +};
> +
> +struct mlx5_wqe_data_seg {
> +	__be32	byte_count;
> +	__be32	lkey;
> +	__be64	addr;
> +};
> +
> +/* A basic block (WQEBB) of the SQ. A WQE can take more than one. */
> +struct mlx5_tx_wqe {
> +	struct mlx5_wqe_ctrl_seg ctrl;
> +	struct mlx5_wqe_eth_seg eth;
> +	struct mlx5_wqe_data_seg data[2];
> +};
> +
> +struct mlx5_rx_wqe {
> +	u8	rsvd0[2];
> +	__be16	next_wqe_index;
> +	u8	rsvd1[12];
> +	struct mlx5_wqe_data_seg data;
> +};
> +
> +/* Doorbell records: counters that the card reads from memory */
> +struct mlx5_cq_db {
> +	__be32	set_ci;
> +	__be32	arm;
> +} __cacheline;
> +
> +struct mlx5_wq_db {
> +	__be32	rcv;
> +	__be32	snd;
> +} __cacheline;
> +
> +struct mlx5_db {
> +	struct mlx5_cq_db rx_cq;
> +	struct mlx5_cq_db tx_cq;
> +	struct mlx5_wq_db rq;
> +	struct mlx5_wq_db sq;
> +};
> +
> +/*
> + * A WQE of the RQ is a buffer for many frames. Each frame takes as 
> many strides
> + * as it needs:
> + *
> + *   |<--------------- MLX5_RX_BUF_SIZE --------------->|
> + *   | stride | stride | stride | stride | ... | stride |
> + *   | frame 0         | frame 1| frame 2  ... | unused |
> + */
> +#define MLX5_LOG_RQ_SIZE	3
> +#define MLX5_LOG_NUM_STRIDES	10
> +#define MLX5_LOG_STRIDE_SIZE	8
> +#define MLX5_RQ_SIZE		BIT(MLX5_LOG_RQ_SIZE)
> +#define MLX5_NUM_STRIDES	BIT(MLX5_LOG_NUM_STRIDES)
> +#define MLX5_STRIDE_SIZE	BIT(MLX5_LOG_STRIDE_SIZE)
> +#define MLX5_RX_BUF_SIZE	(MLX5_NUM_STRIDES * MLX5_STRIDE_SIZE)
> +#define MLX5_RX_CQ_SIZE		(MLX5_RQ_SIZE * MLX5_NUM_STRIDES)
> +#define MLX5_CQ_BATCH		64
> +
> +#define MLX5_LOG_SQ_SIZE	10
> +#define MLX5_SQ_SIZE		BIT(MLX5_LOG_SQ_SIZE)
> +#define MLX5_TX_CQ_SIZE		MLX5_SQ_SIZE
> +#define MLX5_INLINE_OFFSET	offsetof(struct mlx5_tx_wqe, eth.inline_hdr)
> +#define MLX5_MAX_WQEBBS \
> +	DIV_ROUND_UP(MLX5_INLINE_OFFSET + BPF_NIC_TX_MAX_HDR + \
> +		     sizeof(struct mlx5_wqe_data_seg), MLX5_SEND_WQE_BB)
> +
>  /* The rest is the state of the driver. Counters of rings are free 
> running. */
> 
>  /* Something that a command has created in the card */
> @@ -199,6 +360,50 @@ struct mlx5_eq {
>  	u32 cons_index;
>  };
> 
> +struct mlx5_cq {
> +	struct mlx5_obj obj;
> +	struct mlx5_cqe64 __arena *cqes;
> +	struct mlx5_cq_db __arena *db;
> +	u32 size;
> +	u32 cons_index;
> +	u32 prod_index;		/* end of the batch that poll() has found */
> +	u32 arm_sn;		/* number of events, to arm the CQ with */
> +};
> +
> +struct mlx5_rq {
> +	struct mlx5_obj obj;
> +	struct mlx5_rx_wqe __arena *wqes;
> +	struct mlx5_wq_db __arena *db;
> +	struct rx_buf bufs[MLX5_RQ_SIZE];
> +	u32 tail;		/* WQEs that were used up */
> +	u32 consumed_strides[MLX5_RQ_SIZE];
> +};
> +
> +struct mlx5_sq {
> +	struct mlx5_obj obj;
> +	struct mlx5_tx_wqe __arena *wqes;
> +	struct mlx5_wq_db __arena *db;
> +	struct mlx5_tx_wqe __arena *last;	/* NULL after tx_flush() */
> +	struct tx_buf buf;
> +	u32 pc;
> +	u32 frames_sent;
> +	/* For a WQE that gets a CQE: how many frames were sent up to it */
> +	u32 frames_at[MLX5_SQ_SIZE];
> +};
> +
> +/* What the kernel calls a queue */
> +struct mlx5_channel {
> +	/* poll() */
> +	struct mlx5_eq eq __cacheline;
> +	struct mlx5_cq rx_cq;
> +	struct mlx5_cq tx_cq;
> +	struct mlx5_rq rq;
> +	u32 frames_done;
> +
> +	/* xmit() */
> +	struct mlx5_sq sq __cacheline;
> +};
> +
>  struct mlx5_dev {
>  	bool enabled;		/* from ENABLE_HCA to DISABLE_HCA */
>  	bool initialized;	/* INIT_HCA has run */
> @@ -215,9 +420,21 @@ struct mlx5_dev {
>  	} caps;
> 
>  	struct mlx5_obj __arena *last_obj;
> +	struct mlx5_obj __arena *last_probe_obj;
>  	struct mlx5_obj uar;
>  	struct mlx5_eq pages_eq;	/* polled, never armed */
> 
> +	struct mlx5_obj pd;
> +	struct mlx5_obj td;
> +	struct mlx5_obj mkey;
> +	struct mlx5_obj tis;
> +	struct mlx5_obj q_counter;
> +	u32 out_of_buffer;
> +	u32 inline_mode;
> +	u32 min_inline;
> +	u32 num_channels;
> +	struct mlx5_channel channels[BPF_NIC_MAX_QUEUES];
> +
>  	/* pages_cmd can run while cmd does, see mlx5_cmd_run() */
>  	struct mlx5_cmd cmd;
>  	struct mlx5_cmd pages_cmd;
