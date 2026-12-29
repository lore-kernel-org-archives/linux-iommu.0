Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558595;
	b=uTAKI90RtFvjzU2jswxCpxmoJK+Dfw6KZzCZzgO7xK84KQvmNweqIl1cUqs3JeLND85d
	 yJQaymC3q0mUna6/RXZnmUMopZxx1e8emg+jvtezwC/kTUc5llrGFC1VXz8CQb9cYvjye
	 6hIbGWvXR4jDItQGKp+N2Pwm7gMDPlj50OBH3gyHlVmMdfxa8BtnqLYqfRBSqpHWnltMU
	 JqDuNBWBeGZr5tTwbxgOttEuU29COvlP3wj8xWyoDkcMw21uMDCGFLHUuS3mKOFUTVqRl
	 FdXY7v2xQq/NdhOzJB9SHjYNHOhgAlxw3HwxRrcVSVuOG/v2MBAIs5VQrxn/hpB/b3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jl0b7kCcgw6F4sdSOwzDLs5anNrerr34aQu67eMz2sM=;
	b=B3ErCm/3WojPeDYeKyTTq1Qd0cSTyBInSzCy9y6yIaQs4rlBhTVMYaZYqiGjI/vfWEu5
	 Q+vMWASyQ26WbXnK0hHlFMJX5wZ61u/XkH0F3TDckHdv2E9uEAAoY4+bnO7hUbcYrRDZ+
	 F/Pl9V42xeqaLS2WYAmaGwVfEFA1BmtclSHeIwWnYUH/Aq84iDHRRQ/9Rn69SlaQseAcc
	 dF62a0NAds+g9dUqOGH6lqt31M1Zg68fVxJliTx8n7DJHrB2kacQVJ8uSIFWpvmbKW/Nk
	 5oQLfyfkcvJ495zvpMcZ5ujecVbW+sIE+ysrWYLW4yh1HlwT0zihvH3gm+AZURvztuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ho4IiRA2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB7E606A31F
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 15:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ho4IiRA2
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c567aacc198so918853166b.3
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 07:36:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558593; cv=none;
        d=google.com; s=arc-20260327;
        b=JiCgWE3/+rMvsAiXZ333ye6DmOLKwQrh2Nrhf8HHhVMrFbbLU5ArIDGcF7cyZIvtZF
         MHuj0fGvhSsKZB2msoZUPjzFwnHgE7ca622LyQ/1QEQ0xTh6PVonv76OrOqMj3ZdPhIV
         XH4389elb9XD3RC5IBdTIAdA8ow51qBeD0H6KSM9BP5oYzd788/zDVX2H+l2PKVJU1yN
         UkUI5kliGWO38x645rjCGceigLn3cg2aAWs6bkC0H6Yyy75TSyA0vGWUqgkfdSRE2L/W
         Opi08e0oV8+mIOCdmlfv7KrEVgXUaNFzIp9OrV2re7SYCYHOZ4lEzLlcmbv5PCPoWSXC
         ZjkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jl0b7kCcgw6F4sdSOwzDLs5anNrerr34aQu67eMz2sM=;
        fh=qR3VQXVegcdGAIFOeV+QId1twGveXTs7Z7KH3dsxKxk=;
        b=CK3yDHTJRa1mhitRiyiFId3V7KWIeaJp0O9RqUA8Quq33K/4zi+8uTn1pF0DeXLAaz
         4aUE0A7Cx/Sb+uBe0owYnulYaUk40ea3qfu9rv1+m+zpHAvNnS/DTNDyBKeZePGkNDv7
         wt8tppKXlhuyJ4zvEgPYHpHlRGOFlhN2+YXH5c4DpPW4xunG8FiIzwQUkV/FsbfAqqAs
         hFPJ8lZ7OyNODgpI93066WAWWUxCtxxEprPl9pyqfWQcybujf2zsvQwrzNcWBmwB1BzW
         Jc5lnJuXaXq3bv8Tttk7X0Mdu5nf9oi3syezfIPqa4pLLNOVbK2T4nJgiApNRKvVr+h1
         Evvw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558593; x=1799163393; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jl0b7kCcgw6F4sdSOwzDLs5anNrerr34aQu67eMz2sM=;
        b=ho4IiRA2WZbjcy9CISsoxyLrZfsLLq+LG/7MZ9Ty5HciIGJLSmmLEQQalx+rXRI3bZ
         M3Yjcl8M2wGMJa3zEjn8Sq4igTs1pE4V6aDKMC/w4yAomQM5UZS3sf7FnOKtKdxDeWaE
         6NSqoQYErHglaGG3U4uVkg1zga+4R9UAO+YmVCKhKa1XI2se8Hg0p+3cSq7szUTMcwJF
         hE1fmeUxpnYULKEnw6zpD+9uRMBnsz20kbBOvun6BsdyPghTWbmsH+904qhvp0iTLo1v
         6idBgl57zOgPglwbAlKVXQtJFDSK+JlkPIqKjX6KiN4bQB6m776+sbYdLQ2D8sIvaRC+
         7TOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558593; x=1799163393;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jl0b7kCcgw6F4sdSOwzDLs5anNrerr34aQu67eMz2sM=;
        b=o3FX4huudbArt9m4vjWyfirlRRYsE7TOJm3eq+eQTcE9H8MG2pVgRUdR5NtO1wldmO
         Y0GDlEhSouWHM1nr+qMzroU3SEInyj/3fHUUsytICVUCqQKFGLOMdOXGpZxchAl0pEOs
         A7Kvh9mHxT4pjRRSqUuD7uPItTDlZ+Zk8Xy6ri8SXexydwlrqDmL/Gr6I4pIG7WWRMy6
         UJoDca5a7aRxNkG+YFRpfOiGeN2GgWud4+MzoBxDdkKNn3tfUKtZsuDfX6k/djxP8OvX
         QuluaLBHWXNqr0V4gcA5BCBBQXxKmviK7sytfHLlfkBY2j4s8tu8V7Gu7jhxsZ1SONzR
         8dPQ==
X-Gm-Message-State: AB4q+uEAgypDLOUdsmhYgrqNhDm/BuVdLDR+SHLAfoZDBBjVzMvdUxf0
	2QwU1Qvf57Z1tw7gZqhRFbhG/JFpJkFg9oqDp/TwAhE1nSsAOwxrDsF1yLFV5oHIsurKMRSIU+W
	qJPG2vlHABjj3MHXiQIncJ8VOl1USSuCBTg==
X-Gm-Gg: AZFdTZebrV4idg2iWrc2ABLZob+n0gkOdl51aS4cCOIyW4qEe67AUea5nJ1FGgpClil
	S+WWmbcmot1ux8nzSnik0hvDjfcecm8z1SkC/4CPMIyIYQKPbGk+iUNGuFD2/Nvl8oxH0tyZJ5O
	ifwEYCAiCWQk98XlzlJBFWHEfipkvLXybr62jRk2OvXbOw5SnPjv+zRsJ+dmp+NQOTnOwEqVc9N
	am++H83m7BPl5lm2Y6UmpwGuxAJ08UDWRe75l6kToJdB7abV1aa0crl+EXWDP7Uw6RfKPB873J/
	mxzm6qVslkJbSJOLbZ4kVSA0jaktrXicVNBckAnRulZuH/nNuFZP7Rn5og4ED3l9XzKl0LNgo69
	lPrARGp7s3RV2J4Jix2G501t6Ltmg4e83hakVvwBGjhLYsmYZEVcjOguOH0PI
X-Received: by 2002:a17:907:3ccc:b0:c55:f3a0:42f6 with SMTP id
 a640c23a62f3a-c59ea7f8407mr1384899866b.18.1798558593200; Tue, 29 Dec 2026
 07:36:33 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAKwVU9bhvbRFXz0e70q1xbPs=bgWZzpzKKSSrLKraMdgfBC1eA@mail.gmail.com>
In-Reply-To: <CAKwVU9bhvbRFXz0e70q1xbPs=bgWZzpzKKSSrLKraMdgfBC1eA@mail.gmail.com>
From: DJCome Helinski <djhelinski10@gmail.com>
Date: Tue, 29 Dec 2026 19:36:21 +0400
X-Gm-Features: Aa3M54r3M2Iow-poD9cxrs9YZxLjo7G4hb2V696QhkiWwRNQ_Wcoc34OoX_3lys
Message-ID: <CAKwVU9Z7C5xY0ZQP9NtwHPwusLF-QBWVVcVcmcb_jAzQ6w_QPg@mail.gmail.com>
Subject: Fwd: [BUG REPORT] iommu/exynos: Potential UAF/Double-Free in alloc_lv2entry()
To: iommu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

---------- Forwarded message ---------
Kimd=C9=99n: DJCome Helinski <djhelinski10@gmail.com>
Date: B., 27 dek 2026 tarixind=C9=99 17:08
Subject: [BUG REPORT] iommu/exynos: Potential UAF/Double-Free in
alloc_lv2entry()
To: <m.szyprowski@samsung.com>, <joro@8bytes.org>


Hi maintainers,

I noticed a potential issue in drivers/iommu/exynos-iommu.c (v7.4) inside
the alloc_lv2entry() function:

if (lv1ent_fault(sent)) {
dma_addr_t handle;
sysmmu_pte_t *pent;
bool need_flush_flpd_cache =3D lv1ent_zero(sent);
pent =3D kmem_cache_zalloc(lv2table_kmem_cache, GFP_ATOMIC);
BUG_ON((uintptr_t)pent & (LV2TABLE_SIZE - 1));
if (!pent)
return ERR_PTR(-ENOMEM);
exynos_iommu_set_pte(sent, mk_lv1ent_page(virt_to_phys(pent)));
kmemleak_ignore(pent);
*pgcounter =3D NUM_LV2ENTRIES;
handle =3D dma_map_single(dma_dev, pent, LV2TABLE_SIZE,
DMA_TO_DEVICE);
if (dma_mapping_error(dma_dev, handle)) {
kmem_cache_free(lv2table_kmem_cache, pent);
return ERR_PTR(-EADDRINUSE);
}

Here, 'pent' is allocated and its address is written to the 'sent' table
before dma_map_single() is called.

If dma_map_single() fails, 'pent' is freed with kmem_cache_free(), but
the freed address is still kept inside 'sent' (not reset to ZERO_LV2LINK).
Because of this, 'sent' points to freed memory, which can cause a
Use-After-Free later or a Double-Free when the domain is freed.

Maybe we can call exynos_iommu_set_pte() after the dma_mapping_error()
check, or reset 'sent' to ZERO_LV2LINK on failure.

Best Regards
Iman
