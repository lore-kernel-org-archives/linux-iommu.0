Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678996;
	b=Bi2DQZp9ER6A2tmT73nPL/VALX+DK8LDAHyyfvJY6Yptey09jqlOZ44vlh/dq/+d4D63
	 BJFiDddvJg/xKeBXzOXqxcSgp6f0POVGe3MMKANQx/B7efxI0i07uqqmJBnhU05W2iLPf
	 lFCZ9XQ+51g57Ox3vjifdHEeM7Pcn0LoDtZibR9Of0j4wbo9zTp2I8mU/4y1WJ+l50kQb
	 0XyP3mYr1z53fHxaU1fNh3ukIszSjB1SePkxSpz7+UNK4JW0M1/Qa/9RXdp2PzqQZQ9+J
	 kz26w8jOpJl0a3GaeHWBI9cU05WPUbRgGuFj/SgFzoWFSBAWYDI71pW7yeXUur1kMgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678996;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=t/lLx31FurEjCUdN54yt4EVCUcYrkHXQ26vAdkaFxD0=;
	b=x8TaiA8VrSmiAU1pFotT9aGTlgf88dAzNLzbe0zj6OWB8fxTw1e0Y0twz6xeneapNKt/
	 BJ2xq+1oLa4CRG1fj/6TfWWf+ChiEhVrCYk9A1Kt8kIT9MuzNxIjDIkUKgGABTpeOzMCA
	 hF7Unxsb7wx9QOey4feRewcDNVD3ep0vSTnJfPLfIKsuyEx/qNBVGmi52sObDaC1Nh4bP
	 jO1bki1w54TKNXLBIEd5HM6oIyFegTGJ6742ANZ4146WmmFAQ67qZrhR4HQUQeE/E7+Gg
	 B5egsqkPu+U8mPZjMne0rXJ16Cl0JfT20q6tB9KtutJR0+KKcVt9YJDUPMOtfffgcLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9fGE46V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0254606A32D;
	Mon,  7 Dec 2026 21:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9fGE46V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD061F00A04;
	Mon,  7 Dec 2026 21:29:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678996;
	bh=t/lLx31FurEjCUdN54yt4EVCUcYrkHXQ26vAdkaFxD0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=H9fGE46VKlihZQw0MZ79yzuvb055Rjs5E1j4q965GKNVlpcAmy+nszZsPMNvpO4ZM
	 yfjPuOiApK428Qaqd2hyBrsPIRV0xQ8WiTD2l/UsU75ZrJ1oYHrLHdxTKgTiwXZvDp
	 JaFJ3i/uYW1w4DYVehU6yEO4nB2DMiVcOHnofb9btcJIFJ+rkieWigdj79KbezkulV
	 mHERKSa6+gCGX0RWf2z2kpl+REA6tU83XvgxlvTsJ6HbCEt5mSmt2Qmkn67J0U1Iiy
	 X1tPBd6xgDTfuZ6/M+NSejVXhqRdmlFN1g4ihTbdGUGd1cD4oEI/TQze2LgWmEx4m/
	 QXXX7fxPLIwqQ==
Content-Type: multipart/mixed; boundary="===============0121001818993136467=="
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <eadacf23dd138f0d9c9361f2078d47729c90699d7cf121120d825b1c7cc0609f@mail.kernel.org>
In-Reply-To: <20261207205900.4033348-2-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-2-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 01/12] net: bpf_nic: Define the interface of NIC drivers in BPF
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,linux-pci@vger.kernel.org,iommu@lists.linux.dev,torvalds@linux-foundation.org,gregkh@linuxfoundation.org,kuba@kernel.org,bhelgaas@google.com,robin.murphy@arm.com,saeedm@nvidia.com,leonro@nvidia.com,tariqt@nvidia.com,mbloch@nvidia.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 21:29:54 +0000 (UTC)

--===============0121001818993136467==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> net: bpf_nic: Define the interface of NIC drivers in BPF

TL;DR: Documentation only: the bpf_nic.rst irq_enable() flow and
CONFIG_BPF_NIC requirements look incomplete versus later patches (busy-round
exit, napi_complete_done() false, PREEMPT_RT, unwinder).

> diff --git a/Documentation/networking/bpf_nic.rst b/Documentation/networking/bpf_nic.rst
> new file mode 100644
> --- /dev/null
> +++ b/Documentation/networking/bpf_nic.rst

[ ... ]

> +    irq_enable()    ------->   enable the interrupt
> +
> +The stack runs after poll() has returned. There is one irq_enable() for a round
> +of NAPI, when no work is left.

Is this description complete?  In bpf_nic_napi_poll() (txrx.c, later in the
series), after BPF_NIC_BUSY_ROUNDS (1024) full-budget rounds, or when the CPU
is dying, the code does:

    work--;

and falls through to napi_complete_done() and ops->irq_enable() even though
work is left.

Also, no irq_enable() is issued when napi_complete_done() returns false.

ops.h says irq_enable() runs "at once if it has work", so should the text
cover these cases?

[ ... ]

> +Loading a driver
> +================
> +
> +The kernel needs CONFIG_BPF_NIC, on x86-64 or arm64. The PCI function needs:

Is this requirement complete?  The Kconfig added later in the series
(drivers/net/bpf_nic/Kconfig) makes BPF_NIC depend on:

    BPF_SYSCALL && BPF_JIT && DEBUG_INFO_BTF
    INET && PCI_MSI && IOMMU_DMA && !PREEMPT_RT
    (X86_64 && UNWINDER_ORC) || ARM64_CONTPTE

An x86-64 kernel with the frame-pointer unwinder, or with PREEMPT_RT, matches
the text but cannot enable the option.  The loader error "the kernel lacks
CONFIG_BPF_NIC or a kfunc" would then point the reader at the wrong cause.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47919704757
--===============0121001818993136467==--
