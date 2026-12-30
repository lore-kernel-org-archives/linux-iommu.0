Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652958;
	b=oFvEWWHmjp12iA0hL5jZmss0z3OXBgW12DMA2ndtJOMErG19fPF8qoqQgDOVVptA3XgT
	 pfvmtctJDRg95lId+fWF/WzKmuNvHtcied4N2GNA8ZcJfsSE8pb3t4vNOZNSvBmQNHNv5
	 8R8gsLf9ET9KBIpEf5X4ivpTVLw2w0X4HnNjCd7G9dCsjh9sHCLaZzXr2r2I7Si/lrPAX
	 ZK6R3lCNza2zlJ4zI/5zON23gE6563XQqFlOAhWV+3z/NL6+Nt13MA6hAnMQSVAYUAjv8
	 aYUnq2u/E7ZWw7hvBV1h5EqN9Xrx0kh+j3vkYsWiHV0ONY/1ZjPwDfxyFfvDfQm6xWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=bFJbyFlXGOmdZqzx1dt3659T/yF07hPbC2RmkrsU01Q=;
	b=T7p3zf0mrNZUF+H5DhmBrw92sRDqK+iSdb7X0+7oS+3pCrV4WQMv/BhuXz6rxPML2vmw
	 TIj9k2EBzNiBemmhuX9anjBb0fWMbTjaBEN2KAiLC0kBRk+LWjo8dK7DgoOtYpwC5/P6H
	 n4DqOW3OyFCJNSVK7t/0ynGOaCr6c+MzO14OPCTbA0T9uPpD1v5ZxgFiusn4cm8s1DTDg
	 y1s2xP1X8XvaK7Ml74mrhxxuOHtI7GK6r7w6tv5An6nTzQODDmCvT/sxL6vAFnzrW4rfE
	 vDdoFlQO+1pMvicYE7RKVVK10OOrE/YMLIP/y7ebuklSByW5VsgegA1XHC22qkfcaUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwBbqucn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629BB606A31F
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 17:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwBbqucn
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so8962635a12.2
        for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 09:49:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798652957; cv=none;
        d=google.com; s=arc-20260327;
        b=OED4mP4GP9/Go6bCvGNsqvJYe5oy71Y2RlOhrl2JE/XNOQENLZSx+sxAVLMnrAy0/H
         Y/iU6hubMtguyaZWUhGwXcPuU0H1NjE1eWxug+CY13mqhba5qyJSncuaChTtUoCQe2eV
         vhtxTt0XXFlJSG7YNPZ74rLDkNGM+E3e6CL+8Z7HK2hs54+NPQYU2bN7EzjVz+Ky9Ipc
         seNopHxnj5AI5VI9IE8ZfNJ67yCMWczVX2AlidxapiWhg1ctxoNZUX9R4oniKs9M+s6G
         llzjmjhNyvXKOkq4KD+xRLPEiOqHAKenvg+YNucDuIKm9AaDC+MYv3YSColuht5cX2ex
         4HFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=bFJbyFlXGOmdZqzx1dt3659T/yF07hPbC2RmkrsU01Q=;
        fh=qR3VQXVegcdGAIFOeV+QId1twGveXTs7Z7KH3dsxKxk=;
        b=pWFCHff/MCeeH7t3QCu31nI8CW4tmGMXiVpUXg975IY8upHNgk1XY0KMXfGvH5g/C8
         XWr9ZT6BDoPhxmQpaT2UlnLboDljqIeeRTMV3MLysieTHOuswWXh/h+8M17ogW3WtgRC
         SjBL2sAqy/dGzgq8m/44pgDChWo5gaxZZva1Ulqqg8ixBt7BRVHpKyOi1m5rUjDY9/Pz
         /nUuymItKyddzcK7SW7xZ82+frJIjKP7L4rEMfspRxHIEncqPWrPIb98B5l2geiP32BH
         v3bYERvU8Eza+PHQswP031N4ITYDnn8HG1czsGTxKhbsmn5do6+5IW0unP7AunHStA1t
         i85A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652957; x=1799257757; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bFJbyFlXGOmdZqzx1dt3659T/yF07hPbC2RmkrsU01Q=;
        b=MwBbqucnJmSIc8inCCB2RuPYIQdlKduaQt0nq//SqzFqlfblPribZ1dr5pNmSYpAvR
         d/uYN5S8HS89mMR8vyRflKj8Nb/Gt9CuecPBfXiPOXlDhae50M5aw7R/fJWGCiAOafV4
         nNdOawf74wxr8lf6x7cgc6KlSBSHy2l9xn8a7b4xQHBMNlQ2WG4DDwntalo7RuwEc5MM
         k7Vgk3idKYvtZ4EVGOfDRcdYJfmTXTr3CjSH+WDVbSjJ1VdhFVEqhHldFLQJku2aBW09
         G3eC4mfCrZdua/CITX67wF+Nf+jGWbOVJ67mJhY46IQvuaN5dW70JiT2kkv1lyj7MIGl
         i7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652957; x=1799257757;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFJbyFlXGOmdZqzx1dt3659T/yF07hPbC2RmkrsU01Q=;
        b=IOEVHt1zXqNz3Y3O/CtYITv4a2rpmiahnLL6gKIrfShhDEWmRCi+9ZGi+nIxMvRfF7
         ZBfUMiPIP87JxeQn5Wjc5G1WydiWJ5cTCHPmpf/bBETB/JKO6PoLfVltOy8ds0pYa3w+
         ueTE1r/IltVQMbp6Otj2zJ8jwYRbaAjCUo3u3cFdrKqVT6zgfQDobTvVC2aOArUVDuf3
         gnQHb9SjyZZJ2UkxPtV4Fr311e8D49t0HCIEG7GxOtmkxM6Y7uxUOAcRKGh1w8ZMvAGG
         iEC1iW+9KF2VGGsw9W1tR069Lmz2EXPI5pFqXpe7P4ppvsSFcBRXDXgb8qlMI+busL3u
         i4ZA==
X-Gm-Message-State: AB4q+uFqRK3UUiFMvFfT26xrGwPrnUIuSlwiKLHi80yYVaQVsCeh0efm
	CW6VXzSnAU5/EDTeIQEtXlWVh0NUDddKjd0yAx/3anrHrNx83/QYoBdTD9HpwBb6hq/1KaKea1O
	3riwzokGctZaenmgCdPJDgFSYhbYaNNoJrK5/
X-Gm-Gg: AZFdTZcYm5+v+nSoxYZyE7Gm/hLyKWJMs7TiHz/FRr+Pr/OXC+dRGPVRWN9thc7Yo8o
	yAPZ118/TbY7KDpgj4iBreCmIhPLlZARRqQAyjjzRZphlpDpuWD1wXjIdTKJivXyLNuSPNFcHfF
	/Dxe4nqfB2aNL7p0pQQfmEmbtatLXei5b+x8IX7HQE7Rs7hu2dD8gjjQmNt6G2ysN49r5IWe1ps
	o1TKS09/Hp2IIOZ9DXZRi72xRdAT/Oy1pqLajcOJbIMPKC+9vIf+TcncQV5sVj/iqa5QpABTXSh
	jUs9M6SLxtSHma78ZotUKdltm7xsNbDvWZ1ywo22nPj2DUd43BAXCL1gsY/ByVkBvWgCgaN/Pqb
	UBMRMd39AMjRtRGi72cgnAbXctUjGrh5C/45d6ELWYLDMBJg9BtjUCxtuMCyr
X-Received: by 2002:a17:907:d312:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c59ea801d97mr1608842666b.16.1798652956628; Wed, 30 Dec 2026
 09:49:16 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: DJCome Helinski <djhelinski10@gmail.com>
Date: Wed, 30 Dec 2026 21:49:05 +0400
X-Gm-Features: Aa3M54q-Flszgxq95TaRq7svv8-HpEWCL7gQUmXZJ6DzLeKOGmGpftAo_UO2yNs
Message-ID: <CAKwVU9Z6+7dWgfRuE4D6yheVczedN6zTBKcfkKvHmjvHRKm9Hg@mail.gmail.com>
Subject: [BUG REPORT] iommu/exynos: Potential UAF/Double-Free in alloc_lv2entry()
To: iommu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi.

I noticed a potential issue in drivers/iommu/exynos-iommu.c (v7.4) inside
the alloc_lv2entry() function:

if (lv1ent_fault(sent)) {
dma_addr_t handle;
sysmmu_pte_t *pent;
bool need_flush_flpd_cache = lv1ent_zero(sent);
pent = kmem_cache_zalloc(lv2table_kmem_cache, GFP_ATOMIC);
BUG_ON((uintptr_t)pent & (LV2TABLE_SIZE - 1));
if (!pent)
return ERR_PTR(-ENOMEM);
exynos_iommu_set_pte(sent, mk_lv1ent_page(virt_to_phys(pent)));
kmemleak_ignore(pent);
*pgcounter = NUM_LV2ENTRIES;
handle = dma_map_single(dma_dev, pent, LV2TABLE_SIZE,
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
