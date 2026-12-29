Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571206;
	b=sUNQVM9amvSHosJrzQXpKSWWdaM1c+dGm2PtSaGdcRZ7H6aOlDeHT2LI7/KVSbpw8LpU
	 CMhqZx9YLIEZ4KeRiY/YzaYCt5wFpK33N0P6qvu71qlZIhw8htdAxt3Do3XQRMQOS+ra1
	 QJsst6BEgltJ4QnV+0wuplAHJk0z9TqtOVn7XZ12UzrhXlo1sOsMK/llhSXzRh47hrGPG
	 TyZVF2OMqt4b6odE+abAvr9dc/Mz9Vp6dKNLPB7mqfod+cSH8FQ7uIZDpqEumK82Lh/b3
	 YAdX8uPK8r4jfR0MmzB+R0wmnsgCGgF2uhFdrJKrd9XxMnBECbBC2OIgAAU7ymu0otA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zK5mmv5wljJeIRZ5IPtcP16eWaJ5JryED5BZhHOJdY4=;
	b=bOeEDEd3LWzgAFSWo6ONGpjzSQ3cD/AT1k7H/JpPEM+EA0IGK3EmmZmSvyRvwkvDzjM4
	 zrL3DF6xIR4R+wDNR7cBbSV9QQJwdT2CJTZSU2ppntSx2U5bfiZFaHVBwLt+0S9H8iUdq
	 1ecOXZXrAw3NGm52YwGqMpG8oVzlZiTfbNwDJTxYvaUI2aOJZ1mlG9YVqDXKlmX77toMg
	 rOCwlNnp8mb0kT2xHXUkc65Eb8CVGdPbEsfawOWX/gbXHcyKtkUotKiHnr9b0H5OWfMQF
	 Mn4i0F6P4xZffHaeYomOj25l5ZLB2jS1qsbzcpjlM1Wlch3EF3+PN2baYD85xedVMIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Na5bCr8V;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BA9606A682
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 19:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BA9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Na5bCr8V
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so2577313a91.1
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 11:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798571206; x=1799176006; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zK5mmv5wljJeIRZ5IPtcP16eWaJ5JryED5BZhHOJdY4=;
        b=Na5bCr8VJ7u6NzLaSQpsykzzF9wnhKsMP60352Rtm4MwSM4dNg5aO/7S4LwliVkciI
         hRoFPPoSUTwWY+84Dx1pIlMlv3wfHlfQvoBm28CLySYjCwg5FgEIWhmHa9kRBktqt7j8
         gzwH8OEO7KgZRyPdYZ89pJbZTifp6IyNZWAgc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571206; x=1799176006;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zK5mmv5wljJeIRZ5IPtcP16eWaJ5JryED5BZhHOJdY4=;
        b=Ln8Y7lEKCxgAPviP7PPuhUR9VTOVtfYt71DbsQObu/ulSDH8gLKC4Ry44P+hnC/RjK
         1Gg5emVWKtPayVzKwEFVmStDteC+VoS9uy6XPQ9pC4F/0ARBToo4HaUkdB84L17QGbqM
         3za9MC2WxZ8c+VJGdojc/KbVEp7zPLD10s4RxSZxXO0g3Rxq28KceWBoiu40p9Akjb9Q
         Xl6shWa7t/j7Y3kfi7o7dYYzrOiRbHA+tm+bDv3Xp1plrZzjlyd+1WIWvetVN/olwChV
         /M/asP+3mHAXQa6ywxDP2OTJhWYdH6cbx1pg8iol9us1eUP7sfrkNzeXHnmI7MKssYhz
         CZOQ==
X-Forwarded-Encrypted: i=1; AL+hErGSL4e6HbkscWF+i2Vr8SY9HSUDVXzNwdFCiiQ2hzRWtNQWgZCRmgxNM0FPbkchVl+UBZIG6A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHj7xcsIg4UVWm/+XjSenEAFFwIr/eK8L9tFdc2O6aNXUxQwhi
	2+zE/s6QjxGciyyuH18jFtf0WmTZhXpvk4psdbuNR1+uIDtt8YVY2nk1qdrNgI8pvw==
X-Gm-Gg: AZFdTZdQ+k8YpPdx4+R51j3bd4rp3Ja90MPKpjpj8Cvk+GcaqUTYl45WJlN6coepA1Q
	TwVyALVNFcIImJCfocrQBAov4iED29/TIR3dogOfCtM4HvBTynM7vc9CDHw8u/+/rHpumQQN1hK
	AG6qIvOMaF7HOwvhSLfzsdv6QD7Pcj/WZzEkVNqSQV5v4jjP45Xuh/vkemWLkv5L0alUqSsx7ks
	vg87gGWORHwbU+gK+ZCaGXHDpR/GhFlvT1XYXMtQwcMSe4PDighps1mDqrFfUlYm6Eyhq+EVUhX
	c2x+kL78W/DVD/IXlquw4lWUNZsV2Ezqb3pVQGRk5P9Ob2ZrtnrG9BNNog93sGKQsbohNA8IIQs
	h94F4qmtR8gUisqnddVwkGnTimpM2mN5pAjR2Un3ydPAwusT9H7ClA20YHjY9cfeKzFqwM9a523
	tSOa0GLFfL1O8194xSR1BleyzbIE0F7k3QW0Q/pLZEBmPmgdk0DftYHtK4bC1IANVbs60xFUcCe
	e0qJKyUHjfUttRIbREbuShM2zwF+5EMzCTmS1sS6+7gmdU7v01oBUTx+SZJCTG9MLUPtDh88Vss
	JQNtDYGpCoV0gp6QneqfVtnB+cbRV2ifmJgZ88argtAqfntK92Mri6SZogaTxy8a07kaMkFtM9F
	To4yT/q20x9Qxt6fEO59L/X0LyQo66sH4K8Hjd9SbNAQGog==
X-Received: by 2002:a17:90b:3803:b0:3bc:e1de:f548 with SMTP id 98e67ed59e1d1-3bce1def966mr873425a91.34.1798571205716;
        Tue, 29 Dec 2026 11:06:45 -0800 (PST)
Received: from ubiquity (c-67-182-156-18.hsd1.wa.comcast.net. [67.182.156.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm3848857a91.3.2026.12.29.11.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:06:45 -0800 (PST)
Date: Tue, 29 Dec 2026 19:06:43 +0000
From: Venkatesh Srinivas <venkateshs@chromium.org>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com,
	iommu@lists.linux.dev, joro@8bytes.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, mingo@redhat.com, pbonzini@redhat.com,
	robin.murphy@arm.com, seanjc@google.com,
	suravee.suthikulpanit@amd.com, tglx@kernel.org,
	vasant.hegde@amd.com, will@kernel.org, x86@kernel.org
Subject: Re: [PATCH v2 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the
 GA log overflows
Message-ID: <azQEw7cpGwQR9Z9M@ubiquity>
References: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>

On Thu, Dec 24, 2026 at 04:07:19PM +0800, Guanghui Feng wrote:
> Register the GA log overflow notifier exported by the AMD IOMMU driver
> to compensate for wakeup notifications discarded on overflow, a gap
> left by commit af47b0a24058 ("iommu/amd: Handle GALog overflows").  A
> single delayed work item on system_dfl_long_wq coalesces overflow
> bursts, and scans are rate-limited to a minimum interval of 100ms
> between admissions under kvm_lock.  That interval separates the starts
> of two granted scans, not an end-to-end bound on wakeup latency.
> 
> The scan walks vm_list under kvm_lock for its whole duration, with no
> allocation and no VM references, and reads the IRR backing page
> directly to wake vCPUs with pending interrupts.  It does not filter on
> blocking state or APICv activation: both checks are racy and a hard
> filter could skip the wakeup this scan exists to recover.  GA log
> overflows are rare, so the long lock hold is acceptable; cond_resched()
> between VMs yields the CPU but not kvm_lock.
> 
> On teardown, unregister the notifier and wait for synchronize_rcu()
> before cancel_delayed_work_sync() so no new work can be queued.
>

FYI - we've hit this bug internally and were cooking a similar patch
patch series [1] to fix it.

Tested your series w/ our internal repro (uses XHCI), it at least does
avoid this problem. Reviewing the patches now.

Thanks,
--
[1]: https://linux-review.googlesource.com/c/linux/kernel/git/torvalds/linux/+/31402
