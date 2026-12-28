Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452635;
	b=AcvKCQryALcIqPLaQH++GszFdrLjATioVGyrOjyWVyhHmyZ7F/Ti3PDPAAnNWoHkOno4
	 dAJ66Hpju00PukuOl//zYtsnfQuUt+8nbfP4kiqhCPbZoxid/b6c1PqstiPNnHY01uv6V
	 3RB0o6Nx/3tcLlyR4tcQmtdAnoe5Ujt5NH6cpMBWMfFs1zI8PgTfRVPOCfd0Bs6HllkES
	 yrdcfKyVIedX3b1iTvRegYky7K4M5/3JkwTJ4lqpECtsHCcrkzDsGinpWeDvDzlFG778F
	 /Dik576IGDDGAnaJY+xYRswB+qeu4KwbvdNLHOYJK5MSgS3xav2L60GzosZIzKt4Ylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452635;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=F5YiuAEPylJyy70jTmTklwq0J8fven0Lk7xTQi5eQEo=;
	b=BbGLTFq6Pzc75v6hLHPiclXvFLcerf6jrVf+xpafOiIWngThQtB0cfZkgMr0e+XumkzK
	 jHgi4RCD3i5YWbo0OY/HyWqI1CGUOgGUfG4NK7Nq/gsUjfDdp5vdhJ4ggIXjPqecUsM0x
	 DWepj+Yudksdkh479ftr17cE1MceY0wl485/iv4lGSG6d+fPWRB20BrxOlBzoukkxPdEf
	 Eq0OiJCbuijwylO4Z+rPEGqDDoDk/90VkD77LwGA0I9/BTiS6XcMVpCxYFRdYTHnsr5Ko
	 pQG0wF9alXiDRS93YvPkU8wHft5+SPEjC2VdQEnJ5oUbnL6XYXuEgsfuDNd5XZW4+Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="flO/Q+BR";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FD2606A682
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 10:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FD2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=flO/Q+BR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798452633;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F5YiuAEPylJyy70jTmTklwq0J8fven0Lk7xTQi5eQEo=;
	b=flO/Q+BRC3Av4MqMyRLcckXncrX/wjPINYn4Z4g9izF+4waaEnZUmLQBOFw40SO+nXp0Uc
	i9p2nDXpGrkKMOiKc5Ietr/8VIHoBKDIm344l6QFSiegfYoXFwsi4WavkryorB61qUBJJF
	Ph5vLZPRZoYzAp1k6vaXIuAKUI/4V9k=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-581-TfDDrMxaO2eA79mB2_PucQ-1; Mon, 28 Dec 2026 10:10:31 +0000
X-MC-Unique: TfDDrMxaO2eA79mB2_PucQ-1
X-Mimecast-MFC-AGG-ID: TfDDrMxaO2eA79mB2_PucQ_1798452630
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4efb08a84ffso3279834f8f.2
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 02:10:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452630; x=1799057430;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F5YiuAEPylJyy70jTmTklwq0J8fven0Lk7xTQi5eQEo=;
        b=OO9MOZBTufc5Wm/J7dpEeL4r/wYemeNDQZYSoG0eLHKetHn8z13vaJX9OWLZ9hOIxQ
         IcEhlyez97qGnZ/XP+hqdnV56d9Jyi/pBasOVrAkgrZzAqS5Vc8cKq43ES+LZu9MUnqt
         3LrneWg5YXahwzd1NwcWc/dvxn5+AmRrAZewaRztBXAh5QokVXzFd9aAWW0nKWS2zAwh
         Jo7QblESdQzIkGrZI1v/RlWnwCDpAEghfRFax//ulW1ipNQwCn7uVLR4y8X+C0W4NLiF
         rhiAw4HhXJvAbysklHiMG2CryZKusqaSb4CstfMXavnYE2kdD+GdxifWBX2MwPqI9I28
         qkoA==
X-Forwarded-Encrypted: i=1; AL+hErG2FAu9XPGDgTfWx7ZTst9RheShsh4IToV2Vf0MfAy5CaaNJTc2+VHhZtfyI/zZIBrMK5eywA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEm6ovDvkfaKCmkM80axd5FDYPb2gRAuUOt01esXpCt05ntLhkS
	KgMp0ZMaqekMT3edUJNrP+UcNXwPJVSPom0R+mNc4+iEjtXV8gkyE9wAOXqRbnJb+COXQQeILfz
	Ac5hE1S4TrQEnnCyeghcXvtjeGLNwrNcHiSZhTqiIl2XnOA9uVPcylfzG
X-Gm-Gg: AZFdTZeosTcpazTrxzmVUcQMIKobl23WeMsJ/KKzYeQZ6vXXOZW3X0MDFv0QV9pqZK1
	UzeDMeT5+Fh1iJq1bUvKYEpJCgbFj5OJOzx/qzg5IQkjeKGJVKPF9Y1tGGEVjX9K86Fr2jSovro
	RGndZx+5Lp9mHd/CdwYfXA4TswguBySmVOYTu6ppJmaF0ZYTb5NTNhPNjlcW1APr/Jais0hBHwn
	gF1LtUhi+b9ZOZpnUUYX1D26RBq819YkrbbdtrOI2s37NKLMKn1PF0OrY2jMYCQABDe3um2IAlF
	WL8l9tApJlqz+lamVnrS53jOwbsPoAcCiF0iXUv8XYayTE8KrDpiXxASKl9rwc9OsLfgC2TbsVU
	/jaVoZV+kULZZzPpEYxnUB1Tl0xnC91ZpOUbxdbBm1qHyNUWw75/4Yg==
X-Received: by 2002:a5d:5e81:0:b0:4f1:6d25:71c8 with SMTP id ffacd0b85a97d-4f16d2572femr2469995f8f.34.1798452630152;
        Mon, 28 Dec 2026 02:10:30 -0800 (PST)
X-Received: by 2002:a5d:5e81:0:b0:4f1:6d25:71c8 with SMTP id ffacd0b85a97d-4f16d2572femr2469958f8f.34.1798452629717;
        Mon, 28 Dec 2026 02:10:29 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm52161122f8f.27.2026.12.28.02.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:10:28 -0800 (PST)
Date: Mon, 28 Dec 2026 05:10:26 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: jpb@kernel.org, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com,
	eric.auger@redhat.com, virtualization@lists.linux.dev,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/virtio: bound the probe-property walk to the probe
 buffer
Message-ID: <20261228050958-mutt-send-email-mst@kernel.org>
References: <sashiko-outbox-163970@kernel.org>
 <20261008102653.1084996-1-yhlee@isslab.korea.ac.kr>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261008102653.1084996-1-yhlee@isslab.korea.ac.kr>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 4m8_ZuKSPzHMCh2ZXeXssP11gqScwDZSS5AmltEGFB4_1798452630
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Oct 08, 2026 at 07:26:53PM +0900, Yehyeong Lee wrote:
> Thanks for the review.  Both points are the same concern: an unaligned property
> making mem->start and mem->end unaligned.
> 
> This is pre-existing.  viommu_add_resv_mem() already performed the le64_to_cpu()
> reads of mem->start and mem->end before this patch; the patch only adds the
> bounds check in the walk and moves the existing length check ahead of those
> reads, so it neither introduces nor widens the unaligned access.
> 
> And it does not fault on the architectures that build this driver.  VIRTIO_IOMMU
> depends on (ARM64 || X86) (drivers/iommu/Kconfig), and both select
> HAVE_EFFICIENT_UNALIGNED_ACCESS and read unaligned normal memory without
> trapping.  I tested this on x86-64: with the RESV_MEM property forced to an odd
> offset so mem->start and mem->end are misaligned, the values are read back
> correctly with no alignment fault, both with and without this patch (I have not
> run the same on arm64).  The 8-byte property alignment is a device-side
> requirement; the driver does not need to rely on it, since an unaligned property
> is still read correctly here.
> 
> If you would prefer the parser to be alignment-safe regardless, for instance for
> a UBSAN_ALIGNMENT build, I can convert the device-provided reads to
> get_unaligned_le64() as a follow-up.
> 
> Thanks,
> Yehyeong

Sure, pls go ahead.

-- 
MST
