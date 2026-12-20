Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809430;
	b=Yc/ooVEZhNfOMZMwKuOrdaeQjeZlBPRk1Iiqu+RyWEjJ8iRWrSEBBSO+MlRgt+FQ8vHo
	 YC9p24q/YGSm4Z14MKXc4ONIBKpW6SjyhlRdnn4ZfHi5ek0uC7I4YGT/t+FxjqK2V8ujR
	 jla14+Cq3k+qgADVbTJ3gXR4vHJ/ars8bOfEHmrGmx1iTtvQ5c2cFSkiTprNu8th0azzB
	 +h4itqelEIpdYJ1uLERI/gBeM6Qupe60oluGaR+22ZnN/h2S4lu0adh9LTN18c1ehSxug
	 y2coThvr2EETCeeSybRarS2uQT4Cl/3e7xPkB7nCz4gjvh9PGOi34KjyAkCf9r5re8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809430;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=rD7+V41cUciGx7Ca4D0q+oT/1WYwxcAzf5WWcVCDj5QeAPt/Kyz2lmxmoffrsFUq//zw
	 s69C+ij619fIC9rMq0pVwaVuYNbWOtPg3YH2jLi3OUwcQlyCa19MBmzxASBISqWPEQxPD
	 2OtoZ4ZpSBMIT3E8e95J3sFnl+ZR1xVielXl6bWgvlDAr7Rwo79oOv9e7AKcOtOBi5/tM
	 uZCCe/kCUzLrqdrnd2XrtKfZm1lJ/6bhGUkfLaAsm2FSdKGuR6sxSSXTLq0AOK04ScaW/
	 cntgkMnU2V03hTqjLJ8Fevw0wtVe19TCma4GQdBfilXdF2fnGX2yKHSA2nVWsnX8MoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2UtRlmD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCF1606A332
	for <iommu@lists.linux.dev>; Sun, 20 Dec 2026 23:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCF1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2UtRlmD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797809427;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=N2UtRlmDo/r/DJThtwvcazExFE2CodI/jHGuW6K796hZHZM8ZM6d4KtaD7iuX0HFNQ08Gc
	wFYQJqfDmuUSZYPb9rlcgzOhp5EFJGkraviSX8Ks6+Uil29Tuhm4KNRhwDViur806JxwXp
	AKD+G0Q3+ZvaQpSpQzk49kd78jxGNao=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-680-8DAFNGddPaq05yy6RRYf_A-1; Sun, 20 Dec 2026 23:30:26 +0000
X-MC-Unique: 8DAFNGddPaq05yy6RRYf_A-1
X-Mimecast-MFC-AGG-ID: 8DAFNGddPaq05yy6RRYf_A_1797809425
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdb38a4f5eso8502425e9.1
        for <iommu@lists.linux.dev>; Sun, 20 Dec 2026 15:30:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=HEgzV6k5uz8/E3u+JpSNDZCWcxogE3t0ILhvKbCejm7xK3B4NmGxMwV3pmM4dXIJEn
         Kds1YfbAxsGhfDxtwRj99rNH2FdGjr6djSMUP1qTopkPQ2h78CYNYwPjl6tl5CeowrKY
         lLETXvFane0Hv7Lht/KbAzJk+VLGlNMhsA3phupnXbaI4xrUdeKMMxc9zymNcATlAa2y
         Z5oHWOg+UsY+P3n8m9iqBAOzqeSfjOTqcJxqLwwTgaYLoK0E/9hKWgb1pdfQ21U0J7oi
         vPfSU5Aw7zUxr7/7zSkRMcfXgAYQl6Dbduq9u/FztLTlXE7HmbMLTg27Xjmt4h+0AaUU
         0wNQ==
X-Forwarded-Encrypted: i=1; AL+hErEColE7/LAB+wkFGl1Qsmq9MT3W07MR4djHt1DqIEbv6dQL0wluFe7ehN2zGYmjc57K7nJJTg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE/Twl5IWKVzK3gggd0NuQMlur2tEAMpCilsuDJnYJxc/tamYfK
	XdEft94LV4pJMWtVY9D9MC446KWm7x8XjgTSTyez24ge3bB9Eix0Fty1OFGBxXLgJ0Ht0LS7jpe
	XAk+JFBM4QCi6XfxRvBupogtqOpdwoGONgnf/Obe0m+11ieXvREASqM7f
X-Gm-Gg: AZFdTZe74RnI4OYvAldAdNQOboGwte+2NfOpEnrBYloAl93MN5p12zdlZx9e4pEtFWE
	HcHAZgU96Jl6PLTRLq6AUtm7VMFdILXnfliacCFmnjA/Ou9z2Qu4FQ8IWicKa82VYabT/KPZGTZ
	CutWUKmB0pWV5V5RSApk+9io+uuq4dHpB8cQrSV6Q3MSUen45Ot5GJxOqsGfe4O+gj23dzroi48
	+1C6aqDuxu2a6bB9HaKG4seE7jqI7zV1+RvHGPHMaPJ8a45Ll2MOmo8J9BtZOFTDhj8ie0btYF2
	OO0v7+09R+KACza9TZTbIV9GEUoUOKE94OLi1O1FNbXawzAihVquBmREvHn8IFuqSkbpp0CaKx9
	fMpRxuuqEPTmv4dykg5q0oaUvWu+/TacmBYxJtt8lLqlGQpebuyaT6w==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23282065e9.10.1797809424829;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:30:23 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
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
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: WnI_LuoOfUYuHcMTclO7sfSR_1NwsOGUytr2lfQ_zdA_1797809425
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1
