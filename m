Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798830646;
	b=F/HzxRUjFllI3h0OGkXogV0aDkxnh9w7JTq9zNPJJGEOBC08w/pHK2CUJ7dSj0rq4uXB
	 zpHB+GbAF9on+Z12AWMWAKKcByDQXyDFeCOOTHRBpU9DdarXpRH9tqcxAcUFwHoCOUy4r
	 UPEGf+oRnN+rhxZaCDyrL4EqLp0R9pMB5DiP1WQUtU1Ffl6wDm5+tfUvpcRCY8sj8mnBq
	 A+tQ7ToeI5ZNWD5PPWcsaZyiKWEUjN8GbW9LKOQPGIGsy0C0gnE4TXCoDt1l92s7x0AO0
	 MwgvCnLcFsZX4+24f9JtUm3ezexS4rpY6Ymn0w8ntqFEYIgyl3t09jUfshk6XSSRJfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830646;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=;
	b=Mjt+nYbbpkLzMKAAcIm/Nm2H6SImFPoUiKgu30n3JI9kKOPZqpVy7Q4kglu1DPTm/5mS
	 KH7Gws0i0wUCvOuUMv23RgPE+VrSMoScbTHV3xDgkUieSFw25zhe4q96qOa0Q6qHk7VLx
	 QirKp01iOiBMEM0W+2YVgq4PR3pe92I0jg3Ck5KUZ5RsI3kgEscEVXUJKmzirG1ohmVeJ
	 dnmr2yBk9FSWBXi0Iz6VtzbZN/0fHqY/lvbuoRx18cqGyKX3jr8BKpIAqWto7+t/T4xsm
	 X60aoRAmawnGJheCAcn4Fr9U0vMaEE9QgkqEn81j3Jf55myyGJav/DY/gl7NaUB2Ezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=MPDlQqc6;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NtEjQ06h;
	arc=none smtp.remote-ip=23.251.234.53
Received: from e234-53.smtp-out.ap-northeast-1.amazonses.com (e234-53.smtp-out.ap-northeast-1.amazonses.com [23.251.234.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C00F606A683
	for <iommu@lists.linux.dev>; Fri,  1 Jan 2027 19:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C00F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=MPDlQqc6;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NtEjQ06h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798830639;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=;
	b=MPDlQqc6MD0dntF5lvFAd4hxzUNniyoIbgSCBZqxTZ2FTj51b3SAI0clxI0uo8nk
	1sv1uvGvmEjl/UR/0gNTOgpoa3YFvphm4TVbvhqi8omGjdu8zmwy3W8NYwt2QNo5IAl
	kpH/nkFI90y1zd0SfY6BlyxgfdWFqKFa2V05xW/k=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798830639;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=;
	b=NtEjQ06hxOffJYJ1Re+kNYDNyEqN1TnzgeivODmB9nflLy9LUiYI3Qz+tRMOLkl3
	e8S8Wh7ZbdzqBcEmsRW48lPBwqfjx8bovtNI5eTtEUMRga6uNqldOHZdxyDXT0VH6h+
	Rr8B60NEwh7bzvaP5ugp+f9A0ERFzV1Im3z+Y46o=
In-Reply-To: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Chia-I Wu <olvaffe@gmail.com>
Cc: sumit.garg@oss.qualcomm.com, andersson@kernel.org, 
	konradybcio@kernel.org, abelvesa@kernel.org, 
	robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, srini@kernel.org, ekansh.gupta@oss.qualcomm.com, 
	arnd@arndb.de, gregkh@linuxfoundation.org, 
	mathieu.poirier@linaro.org, linux-arm-msm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu
 passthrough
Message-ID: <010601a2d2a94960-0b77614e-59c6-45ce-957e-40a804347e1b-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Fri, 1 Jan 2027 19:10:39 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2027.01.01-23.251.234.53

Hi Chia-I,

I ran into a related case on a Surface Laptop 7 (Snapdragon X Plus).
I boot at EL2 with slbounce, and my local 7.4-based kernel attaches
to the DSPs started by qebspil. As in the X1 WoA overlay after
8ba94ea5c001, the ADSP remoteproc node has no iommus property.

qcom_scm_assign_mem() returned -EINVAL and the ADSP FastRPC channel
kept reopening. I counted 7,308 failures in five seconds. Removing
just the memory-region reference from the ADSP FastRPC node stopped
the loop. Both FastRPC channels bound and the built-in speakers
worked, but this leaves the static Audio PD without a heap.

With qcom,vmids present and no iommus, fastrpc_init_reserved_mem()
still takes the SCM path and never reaches the identity-domain
check in 3/5. Do you know how Linux can tell whether the ADSP can
safely access this heap after the firmware handoff?

I can test on the Surface.

Best regards,
Jizhou Tong
