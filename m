Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679947;
	b=YDE5DLPhNpkt6u+McnKX0ROY9izSt831G1tekUDRn6TY8Rjo6sp4qD218L9dEq0bLEVW
	 A2Lfws+Zlo9QLOrNs63dOfaURq+gmyYzhukhgyfKPRrH4rli7ydwI32r9NfwmpSjdhDop
	 CIDxxvaq94of7IXr8Ap6ABLPqKStaLuyzC4M+zpj83f6hbbBbi3tjKDPtlS/SjE0PAlTx
	 b5WKCIH9zj0O4INs9U3Aoc9Yh/0sN3NkFDTH7nDTbjsyWSVHkbq+rMwxHx79+anHrFchI
	 Vhz6MFS9i1X7WZeNX3V9q7C3W/aTS+4wEi9p1nA7Lh3+A+aBhgCUhPh+X9yrrTYWcrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679947;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Sp6OjO9Stv7+6nrkIRu8TrgDD8Ecr2Du7B2cncJLs54=;
	b=tZ9TJaK96Bf4PVVhrzawIOut5l3PmfXJyZh7eE9BwIZN/ANjsmIC2nsdeV3uX66SPYnY
	 3HKmkv+E1iyzXX/q0nVrSJvS0TpBQAEEgRLoDX2Vbwo99hMKUJY3bcYihi+CMiqvDTZiT
	 vnmCOq6bgxPl/t2peBqOrjGxilu0VegB/ioI0ocYy1e6c6FpqzbLrN1g96Q6aEUgUa4Wa
	 1YFyCdT57f9QPa0oFfj5lOGkj7SlCXujUpU3yU8F/+RS+SKcHZYv6b+OVzyHHEDvcmZEq
	 Vio8hxcOF/9aqVtJ/hKIx8OoNkLPh/pH7I4xHoaVHAIRURcy4DzY6npDUCT2GB2CiUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mK/yJf6s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD24606A31C;
	Mon,  7 Dec 2026 21:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mK/yJf6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E81F1F00A10;
	Mon,  7 Dec 2026 21:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679947;
	bh=Sp6OjO9Stv7+6nrkIRu8TrgDD8Ecr2Du7B2cncJLs54=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mK/yJf6sjDXbGY3m9BqPuiJuYpmCMrCe9zKcUIowKWj23zLar/DnKw0l4fEPwLgc0
	 vmu50S91nIjF6XfOQa7x8o0ZUCWLUJA9h08HwYj4Or2WHHCTl4YohdQssWFPumKXV5
	 v8BQceZsrpsAXN187lnJ18ALjG7uY7FqK4aHefcduBbsdWZfYfbOvPm9pYAKMm8eFh
	 NgvnO8EEqcwgqNk5VUs9ONlBHkruvCC18Y4tPEw5dBWVX4WYzNJ1U1j+BLvDUEUI9a
	 g5NzgVOrlsJOkCBa6iFV+swkIZ6N+snUhVKNP7okv0/W5GhjvkobwnqYcTxW6wZOh7
	 Mv9f7yaH7dYpw==
Content-Type: multipart/mixed; boundary="===============5003240589823932978=="
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <906d42c06053225f9d62562e9b47b48419b188c9a515e3e4b68f636a8e113a5a@mail.kernel.org>
In-Reply-To: <20261207205900.4033348-7-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-7-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 06/12] net: bpf_nic: Add the loader and what drivers share
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,linux-pci@vger.kernel.org,iommu@lists.linux.dev,torvalds@linux-foundation.org,gregkh@linuxfoundation.org,kuba@kernel.org,bhelgaas@google.com,robin.murphy@arm.com,saeedm@nvidia.com,leonro@nvidia.com,tariqt@nvidia.com,mbloch@nvidia.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 21:45:45 +0000 (UTC)

--===============5003240589823932978==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> net: bpf_nic: Add the loader and what drivers share

TL;DR: Default build of drivers/net/bpf_nic/progs writes bpftool and bpf_nic_*
binaries into the source tree; no .gitignore covers them, so they could be
committed by accident. Nit-level build hygiene.

> diff --git a/drivers/net/bpf_nic/progs/Makefile b/drivers/net/bpf_nic/progs/Makefile
> new file mode 100644
> index 000000000000..56a021fb88f7
> --- /dev/null
> +++ b/drivers/net/bpf_nic/progs/Makefile
> @@ -0,0 +1,42 @@
> +# SPDX-License-Identifier: GPL-2.0
> +# Build each NIC driver in BPF into a binary that loads it:
> +#
> +#   igb.bpf.c --> igb.bpf.o --> igb.bpf.o.skel --+--> bpf_nic_igb
> +#                                       load.c --+
> +#
> +# make -C drivers/net/bpf_nic/progs [OUTPUT=dir] [CLANG=clang] [CROSS_COMPILE=]
> +srctree := $(abspath ../../../..)
> +out := $(abspath $(or $(OUTPUT),.))
> +tools := $(out)/bpftool/bootstrap

[ ... ]

> +$(out)/bpf_nic_%: $(out)/%.bpf.o load.c
> +	$(tools)/bpftool gen skeleton -L $< name drv > $<.skel
> +	$(CC) $(CFLAGS) -O2 -Wall -I$(srctree)/tools/include $(INCLUDES) \
> +		-DSKEL='"$<.skel"' load.c $(LDFLAGS) -o $@
> +
> +# bpftool runs on the host. Keep the flags of the target away from it.
> +MAKEOVERRIDES :=
> +$(tools)/bpftool:
> +	mkdir -p $(@D)
> +	CFLAGS= LDFLAGS= $(MAKE) -C $(srctree)/tools/bpf/bpftool \
> +		OUTPUT=$(out)/bpftool/ SKIP_CRYPTO=1 bootstrap

Without OUTPUT=, the documented build ("make -C drivers/net/bpf_nic/progs")
writes into the source directory, and out defaults to ".".

The bpftool rule above puts the whole bootstrap tree in
drivers/net/bpf_nic/progs/bpftool/: the bootstrap/bpftool binary, the
installed libbpf headers, *.d files, FEATURE-DUMP.bpftool and feature/.
The $(out)/bpf_nic_% rule also leaves binaries such as bpf_nic_igb there.

The top-level .gitignore covers *.o, *.o.* and *.a, so the .bpf.o and
.bpf.o.skel files are ignored.  It does not match *.d, the headers, the
bpftool binary or bpf_nic_*.  tools/bpf/bpftool/.gitignore lists these
artifacts, but it only applies under tools/bpf/bpftool/.

After the igb driver lands, a default build leaves these as untracked files
in the kernel tree, where they can be committed by accident.  No later
commit in the series adds a .gitignore for drivers/net/bpf_nic/progs/.

Could a drivers/net/bpf_nic/progs/.gitignore list /bpftool/ and
/bpf_nic_*?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47919704757
--===============5003240589823932978==--
