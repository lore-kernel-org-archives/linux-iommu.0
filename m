Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261506;
	b=wRlqiJtAyHLDeJ9DEeIOhltwIm7+5Qva1aEUgsL3G3TyWZULfuze/CLQblOrKuw+7ZIo
	 YhtSw2ZJSf0OgWuXEPI22h6Z+APd6QnEh0rVXCIkISfCqaMe/NHG6L7xnUt4QVh/qRfJn
	 AJKbyu+dwW5xglxj/axG5MOiIR1GmpIsSQtugBccg4v6x2B4reuU6JNfSnRw1q1jsva5o
	 q14dAatyufkxMfRtQMNstOMnHyaXTXDOsm7q3MPxVA0ycqRLvS8yBUnMoOoYfWDf/NwXe
	 OIv9l9pMAa6cRrn7gtf4x/gLL1Y4MMpI6siazxuszCTCO6+VdsZU1ms/nFOdn1Vg5CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EjzCO97tosNlgWfng5nGn6aKeIlMpEMt2yh4Tf5m7JU=;
	b=2+ML22Jy2kBECHPNkLxu519fRWDq1M8cDPhQeNzPlgL1CnL6gBLet1FcwvnhprgeV6ly
	 tkhIY3oqF8yewlTlT87KImaSnOg565xYw2xy52XxOm0zuJhqN2HWM1Tkt+adMwBo87cmf
	 SU0qDjh1KkEIg/ecpwjWviq+4PC1d72sT9AuqyDzlA8y3TFHf/vX7o70rFTS3lqRAj8/c
	 TPMILosFn5C7lUDL+jQuMsK4O0Yci4Cy2oSTuiTqL96+H702bAg+xiirGlrGemg737aGI
	 0o1cfpkk8xc/o5QRNxXt7NQC5Q8R5x/KpWt39B2wS721m2oPXm31TwQS02fQYyAacsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VMy0KpB/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF12D606A327;
	Mon, 14 Dec 2026 15:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMy0KpB/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83B441F01573;
	Mon, 14 Dec 2026 15:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261506;
	bh=EjzCO97tosNlgWfng5nGn6aKeIlMpEMt2yh4Tf5m7JU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMy0KpB/c5kC2+tpIz3ihN18mZWKTLX83VFhDvVHq8yMgGh6ew/UErem+vuu4WnMk
	 Bsbsx5j7YqPuaAu0C7CQeehDNOiMK88gchIMu1Z08Iwd/pY8NTthC3ViXCseDRHqo/
	 TF7/cedklVjhWLLLzSXB5jwaqcu9WI1ZGIP4L5RrZ8OjLoWIKLRpirPuvlQwQanxh7
	 t4H2vJiL/q0yjD+Z3L0BUi3ms+19IKrnkHf4BM9OrMyCz5D9uDUTomknzvR4G2HPX7
	 LPWWHUiUZ88cWgEBPn12r9ytaKX4Rii7swUwQKH8cFFT53YWelp6jIeSuuEDppl/yL
	 0pl96jQTsVK4A==
From: Will Deacon <will@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Nicolin Chen <nicolinc@nvidia.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	robin.murphy@arm.com,
	joro@8bytes.org,
	praan@google.com,
	kevin.tian@intel.com,
	smostafa@google.com,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	jamien@nvidia.com,
	kas@kernel.org,
	Cristian Prundeanu <cpru@amazon.com>,
	Breno Leitao <leitao@kernel.org>,
	xueshuai@linux.alibaba.com,
	john.garry@arm.com
Subject: Re: [PATCH v13 00/12] iommu/arm-smmu-v3: Adopt the crashed kernel's stream table for kdump
Date: Mon, 14 Dec 2026 15:17:03 +0000
Message-ID: <179725373162.418900.6691346780114098809.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1794942324.git.nicolinc@nvidia.com>
References: <cover.1794942324.git.nicolinc@nvidia.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 17 Nov 2026 11:21:17 -0800, Nicolin Chen wrote:
> When transitioning to a kdump kernel, the primary kernel might have crashed
> while endpoint devices were actively bus-mastering DMA. Currently, the SMMU
> driver aggressively resets the hardware during probe by clearing CR0_SMMUEN
> and setting the Global Bypass Attribute (GBPA) to ABORT.
> 
> In a kdump scenario, this aggressive reset is highly destructive:
> a) If GBPA is set to ABORT, in-flight DMA will be aborted, generating fatal
>    PCIe AER or SErrors that may panic the kdump kernel
> b) If GBPA is set to BYPASS, in-flight DMA targeting some IOVAs will bypass
>    the SMMU and corrupt the physical memory at those 1:1 mapped IOVAs.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[01/12] iommu: Pass in NULL old_domain when attaching a deferred device
        https://git.kernel.org/iommu/c/a9b73038eb67
[02/12] iommu/arm-smmu-v3: Init the vmid_map ida before the stream table setup
        https://git.kernel.org/iommu/c/b9ad69fab7dd
[03/12] iommu/arm-smmu-v3: Make the ASID space per SMMU instance
        https://git.kernel.org/iommu/c/a08e4bbf3c56
[04/12] iommu/arm-smmu-v3: Pack the MSI vectors of the used sources
        https://git.kernel.org/iommu/c/398b769b2b91
[05/12] iommu/arm-smmu-v3: Add ARM_SMMU_FEAT_EVTQ for the event queue
        https://git.kernel.org/iommu/c/c318565195f8
[06/12] iommu/arm-smmu-v3: Disable the EVTQ and the PRIQ in a kdump kernel
        https://git.kernel.org/iommu/c/222929e9aaae
[07/12] iommu/arm-smmu-v3: Add ARM_SMMU_OPT_KDUMP_ADOPT for kdump kernel
        https://git.kernel.org/iommu/c/f8acfa9335e5
[08/12] iommu/arm-smmu-v3-kexec: Reserve crashed kernel's ASIDs and VMIDs
        https://git.kernel.org/iommu/c/9621cf74f160
[09/12] iommu/arm-smmu-v3-kexec: Implement is_attach_deferred()
        https://git.kernel.org/iommu/c/8337164396a2
[10/12] iommu/arm-smmu-v3: Retain CR0_SMMUEN during kdump device reset
        https://git.kernel.org/iommu/c/b3a561ca8d27
[11/12] iommu/arm-smmu-v3: Skip RMR bypass for kdump adoption
        https://git.kernel.org/iommu/c/5347b8955ab9
[12/12] iommu/arm-smmu-v3: Detect ARM_SMMU_OPT_KDUMP_ADOPT in probe()
        https://git.kernel.org/iommu/c/b172e4224c90

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
