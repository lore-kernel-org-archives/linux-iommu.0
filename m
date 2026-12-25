Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798173733;
	b=3nVUbFapSZczDvcS5ejSOeC+AeQ4qTmTgO54P79tfvtjcJolGG5uzfnezSOlmBtgaXvg
	 3n+hI5ePyfCwbQ9pl/HpP5oHltSgSc2Sw3VSg41OatneatxyeOo/nX4TM83UAe+gkjAwE
	 kfA19SiDgRoH6WumplEFfM6+gCIVaMEH/kcLfBmBWfdZmdv4BLD9TsLiUHEK6yGujVxuA
	 5C6oeJt0moJaTALwL1ko8nPoQE8FRrhmlSH1hNNvvEh2w3K6E1KGHEMkQRFKdG3asByui
	 FDDUNw7wA4wBr0RvtrAyuccotkO6KdCm4lRasnaUilWSYNwUx2Vl611PJBacGUYRwAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:In-Reply-To:X-Original-From:From:User-Agent:References:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
	b=2LaKrgG4XrEkexqB6b7hqBnm6oLufup2HbrxqgxcBmLLIGUJ/tssyeI2gdKklPycjBJZ
	 kYWfQidoT3peoGvcw6T8+NWw2dvcftapr3fHZtJTJhFzBW7sRN8Uzt3U5msoy3NqvYILp
	 lRh7UMDJMAoXtcu8h7BOHJKAFcrO8TcPCk5evdrlMiA5lmQxr+8ilWKUdvDubmRc0aaiv
	 bw84MNFNPosEIQFTtGvJnLIbTShJDtiyRa/kc57wFgNtxM1TxQjIqWQZDJIXibhy0E1pv
	 +gxd40mbJnPBIWlQg9jTsZu5Mnh7XhUcSvhpWZvOiW2dfpikas5AKDXk32dWOlFEBQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W7LhQm1f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDBD606A31F
	for <iommu@lists.linux.dev>; Fri, 25 Dec 2026 04:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W7LhQm1f
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b9149a795dso29588957b3.0
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 20:42:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798173732; cv=none;
        d=google.com; s=arc-20260327;
        b=BPnoZlaK5Ku6TUcno06u5qDRAvmuNA6jMd3yvCTfObTkWV60l1w5QLt50eACFzgsR5
         30ly8IVSfEhk1v8l5okM/pXnJwjhXlQ3vpQBMvsGv1L6UPAzGnLKO2XR3etfxeCerDCG
         VJfEoaHbONdibR2geWuueJRSZ1P63gAmK3B2/73rNgtJmEpia87ZJSkBoqgdPPfNSnLw
         fefP7PWQ9zOayHxVNU4EMB1Rzd95J050HL1iuYYSOWjFV00jUJ+gt8xPygynjAXQrBSH
         coBPn/3mlmQVLqqAk3KL0dNyDEcsCVh5SyFysVIW9RCqEx9kVJzHZyz2S4PF+UFub4qI
         vfaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:user-agent:from
         :in-reply-to:mime-version:dkim-signature;
        bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
        fh=vbWJcn1U5IAbguRMe98Ih/+ROLOJ0lAez/Z5cc91teY=;
        b=RCpl4tD4wi3Ss01Kn5kfZ+tZ2q4LzWIRpdaxZl2Ly8ULqb6RxIMdekYFU87dSaOjGE
         6pX9PXz1luQZlJ52DgHb9FhDbSNijUTrvUu9xGxEqfgJjmOYkL5VR3R3mqzNaJvXurVa
         eBmKt/1hWUkrEoCwDxa1zWFl9h0UBG2zPXgFqNujLanLjsb7ZNjCkPMMy4OjxRK0iRTR
         sXYOMRsUwhvk5So5nWYiLqBHY/UtxLkN6khxgpcEcm/YNg2fravJ60qfbbWLBtd5EZ8b
         aqZDGOBzK1OzESf1XyXEs80L2pJcVaRLQoU6UTZjm8iq6zJyNHEdqQhGPNxzXQoGGN81
         2QkA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798173732; x=1798778532; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:user-agent
         :from:in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
        b=W7LhQm1f/ZENIeJWT+Oo4c2zQ5DAo8fgwJj0KRBiOhMWNW92de/694r7ZDTTgeIFzj
         MkKOTVUJqHTLJx4ohUbiO77XrcxRMYsf+CsSiLDp7lEYSOhMMQnriAdCw5SDUN9I47iK
         Fp8/3ii1JCiOEEPd/gVmkqEw4RxjhmIv2mItBOR5wiIdDZPyk2tlWnHIOCW+CSBBDUrn
         +WvCdKH05GRFnCt+6frOUfK4DlZXFAyfOkJ2Q5ZtMrIcSW3BQyCi+Njg0eXBuXafvPAJ
         1hFqTNwAcLyo7tMsVwIvdbnmenHbM3NfpV0eE+DlcYRvl1hAmAeA5dZlmW6LAlX2yUON
         gcWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173732; x=1798778532;
        h=content-type:cc:to:subject:message-id:date:references:user-agent
         :from:in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
        b=YmZKq4YWaVlb7tsMjBI+gmaFiYF+ci5kQazoxsHCcdanPFrJtOpca6jPFEbrl/TInx
         AN6VsvISaT8M7jFdqEMAd2OfC/xSHCyFNEZyl6wUyyFZ0u1PREZNltz+I+gJ2WhKRvEH
         G3KHePXu4+w0jAOEfr6kVcu9VCS9dk9dOSataeTUTKa2AdSToJgPQ3Bd/NDUTwkZIfS9
         aziAsQ/A/WDZaeBNcKjH3EWrQn9T60VxHwiHyBzSQJIQlpd6e6KLutQ/Dl0Ef1wpj108
         EfofczR3uatwMdUBvbds+lJ0ndZUJw2HyRnGLRibPS9hMtxF8q8qkxnzijejsae8OAh7
         cmRQ==
X-Forwarded-Encrypted: i=1; AL+hErEVRS4LOe72jBYadTjlm9GxnxA9nUVBPm9G5rKBJNmJ52Z5bobVKgL+4WiEHusNha+iOixQ4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHXwM4nxnCrhMO2iAwx5geFpSc/FQKlselldK3Fixs7pcqv3Rrs
	IWRfAjg5XQlkIce4tF+t/XX2tLi3FuV/yx8NNs3PW49hbwnPun22gJn4hWJshnU0VVsnGNWMuj0
	INPt3jCBKV9hdavgBsuO0HWBUghUW/IcMo1o6A/voPg==
X-Gm-Gg: AZFdTZfNkfJZfJA8E8Ez/xBKbBH6YEV+Vq73pidxQbnswMTqD4BA/K+yL6fhm2LF486
	9pnVIZNeVTagNIMp3936R19vjHVm5SYC1pd1sW49TNLogNF+LCPxJkbjx+KFrXnmza7uCDXDCn8
	FJgQOimFYdoh7mMSz8RDq2zfLY05zid4C42x861xpyrT7khmFBg5JpPOWUlphWznBqVEGq4v4lY
	L7Ef7FxPZU2daywBBtkUXoYVYMlNYf5iIWY5uP5K0ASyoeT+WrPump3EszconGHfiE1ft7Rnvkz
	VvxvEkpzThFF5w9d2LbR/7f0yDyKXXF0UoDtke7puiONvrCZ7qUKT1TZvLEeNXtcKKnAgH+oY+E
	mOazBKkF7vUAUaI0DhBWMbWHCulrg4ppT9O/TdSnxrSzPgyDg+BkgXQEsYe4l7F7mHd7S9drPet
	6J6w==
X-Received: by 2002:a05:690c:6d84:b0:8b4:cd96:e2e1 with SMTP id
 00721157ae682-8b91913da69mr35142037b3.3.1798173732037; Thu, 24 Dec 2026
 20:42:12 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 23:42:11 -0500
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
References: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
Date: Thu, 24 Dec 2026 23:42:11 -0500
X-Gm-Features: Aa3M54rZc9RDLkdB4-zqLsxOVWG4WPk7UmJ2BLqtlU-NEMEK7zzdagqYL1GCaQI
Message-ID: <CACnXVnc+UYAzmA8BVLh0-yOv_tWiZyVXabMd=uQDBXgQcD=VTg@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: zhang.cheng35@zte.com.cn
Cc: guoren@kernel.org, robin.murphy@arm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	david.laight.linux@gmail.com, wangruikang@iscas.ac.cn, zong.li@sifive.com, 
	cuiyunhui@bytedance.com, yuanzhu@bytedance.com, iommu@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, joro@8bytes.org, will@kernel.org, 
	zhu.chaomin@sanechips.com.cn, li.hao305@sanechips.com.cn, 
	wu.yong11@sanechips.com.cn, tan.hu@zte.com.cn, jia.yunxiang@zte.com.cn, 
	dai.hualiang@zte.com.cn, liu.wenhong35@zte.com.cn, xue.lei1@zte.com.cn, 
	jin.qi@zte.com.cn, liu.qingtao2@zte.com.cn, ye.zhihao1@zte.com.cn, 
	lv.yating@zte.com.cn, he.yilin@zte.com.cn, song.yuna@zte.com.cn
Content-Type: text/plain; charset="UTF-8"

Hi Cheng,

Thanks for your feedback.

> Why does the patch remove 64-bit access ? We suggest that adding two 32-bit
> accesses support as an optional workaround while preserving the existing 64-bit
> access, rather than removing them.
>
The ratified RISC-V IOMMU specification [1] is the authoritative source
of architectural requirements and should take precedence over any
subsequent interpretations.

Chapter 6 explicitly states:

 > Whether an 8-byte access to an IOMMU register is single-copy atomic is
 > UNSPECIFIED.

Section 7.1 also explicitly permits software to access 64-bit registers
using 32-bit accesses. As Ved pointed out in [2], the choice of access
width belongs to software.

 From a driver perspective, correctness must take precedence over potential
performance optimizations. The generic driver should remain correct under
the minimum guarantees provided by the ratified specification.

 > The two 32-bit accesses should be a KCONFIG option or vendor specific
 > switch. ARM added a workaround for two 32-bit accesses rather than
 > removing native 64-bit access [3].

The ARM example you referenced addresses a specific hardware erratum.

I would also like to clarify that this patch adopts an access mechanism
explicitly defined by the ratified specification. I therefore do not
consider it an erratum workaround.

We have already discussed this extensively in previous review rounds
[4][5]. In fact, my v1 patch included the Kconfig option you suggested.
It was subsequently dropped following community feedback in favor of a
common access mechanism suitable for a generic kernel.

As previously discussed, the affected registers are primarily accessed
during initialization and configuration, outside performance-critical
paths.

Given this, what concrete benefit would justify maintaining two separate
MMIO access paths in the generic driver?

If you have observed any functional or performance regressions with v3,
please share your comparative test results.

I believe the current approach provides a reasonable compatibility
baseline for the generic driver. You are certainly welcome to submit a
follow-up optimization for native 64-bit accesses on top of this
baseline if there is a measurable benefit on your hardware.

[1] https://docs.riscv.org/reference/iommu/
[2]
https://github.com/riscv-non-isa/riscv-iommu/issues/765#issuecomment-4742941894
[3] https://lore.kernel.org/all/20200715070649.18733-3-tn@semihalf.com/
[4]
https://lore.kernel.org/linux-riscv/20260615064855.90316-1-zhangzhanpeng.jasper@bytedance.com/T/
[5]
https://lore.kernel.org/linux-riscv/20260713122903.9458-1-zhangzhanpeng.jasper@bytedance.com/T/

Regards,
Zhanpeng
