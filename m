Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679940;
	b=wXTetKyEAeeESd1THSe07/JFWKsHh/NxUYOMfDeeH7TMqAweYc1vmxLhmBYtjamR4OwZ
	 41WqacO15pHj3zhPU0Xx2WPS6nRWlG+bxJRemQ4OFLofmh3QMkHtVleIuwsZvbUiVEpyF
	 +WYAZg3IXr+2HCRN3RV/t/F7v9K0jpHhg3Ietm99k92v100DzaEM9S/SiEZWM4N+1xHf9
	 cQEs+satdg8rGBG0ji9UBQwUbv5hfmWBDXRnDCzvmux4LDU8lGHEKROs8kB1TU1fIQNN8
	 qdXUTtS8jRjAtQfBCZmWvGmNzR3IxjZHElhfPglRrxvM3ORZ5fr3LC8KRgWbBXzkUKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679940;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=sLoGWcEm2LExJRC5fPb/6sTdgi7y0doaVVxfky0zxIg=;
	b=oLXGKKJuZgux4dg7oLno2zul2AsLBVoTL90z30jBINAnxnJNwZG2ZTqRDPpmP2qSgcma
	 EqvMdwSdPZotdcEN8cLwPkOZjdjUUt90V8NEM7dPbISY/uxSLFQRiiNNBrkhrhar6f3Cz
	 gGKH3Xv8ShzpIsup8/Z2Wc4/W/73xaYS2obxtdjpf7U62KOzORLW7z+L0NX+r6X5da1tO
	 HPtYtXy9ituOvVpKwTJC19Jv5PY6+965x/wWlhWlVSBaObohl+Yxfxzd0tKfA3GPTsxf0
	 7eh0rGPlfCc23CvaLN0HW23TayfJaYrSXfaQbiIxUNvAvPWEG1A0NWnYopNPexUmZXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faG3yYsO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AABE606A31C;
	Mon,  7 Dec 2026 21:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faG3yYsO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07C831F00936;
	Mon,  7 Dec 2026 21:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679939;
	bh=sLoGWcEm2LExJRC5fPb/6sTdgi7y0doaVVxfky0zxIg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=faG3yYsO3qpKb7W6JCU1KYOCoPsNONUETS+r+HMxqn0SyBujAL6CPqiErZ+q+/fl/
	 404LR5iBxoT7IdHR5MYGIC0TJkM/Gda5YBPCrxBKcKobe+sIZgdjpV9EP44HNOF2mc
	 mJn9bZwky1fxynmAqRdwADfxlwdMUprsuV1rjje0ThBwwozooYtTF9+UAj3XrF3lEo
	 LZr52GLeJWE7L11D2PRNzrvr/VLT5f4R+6ls7UGg/cfGIPlDzd+3lYwxxnciBMYnig
	 ZXdMJCkBWIMxYP38H+YMgspvOlkv780fRDlOLyGv7RYXLaizZRYu+lSCnzHmkeknRr
	 iPrLzFDFdUZgg==
Content-Type: multipart/mixed; boundary="===============0603823499189089635=="
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <1bd5cace899f48dc83ba0eab965478305417f0248e79e012aa5955aa1049ab5e@mail.kernel.org>
In-Reply-To: <20261207205900.4033348-6-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-6-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 05/12] net: bpf_nic: Register the struct_ops
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,linux-pci@vger.kernel.org,iommu@lists.linux.dev,torvalds@linux-foundation.org,gregkh@linuxfoundation.org,kuba@kernel.org,bhelgaas@google.com,robin.murphy@arm.com,saeedm@nvidia.com,leonro@nvidia.com,tariqt@nvidia.com,mbloch@nvidia.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 21:45:37 +0000 (UTC)

--===============0603823499189089635==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> net: bpf_nic: Register the struct_ops

TL;DR: The CAP_SYS_RAWIO check sits in struct_ops validate(), which only runs
at map update, so a task without the capability holding a populated map fd may
be able to attach, replace or repeatedly reset the NIC.

> diff --git a/drivers/net/bpf_nic/struct_ops.c b/drivers/net/bpf_nic/struct_ops.c
> --- /dev/null
> +++ b/drivers/net/bpf_nic/struct_ops.c

[ ... ]

> +static int bpf_nic_validate(void *kdata)
> +{
> +	const struct bpf_nic_ops *ops = kdata;
> +
> +	if (!capable(CAP_SYS_RAWIO))
> +		return -EPERM;

The commit message says "Attaching takes CAP_SYS_RAWIO."  Is this the
right place for that check?

->validate() runs once, from __bpf_struct_ops_map_update_elem(), in the
context of the task that writes the struct_ops map value.  For a
BPF_F_LINK map that write only moves the map to READY.

The attach happens later:

  BPF_LINK_CREATE
    link_create()
      bpf_struct_ops_link_create()
        st_ops->reg() = bpf_nic_reg()
          bpf_nic_attach()

and the replace happens through:

  BPF_LINK_UPDATE
    link_update()
      bpf_struct_ops_map_link_update()
        bpf_nic_update()

Neither path tests a capability, and bpf_struct_ops_link_create() only
calls bpf_struct_ops_valid_to_reg().

Can a task without CAP_SYS_RAWIO that holds the fd of a populated map
(received through SCM_RIGHTS, inherited, or from a pinned map) start the
driver on the PCI function named in the map?  It could also create the
link again and again from the same READY map, and each attach resets the
card.

The documentation says "Loading one takes CAP_BPF, CAP_PERFMON and
CAP_SYS_RAWIO", which matches the code, but the commit message does not.
The kernel-doc of bpf_struct_ops.validate also describes it as "static
checks on the map", and a test of current's capabilities is not a
property of the map.

If the intent is that attaching needs CAP_SYS_RAWIO, should the test be in
bpf_nic_reg() and bpf_nic_update(), where current is the task that
attaches?  For non-link maps reg() also runs from the map update, so that
path would still be covered.  Otherwise, should the commit message say
that writing the map value takes CAP_SYS_RAWIO?

> +	if (!ops->probe || !ops->remove || !ops->open || !ops->close ||
> +	    !ops->configure || !ops->service || !ops->xmit || !ops->tx_flush ||
> +	    !ops->poll || !ops->irq_enable)
> +		return -EINVAL;
> +	return 0;
> +}

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47919704757
--===============0603823499189089635==--
