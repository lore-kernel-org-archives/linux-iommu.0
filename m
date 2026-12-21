Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811676;
	b=5Lzw0jMSqFTVQe0n4/MJNASVBOLQYxGkUYdR40Scwl2piDjynLHqoH6DGRp3X3Av10hA
	 OgkzeZ9niQvlv0ZlO09rAnM8vPhZf+BLqKXhqXcuGyjF9fRYb/xrrVlyeu1b7lNB9UxSj
	 P/g82OOcA+q7CEWr9aNz/gt4ieOggkMEb0sZueg0gIFidwGPCvcdR+6l94f7D/WiWpk/p
	 pOblYEUfC2lMCpB7d/Ai6e0AuBPhUgKYn+fNXZoEaQ13TiC0ACwKZifNJLUFo2CKJR6tH
	 COcda+QuxaESM3P3hg0q3yMi+Kkcc/7pa6MxS25zYrEFyvAf1VvTrWVBf7vJ/Kqa2kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811676;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=HmmS5aXeNxXzx8CdOUaNbD7wMUTcBrGSfmJYDrgG/IN06uD0g42Sd8uSyTBLV4KI9WjM
	 rTT0MfA2Q5P7cTH/vPrUQlepnPWycexJxEx39UN0BjuF0obnpjB6unfkOiK/0qfMhs9Vu
	 J1d7xfeiCpSCdQpXNdQuC4WseiLmqoXkYi1w+Cu6llxSCGud3Hxl3gJsgtNT7VT1+Ddge
	 dbd3SAlqhHXfHUXkh2IsMWaQGlqs04aZbXczTEpT5gXH2TBrMgehG+qW9qjhytylhOy/l
	 eloq5UbtX42mGw+r2eEh2Xs8jLnYN9R3mc4NXqFNfpNJLw4qaYVRBQnaf9i7O8hRbXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JxETi6o9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AA9606A691
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 00:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31AA9606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JxETi6o9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797811675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=JxETi6o9jAgQ2dp0p80m0+/YIWYaRwZnnhJrldVpNa4LqMKkFPmjB8V+bocc+N57RBhzy/
	oZjOpTYwJUI5VMSpQYRNTXQX43hjU8GXR3TJyOfQK+4Q0Ol8wccFqlohvjWTajxZM0Dbw1
	4FVuBkcdABArYmRgaJM/TIjZ6JilAj8=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-443-34bdoOfOPSGtTjZ1WwjjCQ-1; Mon, 21 Dec 2026 00:07:51 +0000
X-MC-Unique: 34bdoOfOPSGtTjZ1WwjjCQ-1
X-Mimecast-MFC-AGG-ID: 34bdoOfOPSGtTjZ1WwjjCQ_1797811670
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bdc05dbf05so3770905e9.2
        for <iommu@lists.linux.dev>; Sun, 20 Dec 2026 16:07:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811670; x=1798416470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=mnT6JAm5ke1JVnUw86DH2h6GeoP8ZDp4nyCd2yyJ+qe8I/vRMFwvLl7+x3ykiYbvbx
         FTE/FXr1lBoj5qdYSHLSLjPkvSBBZBoFBVdR1Q45wNzC1nKQYcaS/ViDuDDGGU0RuBWa
         MjouCpqJm/5baijIO3j/lnciWU5TbhNFLWeTJsh0BEvwbsV+/B3/Nhkyc0845Qy2+BW2
         /uxFJYsyQA9LxZjN5Ca0XkAeAAYKj2MA7ZRsHrqk8OGJXZjl95SUHmPST+mKzyTHdAmq
         3LMrxBHeRu1ndSbOxPO6j6N5TF3Dk6WrCo6Vp+b4K8hXO0vCAitMmiJYLMtLg9nIVX1+
         l+8w==
X-Forwarded-Encrypted: i=1; AL+hErGWEkj/B/CDbsUhAqnSCKthCj+L21mv74AUbgFqaRzNF6usfDbxp9+NNjBs8k8tJPV93K+xjw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGsw69Ob7tnIbjZfgtSLu5eedk4mXQZW6PtzjoMgunb4XTpLkc9
	vAUS/QZjDLmAhkahNyIMtzQdWDDJGOTaTxiOETCZ/rYnGFu8GtCaycSH5jO/jmVD5RDfmlL3Ymm
	RiEVxwOtUuo0edsAxE+zzzB/d2dgJU8pOAVgqFwfKDUs/kyuK31eVFVOV
X-Gm-Gg: AZFdTZd/bzpbsqD7sZQal/afjcXhP/xLmJkYVZ4zKtxQrOr4JBe76JVij3tNtFDbX0P
	pIrOsfF9zZh24uz+Rdh0euL510p8UZjhDzbP/DsIruGzrseUVJjidRCy5r0/lxZS7x8eMGIFWwu
	WBL0NUuYVeWESkpXlC0Wp6bMhyGzhGbSrgzsYITeWvrpVxgdwqagcDtZPOqZsaOG0DwX0rxS9Va
	kBJ/iz7bez6wXZdYJ7JLGlj3sybjII+EuEqWfLg7eL9Vt0INnIWvye+1OXxfD3vx2gA0XAfIUVW
	q9ZrgOsR/SDuo7Ha0s22kkQEsICD1piCHoUXGjUXifsF/tdQdS+ubm8w7NbOoKRHYIjkxN9kWqw
	LQtmvhrO94tZoZ3fXVtsqLLtaCwxOLUJBF+PgRnoFSVRbViQUOenP6A==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75662195e9.6.1797811670206;
        Sun, 20 Dec 2026 16:07:50 -0800 (PST)
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661815e9.6.1797811669748;
        Sun, 20 Dec 2026 16:07:49 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm13427788f8f.33.2026.12.20.16.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:07:47 -0800 (PST)
Date: Sun, 20 Dec 2026 19:07:42 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220190653-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
 <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hyXYJA4i-WpfEQO_4oJEgys6pn2stxZcDhBu18ENuCk_1797811670
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 01:02:39AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> > On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> >> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> >> driver_override so userspace can choose which vDPA driver binds to a
> >> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> >> and the first one to probe successfully binds.
> >> 
> >> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> >> rejects matches via driver_override for both drivers by default.
> >> 
> >> Set .support_driver_override for both drivers to restore explicit driver
> >> selection.
> >> 
> >> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> >> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> >
> > But can actually limit what is the override?
> 
> Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which already
> match all vDPA devices unconditionally in the absence of an override.
> 
> > Because the reason we have these is just so people
> > can bind virtio-vdpa as an option.
> 
> Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDPA
> treats driver_override as a regular uAPI rather than a pure debug mechanism, is
> that correct?

Yes.

> If so, without this patch setting driver_override would either fail, or with
> allow_driver_override in the kernel command line taint the kernel.
> 
> If that is fine, that'd be even better, as I'd like to reduce the use of
> driver_override, and I'm happy to drop the patch. :)

It's not fine.

> > It is not an arbitrary driver.
> 
> The comment in vdpa_dev_match() says
> 
>         /* Currently devices must be supported by all vDPA bus drivers */
> 
> and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
> override.
> 
> Hence, driver_override only restricts which of the otherwise matching drivers
> can bind to a vDPA device.


OK.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

