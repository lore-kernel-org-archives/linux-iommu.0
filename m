Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213574;
	b=WxASxV8N3hQ9du2Muwf1X+vETBemqsQWKHK4mk1slEifCiKtHKBoW8qzhqWQliqHHhQe
	 Knip5EKXMVSXT20R6VLy9BFkuTDLGzx5+SLpq3PRKD9p1BMA7UPPSeA1yJNseT3RJwawD
	 D1LsUr5W1NHNqJH2zLJ7wc0OIhAqNJWmwWdCL0C+NIji/esh1e+K+14PBgEIAJGzGvvP/
	 WvMx/ERxDoUi1iaGGKhQAxMuSg90pnAAGYgQmfKl6XaPdP6jmq5MgANEucHL7guiRnCk8
	 4d+OMFZ+5Kwq+ugZDDHYV+tluxGXmqcoykpuyBY9WU9ZTmgKMsPTcWbWwPRtgOof0MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213574;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eT+Gtxol5Ok6SRI2JDIJJPZo/tkZPmg029E7Mpgjmgg=;
	b=nuH5FkpQ9hmdUuVCCGt1vNj/n0cCKgO9HsRsTO1o1/+EzDfIIIednE4jyN+mS3r1grg7
	 J4q4UjErCm1QdKZ98gGHCrMRwWXBdNmCHcOfpZnzGFltz/ch8e7AoUM4e4AAfaO0WHIkR
	 EeFnxm4t8wakMORxh6TCpPbLMuIhtXd82nmmPHt42ISQ1KMsPnoLpM8c8uTFruH9ZvH+L
	 3ftoj1G2Qfod1OPTW4QWotse5KrlHFBmBu5eU4/M1iu3CZ5V9NbbnSY6BhWAFoaOBkd4m
	 Y5S3YIZ4FnHAkxFNngD6O5kB+cFnTbj2+5jH1XKUulNq4g7A/8IiqgieLgSmrea92Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Zk6beZiN;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 612D1606A329
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 12:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Zk6beZiN
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D56402F;
	Wed,  2 Dec 2026 04:12:43 -0800 (PST)
Received: from [192.168.1.102] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E8AA53F86F;
	Wed,  2 Dec 2026 04:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796213566; bh=pJHWI0S8FmxMtPLvCvwcqefD2onIOGoLpM1jlKR2bYc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Zk6beZiN6RAVDGFnhxdHZl9oouR8gHaCBvhV9JDAy5dbRWUI3vf8w9ZQWBAn8g1xv
	 nHoS9VymrLk8e/dBH8XERtkkKgRO/SClj0dIgeSKlKOmhXYvCioD3TgvfhOQ3Kplju
	 B7ufC9IJa3h+6C2e+Pw3utxOiowC1qmfknEeoT2w=
Message-ID: <6a4bf2fd-f9ee-4d41-b9ab-105871f1b732@arm.com>
Date: Wed, 2 Dec 2026 12:12:38 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] Fix Shikra q6apm DAI under KVM/EL2
To: Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>,
 Will Deacon <will@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-02 7:55 am, Mohit Sharma wrote:
> Shikra's q6apm DAI is hosted on the modem DSP. In the hypervisor
> configuration its shared memory is assigned directly, but when Linux runs
> at EL2 it owns the apps SMMU and the audio stream must be described and
> mapped there. Using the normal translating domain causes context faults
> because the firmware consumes SID-tagged physical addresses.
> 
> Shikra also retains its reserved-memory carveout as the backing pool for
> the audio DMA heap. The EL2 overlay adds an IOMMU description over the
> base DTB, so the resulting DAI node contains both memory-region and
> iommus. Allow both properties while continuing to require at least one.

That sounds like you should have an iommu-addresses property for the 
reserved-memory region, so it can be treated as a proper identity-mapped 
reserved region in the IOMMU layer. And if a Linux driver is passing 
physical addresses for any _other_ memory, instead of proper DMA 
mappings, that would just be wrong.

Thanks,
Robin.

> Select an identity domain for the Shikra q6apm DAI. Also allow
> modem-domain q6apm DAIs carrying an IOMMU specifier to use the DMA/IOMMU
> path, while retaining SCM assignment for modem-domain DAIs without an
> IOMMU.
> 
> The series is ordered as follows:
> 
>    1. Add the Shikra-specific compatible and allow both memory properties.
>    2. Select an identity domain for that compatible.
>    3. Add the compatible to the Shikra q6apm DAI node.
>    4. Select SCM or IOMMU operation from the presence of an IOMMU stream.
> 
> The Shikra EL2 overlay is expected to provide the q6apm DAI SMMU stream
> description. That overlay change is maintained separately from this
> series.
> 
> Validated on a Shikra EVK booted under KVM/EL2. The q6apm DAI probes
> through the IOMMU path without the previous SCM/IOMMU mutual-exclusion
> failure, and playback and capture use the per-stream identity domain.
> 
> Changes in v2:
> - Updated the patch subjects to follow the conventions used by the
>    respective subsystems.
> - Replaced the q6apm-dai schema's oneOf requirement with anyOf. The
>    Shikra EL2/KVM overlay adds iommus to a base node that already contains
>    memory-region, so the final node legitimately contains both properties.
>    The schema continues to require at least one of the two memory
>    descriptions.
> - Link to v1:
>    https://lore.kernel.org/all/20261119164705.1594066-1-mohit.sharma@oss.qualcomm.com/
> 
> Mohit Sharma (4):
>    ASoC: dt-bindings: qcom,q6apm-dai: Add Shikra support
>    iommu/arm-smmu-qcom: Use identity domain for Shikra q6apm DAI
>    arm64: dts: qcom: shikra: Add q6apm DAI compatible
>    ASoC: qcom: q6apm-dai: Allow the mDSP IOMMU path
> 
>   .../devicetree/bindings/sound/qcom,q6apm-dai.yaml        | 8 ++++++--
>   arch/arm64/boot/dts/qcom/shikra.dtsi                     | 3 ++-
>   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c               | 1 +
>   sound/soc/qcom/qdsp6/q6apm-dai.c                         | 9 ++-------
>   4 files changed, 11 insertions(+), 10 deletions(-)
> 

