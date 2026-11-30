Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037224;
	b=ewDVHvzTtwuRhhmpRV7dzHTvsTV9Q5b2oXu08vSemVpF2JoUPbJuyQAaWLGnOkluQwzO
	 cMVQTRfqTCnjRvAlRRbBkxjIBT+9aK67Lb5CfNhZTaE9j6wUBfEdLO2/DuWhogBYWyZ/m
	 MTt98FCDzxNc/g+DuElmRzFSNFhB4y5ArUb75Q9KYiv3cO/nX4CvDNaWynaZ1MnRgB218
	 m1wRIAFw0E4nIbbWdBt9uPKBTQyJh/w2+Lc54Ckzv77NIPV6emdYx654/4MvfYBCSdzpM
	 nSwsvkox4tGrK1+4XplkuQ8352ButzCMKAfRjuma/S0ga/+qYih/ZXya5gayLmPB6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=Zz5icKJdSOg7K3/EAQbeXYNq8TynY/a0+TrFc4xiUZc=;
	b=PZZaUeworRpNcQZpOCqno6Yk9VmJSNEvKs9C8w5oyR34ZP+/Pb0loPJmZuvAdqUMUso8
	 /HqzvF1YT2dRHUT1TR4ZNHoOGxAXLYTR9vnX4U2Ekp+zQ3XV1zMn79e1XN1p+2IJ6RgAn
	 V3SqijL0DB7QdZZDsZP+LIE4S4WIcseMPH3/FI2ylyb9hHY9FQQJJAyrnLTvGjjv6r1WS
	 Fw374Vwwz9knImJ4u1sXxFqKBAvhWFzj4SUuZaWCD4kN34Yq0dD5/m0sR/79maplHwyoe
	 04NP5zZTRYm+vIz7PG6fyvsQYcT8V9lYVInBOi3v8fAE6+QDekl2UtRJxyX68xHG87w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOOrUx4W;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1A0606A325
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 11:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE1A0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOOrUx4W
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so8015559f8f.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 03:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037222; x=1796642022; darn=lists.linux.dev;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zz5icKJdSOg7K3/EAQbeXYNq8TynY/a0+TrFc4xiUZc=;
        b=IOOrUx4WbKuAeqx0A/428wYD318Ffeq9lHRe6DUwXSCG+w6zDXLVHsOxHwRLVgROS5
         lZpLyxzZkeHrVJa29tCJu7cKX3CnDWHhIHPe9NoUyMuZu6kk7J4W+eRdAnmx8Mk3X4a2
         SWheALVVkiKo6uKdnp6SxDJvtWr1xK1Kg3QGZqR1NLeKv03OqGfC/uvOy6kV4OVerROy
         HWnotnZnW0GzHets9DIVoghL1pCK1pWDatfHgEITaG3WkX3yMp++pEj6yyIkT38A6c+n
         LTitAWwFfCbGgj6mPcWUknbpwQ/u9pD+I+Fj6I0tXFQmD0pYvWFjqJZ0tInB3FpR3eFj
         ZB+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037222; x=1796642022;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zz5icKJdSOg7K3/EAQbeXYNq8TynY/a0+TrFc4xiUZc=;
        b=QPJtQigtEcGqeSJy8FWyBVbM4MUi5N1FunlU8qfuZb5XhCmvTlXDR6tWvrj7Tuinv4
         bI01xqweJQ4UKbxVLHlwEkJ+pdWwpKp2onqSdMipRZF2GliqnLjPlZPG2nA8T0Q4X7Z9
         kYcuea646LurncNk9D8+UR7FNfj4BsmvCw6QFDsmdjWK48s5B6b7s9x7R2YI9Vf+lx95
         qfLNBJmnba5xsKxT/5w6kLtZcGtfZSD0DZv+/3UGNlf8SRHqv+7ssgkXWhMC+qwVnYvm
         ikaYU+NOJQv72atX6xfLyCKzjd+JyxHAConsIG/Io/O0RtV9F4GzOX4RXdjb1sXJ1OQ+
         pYLg==
X-Forwarded-Encrypted: i=1; AL+hErHE0gp4CpmE1oM5b/PGo+1weK+mN8/Mfu3X4/uqriPe+3A79j+d1c/2j2ZSESLRjKIGr7Sk5w==@lists.linux.dev
X-Gm-Message-State: APuU4Z/8uYOQgXAZsU12wvjpclVWDNNQXRrr5AphnLNhdO3gsaUT49us
	uWdXqDQc37U30ZxIbY6OYQTBgwt3qo4P6VpfeWVeYzSZv5em+H0LDIw=
X-Gm-Gg: AZFdTZce6b5FrviaMUho3WUlmVI+iqQOAQIR5lbnM0dfU0Dg9vc6FJGxJ+hUY63/BXS
	UuEpnbClpyh7aeB1jmB5dD0dVt/KuZErOHEJTkqXiXMKSOKnEQiSe9Cxq6NQeoF9+tezJFbZxhr
	iJgz5HZBIEMUUO1aNFM+Qsa4HCWhbuTOwbddt4OSoMVZDX7BgeyFCtsfzHwNuGM6AIVP/N9CVmS
	SFDK+lHgxnnTVnBbjR/uQwLtXvdDaZ4tArqE2VAEeEI9KAyNzG4nPnvMMIbnX38y2RvKoY4DRGB
	6V0EqVg0Q6tJVj0j9pXeLikMMZ6hZpML5ahvfrIbXr4oCB3VIGqUiQdvhJs0yN/v558PFwJWGVQ
	VMNweD5FXgpUbQLr1gRbahl/eqn9eu+RO3L4ZIdE+m8kqO7WNdNtAAlWytCCCUlJlrEVkRyMgt/
	OfJ05Fu4smxczxPWiXdCEUB+ZKtir8s9IjRqhs9dGfmsbxAwSfJaDls9ynieoYpY8ZKSk5G25Cc
	loCSXsHfBo4GEGGRvQtxK+ByLBcuQgdwVMXs2KXUWudUQv9zBCZY4//oaKypnBvZMtS04gVILjR
	nf1PxmO6Jvs6KkcyHODcXGucKzYCX+V+vjvJ2ItFA3J2XJ9YLpOXPlFAl2kKfobNR0UnNgqEO2d
	YfYeZNA==
X-Received: by 2002:a05:6000:1a8f:b0:499:978:251a with SMTP id ffacd0b85a97d-4abb5db73d6mr67750701f8f.54.1796037222011;
        Mon, 30 Nov 2026 03:13:42 -0800 (PST)
Received: from smtpclient.apple ([151.35.252.201])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm70131340f8f.59.2026.11.30.03.13.39
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:13:41 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20261130020431.487169-1-gahing@gahingwoo.com>
Date: Mon, 30 Nov 2026 12:13:29 +0100
Cc: Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Lucas Tanure <tanure@linux.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev,
 dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Content-Transfer-Encoding: 7bit
Message-Id: <9FA73405-B940-488F-8070-8243C3FC012A@gmail.com>
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <20261129100436.290926-1-gahing@gahingwoo.com>
 <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
 <1c5a8286-d61f-4c7c-b2ff-33aac9018abe@rock-chips.com>
 <20261130020431.487169-1-gahing@gahingwoo.com>
To: Jiaxing Hu <gahing@gahingwoo.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Chaoyi, Jiaxing,

Chaoyi wrote:
> Why not just use iommu_map() to establish a 1:1 mapping?

I tried that on the ROCK 5B+ with v7.4-rc4. It gets rid of the errors
here, but it takes two mappings.

The stall timeouts at 0.23 s come before the DRM driver has a domain.
The VOP is in the default DMA domain by then. So there are two changes:

1. rockchip-iommu: .get_resv_regions = iommu_dma_get_resv_regions, so
   the core maps into the default domain a reserved-memory region that
   the VOP points at with memory-region and that names the VOP in
   iommu-addresses;
2. rockchip_drm_init_iommu(): map the same direct regions 1:1 in the
   DRM domain and reserve them in the drm_mm, before the first attach.

To test them I added a node for the EDK2 buffer to the board DTS by
hand (0xe6810000, 2560x1440x4). Boots with rk_iommu errors:

                             fbdev client off   fbdev client on
 plain v7.4-rc4              10 of 10           -
 1+2, node removed           7 of 8             -
 1 only, node                0 of 2             2 of 2
 1+2, node                   0 of 6             0 of 2

"Client off" is drm_client_lib.active=, where the first modeset is the
compositor's. With the client on and only patch 1, the timeouts at
0.23 s are gone, but the VOP faults on the firmware buffer at the fbdev
modeset, 0.39 to 0.40 s:

 rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810400 of type read

and again at 14 to 15 s, together with the two timeouts. So the second
mapping is needed, and the window is still being read long after the
first modeset. I have not looked at why patch 1 alone is enough with
the client off, and I do not know why one of the eight boots without
the node was clean. With the node and both patches the picture stayed
on the TV through the boot, with no black screen.

Jiaxing wrote:
> On EFI boots the address would have to come from screen_info

As far as I can tell there is none to read on this board. It boots
EDK2, then GRUB with a DTB loaded by GRUB, and no efifb or simpledrm
comes up, with the TV on or off. I have not found out why. So here the
node would have to be written by the firmware, and I only know the
address for this one mode.

> the 1:1 mapping has to outlive the initial modeset

I keep it until the domain is freed.

Still open: the VOP bindings do not allow memory-region; with
IOMMU_DMA=n (32-bit ARM) both changes do nothing; and only the first
VOP is asked for its regions, which is wrong for RK3399. If this is the
direction you want, I can fix those and send the two as an RFC with a
binding patch. I have not tested with the clk sync_state series.

The two patches were written with Claude (Anthropic). I ran the boots
above on my board and checked the logs quoted here.

Francesco
