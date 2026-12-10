Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931481;
	b=vTo78KdMVFvkqmNNSfsQSQ+cbeGmFWV2Ho0F5pqpKPkm9+OsPFshaC3S6xdU9CHU+c9A
	 GeNB4UbiQPlrijMfHjenu9ut75zi50rDLn9biyu9ai3RZZdX8xchNLtmTrwWH8pqf2UdH
	 HCacASqKTefS6Hc7W5g6G1+dguDMRvSq1U9uTtWmbOm7svbBgkXkZVU24SI522czEFKD0
	 IMZNi3E1GzYwuDeeCYt5DpLO36CaXkX8DuIzUl1Dsn1Fpq+DP3S7d8WhzFgFPwQ3xR7yt
	 43g9dD6LdsJd6ph6EIGGaRuwhXc7ClQePi9N6/44ufTht1RK6yrTy41ZAIxiMX8yyfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931481;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=vXYrcdupSzHym0FOj6gVnwXjnArDu/Vdz29BJKMlnmI=;
	b=MoP5POJAvT1TQtNXK6CCYqwUCBKdExArk76ksEjrkTg/fSBIyOebWnIJDJqFGh2KHc2+
	 cGozR4gr+9X+p6yTexy96gOU2X5bCcMfDG6l2nqPxFsGP3x70gYc1kPfcBgUpHDcGgHRE
	 1RhRgDJmSV2mGtq1Kpx08gMl4Z1kHnHKGKdby0bP2YukTsK75sA5eQ2HflEmCw9YFToCg
	 y73VZLGZWIfF6gihtQ8ocNCXHjh3chAQQozXuRf3FmQky4zhw+j9gUNluhga434FNR6H+
	 076NkcX9VZd4HBkjs9DKctP9vxfjeiQ0mAZUyRFsody1DYRZs21HIRAhkZSWBvdNlhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gzgh8IsG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88DA606A31D;
	Thu, 10 Dec 2026 19:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gzgh8IsG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0AA01F00A04;
	Thu, 10 Dec 2026 19:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931481;
	bh=vXYrcdupSzHym0FOj6gVnwXjnArDu/Vdz29BJKMlnmI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Gzgh8IsGR+ghB9rLuMFhROFzQOy7jMHkAVhXzzKbVzBBp1RFsDwV3SfTUxPdkO7il
	 Hlc15iyZ5rUoKbX+ZZlYz9JwKgvjHp+Lp4VBAgCX5wlo8gxQ7kPWIVBsBAsKvDmtU6
	 TJ/XVPUJVFEAODROav4mvyRaRMPVcBn+Eb/itTpTd065/TSx/u3CaoJsNS60HzDlQh
	 VzglMP2+2U2kIROp0hbDEA/2CVYj9wCCY+QoRVwQwReOIABL4i0E0esAiJs9mS4Y/a
	 kpGd+qU5Ou6GsDSXKpFGP750/StplXX2QdVrsME3c0K58gFW6+l22susBxUej8woLn
	 BggQIMIQXvSNg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 68B91780043;
	Thu, 10 Dec 2026 14:38:00 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:38:00 -0500
X-ME-Sender: <xms:mP8aazzhX39bHJAUbnrVrDaLcuogkuy9zsv9Fw9PMtHJdKI2lUn8dg>
    <xme:mP8aa2GiDec4Lz9uUVUxzCcRvCf26qAAOLrSBS3eZUA4Ble0XE42sMyKwCVoBTtWv
    COrZPYIVPmphWqD5l17wrayOTOTSXAlyXFUUvv2s5DZAln22w_nU-NX>
X-ME-Proxy-Cause: dmFkZTEIxZsKMVSw/syZmW6698GQtuD61FAaHANj2tZ+gVWC1VxiFTqKDYdrpczIBl4WBH
    0xkxzZF7l2lurTq158RU73fRRvQQerf09B4xU2mILqQwVXT0vVp8DIBEJlUq7D5A6VKH8V
    j+hiFR38Tj/QSEoHfxbmY8yPZj5qOKDV/5NzDoXQzWIWhwQfy3x6wUbUGtGvRle/YURafg
    UezQaiHDP02c10qiVVBz691c0KE36ykiy/J/X67/9EGLY+yqtmBYhsMErr/cSXKi3NLryR
    qh3+8U1RdCDSMYViO48kQDu4o7J2FKa2vCeJSfv2pHUuJ+fuvZs3ReTy90rA+HEcWBONGL
    NNqW+HOowwVrXqCAP1svtoclZl4GB/lHrgfa02z3W2TkL4ASDr8q8L7MzIHJHKBeIPfDkP
    m/FvnK3ttRN0laaEdVqSFgPKlZsRAU5ZEQKiqH2M1OgR4jS2CKROKoSWvLIl3KXQzkNJ50
    /EFgYXog8q55TQJ0w8v83dt/qNNY4jXMxckU1pKiUmgFFnFCptxyNVQpTZu+MDvxa3OAZc
    mO2R6ZQUfxpaDR5FRK0Hv3aPjDX/V7MbynfQyJYGijALs/HWYZvEAk4VWNkagoyDOYWxF5
    fAAL3FjsziMhpB422ICYaG3G7BNnYmGvwmYbc6UPi2nVvXxD+wODW6Dtk5wg
X-ME-Proxy: <xmx:mP8aa_fsA3Swmzusjayhr29O4MJprKonsD8ldAWIxR_lstPegJCaBw>
    <xmx:mP8aa7NGSGv2dLPcWWiUJQXmsxP913hkYfukBGmcJs-lj7UxGK9qWQ>
    <xmx:mP8aazVVD5iGbAlVoB1Q_c0DtplIZijVcmZob8IUpTRtpAFjRIx8hw>
    <xmx:mP8aazz2YsqHnjjZyFUi1SJrL7nuENd-CpFysY_qrMgXLAp2jO0rpg>
    <xmx:mP8aa6-BJ6YcOKfipiOrm4z-NDTVZouLnvnvacSeZHkEbX0ZFzm7Plgd>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 18763F60088; Thu, 10 Dec 2026 14:38:00 -0500 (EST)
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
X-ThreadId: AhJsTuRoKwKR
Date: Thu, 10 Dec 2026 14:37:38 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Mario Limonciello" <mario.limonciello@amd.com>,
 "Joerg Roedel" <joro@8bytes.org>, "Vasant Hegde" <vasant.hegde@amd.com>,
 iommu@lists.linux.dev
Cc: "Suravee Suthikulpanit" <suravee.suthikulpanit@amd.com>,
 "Alex Deucher" <alexander.deucher@amd.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Will Deacon" <will@kernel.org>, "Robin Murphy" <robin.murphy@arm.com>,
 linux-kernel@vger.kernel.org
Message-Id: <53c0ba9e-0299-40a5-9e33-87255ab16cc1@app.fastmail.com>
In-Reply-To: <c76272b9-49bc-4d0d-b212-8536f7e46cf8@amd.com>
References: <20261210190452.31717-1-mason@kernel.org>
 <c76272b9-49bc-4d0d-b212-8536f7e46cf8@amd.com>
Subject: Re: [PATCH] iommu/amd: Keep PerfOpt off while an iGPU is assigned
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 2:26 PM, Mario Limonciello wrote:
> On 12/10/26 13:21, Chris Mason wrote:
>> The driver turns off translation for a guest's integrated GPU when an
>> older discrete AMD GPU is returned to the host.
>> 
>> set_device_perfopt() assumes that only the integrated GPU toggles
>> PerfOpt, a per-IOMMU bit that lets this GPU bypass translation. But the
>> driver misidentifies older discrete GPUs as integrated, so they toggle
>> it too:
>> 
>>      integrated GPU is assigned to a guest
>>        blocked_domain_attach_device()    /* PerfOpt off */
>>      discrete GPU is returned to the host
>>        amd_iommu_identity_attach()       /* PerfOpt on again */
>> 
>> The fix used here is to keep PerfOpt off unless every GPU that might be
>> integrated is in the identity domain. The discrete GPUs that radeon and
>> amdgpu list are recognized by device ID, and no longer turn PerfOpt on
>> or off.
>> 
>> Fixes: b32ecac779bb ("iommu/amd: Enable PerfOpt automatically for integrated GPUs")
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> ---
>> This is an AI generated fix for a regression in v7.4-rc2.  It was only
>> tested in QEMU with an emulated PerfOpt bit, not on real hardware.
>> 
>> Mario's "iommu/amd: Don't force identity mode for dGPUs with a ROM BAR"
>> also avoids the bug for cards that have a ROM BAR, but it looks like it
>> misses cards without one, and virtual functions.  The two patches don't
>> conflict.
>> 
>
> Hi,
>
> This was raised to me separatlely by Krzysztof too.
>
> Can you try this patch instead?
>
> https://lore.kernel.org/linux-iommu/20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com/
>
> Thanks,
>
>> https://lore.kernel.org/all/20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com/

Claude mentioned your patch in the notes above.  It's concerned:

"avoids the bug for cards that have a ROM BAR,  but it looks like it misses
cards without one, and virtual functions."

I don't have the hardware to test, but happy to drop my version.

-chris
