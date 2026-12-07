Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679004;
	b=RkBuP6pDjPQv9HAvB6Q3MiIzeGfEQ7pAGe4s2yokdP9T7oMp3vdg4hKbSeLcYHPUMcR8
	 2/TqiYk4iaJssofoJZ4vTrJxC0iOnV/dCjPXoDPkztv68BqJLbUeULtaGhU7LBfjldYvv
	 L1MsMSC8zFYevB/1aFW4/1Ov3y2BkNB/b6UrpLzGAbI7ZKxuxhdvxjEu+p0szmF4CgcAh
	 6gMiI0oS5tyBcRi3+r0xfQwRb0rjzIoPS4XMRVNDOfD0NVHMTiesarHtcV1WSd3Aj8Jei
	 FVOLvf+Jjf+jHAmTN1459UgmReol3UGoeg1UGIzifBzQhKKAMrS1byPdRzoO8EpAtkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679004;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=cg2Tbs0raLZi/+zxMmLN03UpppoJMxt3uqWEEk6Ig/w=;
	b=n8DKAFv4msUR7qoNmXtin2fSWengSd4VDsosjREv1aKpnyNMUNXash3fC1OZ8WKXChug
	 VRlEm9z6AseVr2UxDwP+oDVueulxQMfPDo8M+jqrdFqQNxVqs6A/lq3dlOVq/KJ6xcC0D
	 iHkJx47KyRh2VvTJEv6TKPthQ4ERPNNSLvQrQOLNo9K2A4B3nGk98thNr8aKKyITbPa0j
	 vD4LHItUp8X6JW789ud2xNv/e6jC/lEXvPa5PG7S2MiyIPd/XpoeCtCnlvZycq+cnfNmp
	 8oFWH3CbQn26k/UxrRWNHVqFa2XBoehqgg4zwDRwZAQ2Cf99hjieyMAnGmfK+caYOuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhepECVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A9F606A31D;
	Mon,  7 Dec 2026 21:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhepECVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E1D61F00A10;
	Mon,  7 Dec 2026 21:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679004;
	bh=cg2Tbs0raLZi/+zxMmLN03UpppoJMxt3uqWEEk6Ig/w=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=PhepECVEmwCP6aAnFY4PApf8YL0EGHD79FLT4b9OfVa2w3xY5LdIuG6AqZrafXtOI
	 BD/DAmebInW05h99SLkLFvzjXDPGtJsPM4eRM+DczhrgirZD4wEJ+TpNQ2Sgx7HXsd
	 Xf97UZfTHxGfCn1F30xg2jhj6t8XKSl42FGYxvZGuUaBfJWbscRqwARiK7S5pKvLqk
	 0pPJCivQWoEKTDZpUiQ7Crar/LP7AZoRC3jrXsI9E9TIMyoAkwdIlKtcV6g8QpZ3go
	 99yClpgb27VCI5zOSkRCDZp5Yg6ZtCt6rHz0t6VrtpZsYIErKGs87dGdiEThLqe9Da
	 EHL3p3xWWL/gA==
Content-Type: multipart/mixed; boundary="===============2343720894969371418=="
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <c4f503f1d4733fd99a8c6a65d4c70f0e0cba1582ed3ada48b5474b2f5f049df1@mail.kernel.org>
In-Reply-To: <20261207205900.4033348-10-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-10-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 09/12] selftests: drv-net: Test bugs in a NIC driver in BPF
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,linux-pci@vger.kernel.org,iommu@lists.linux.dev,torvalds@linux-foundation.org,gregkh@linuxfoundation.org,kuba@kernel.org,bhelgaas@google.com,robin.murphy@arm.com,saeedm@nvidia.com,leonro@nvidia.com,tariqt@nvidia.com,mbloch@nvidia.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 21:30:02 +0000 (UTC)

--===============2343720894969371418==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests: drv-net: Test bugs in a NIC driver in BPF

TL;DR: Selftest issue, not a kernel bug: bpf_nic.sh fails instead of skipping
when the IOMMU or interrupt remapping is missing, so the driver is refused
with -EPERM. Should it skip?

> diff --git a/tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh b/tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh
> new file mode 100755
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/bpf_nic/bpf_nic.sh

[ ... ]

> +	begin "load"
> +	if ! load igb; then
> +		echo "The driver does not start on $NIC, see dmesg"
> +		exit "$ksft_fail"
> +	fi

[ ... ]

> +if [ ! -e "$IGB/$NIC/net" ] || [ ! -e "$IGB/$PEER/net" ] ||
> +   [ ! -e /sys/bus/pci/drivers/bpf_nic ]; then
> +	log_test_skip "needs CONFIG_BPF_NIC, and two igb cards in NIC and PEER"
> +	exit "$EXIT_STATUS"
> +fi
> +require_command socat

this isn't a bug, but should a missing IOMMU setup be a skip here rather
than a failure?

The skip check above covers CONFIG_BPF_NIC, the two igb cards and socat,
but not the IOMMU setup.  bpf_nic_check_isolation() in
drivers/net/bpf_nic/dma.c refuses the card with -EPERM when no IOMMU
translates its DMA, or when its interrupts are not remapped.  That
happens with a boot without intel_iommu=on, a QEMU run without
-device intel-iommu,intremap=on, or a kernel without CONFIG_IRQ_REMAP
(CONFIG_BPF_NIC does not depend on it).

In those cases load igb fails in setup(), which runs exit "$ksft_fail",
and run_one() records 'not ok' for a missing feature.

A subsystem pattern for selftests flags this: exiting with a status other
than KSFT_SKIP when a feature or config option is missing breaks the
"unconfigured" rule in Documentation/dev-tools/kselftest.rst.

Mitigating points: the directory is in SKIP_TARGETS, the test only runs
when NIC and PEER name two igb cards, the header asks for intel_iommu=on
and intremap=on, and the failure message points to dmesg.  With no IOMMU
the card is refused before any buggy driver runs, so nothing unstable
happens.

Could a check before setup() skip with $ksft_skip, for example by looking
for $PCI/$NIC/iommu_group, or by testing whether the refusal message
appears in the log?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47919704757
--===============2343720894969371418==--
