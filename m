Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414135;
	b=gapVICBuwrhYi2Zw3gLmkbX+jxzAKx4540I3yh0NDSLdmZapEIVrBHTwfe6hEk7NSgTj
	 YGdCG/aG5acw4gLmJUsYTPn7ZgG8QPJXk4ZqnKDRUs/s6ZQzvov+Gjibynyc8F/usfBnf
	 wnK1hyAmateuqmD6vCkWFcRKYrrc12vc+eh5oLWMlI7A4UZMOBYM1j+rWF2UufPynyPv5
	 iH7fqs5Zcha+mkdozKvDrPjJ5G++Pkb2Yo2dLvhY8yF+Y5w8IRDbQi60x3fri4v+N2Ho7
	 LEoGqomq4IV33ydpDmcKrGByUT6X1b5wHjox9N4OCVL6x1M6bY6TIA/ywZ4i8GkENSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
	b=kcpk+fIJ+SoaNdJh/S4zrA4VvPf3m1CAoGNlLMaOCD8k1JJ+rt4ZQHpwVBfp4UoxY+jm
	 JP0ZknxfF5hVbDpvH8U382uGYYymdAHLMYL5GU2VpJHrqjO2Vbn5MUnU8D3N6KS6RKlEh
	 zSalWIlAJbfFgL8dhsvkAlrDoAK+OLzEpzvzHqrbpZahqvDY8acVy3teBZ7VSSMaG6eFG
	 +fio5SOmv/gIOWHADt47wsMMD0+8SCPzvy+VffLXsHSSSy/PNR794pNaQG8g+aNzwc1+x
	 GYRh26VO6+ZH/L0ZDtQ8u5xNYxO4H97Udx6Q2H0XXitdrcTVth2kq3dSIgjxzeSjbtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pBk6jTx0;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEE3606A32D
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 23:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BEE3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pBk6jTx0
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso43312075e9.3
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 15:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798414132; x=1799018932; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=pBk6jTx08oy5TDtUtRn87q6b5gncU8a7FpqWog+3N2hPM18jqeUsNTu5MuWONdkySY
         Cm96r4ft7FJ5VH4r17568YTm0FfL71wDtMgx3Z6iIN9Xfg9ExTDNcUf9PW1HyGUhhLCT
         vMyGXm+mwVC747ZHQImksdXPCC0cNCf9+MplkG4MyIJdRXDRxqoLjXwr/cg+5YZu3m0+
         mWxmRC+ZTpOqG0/yMSof4KQ/F3Ovo3UQxs44fRt1GV5/lR2PweItg4iNuDEy1BK0U7Ru
         gL+uDTIgb1LtHHi6A5PkuD+FnfQ5RcsJWhVWctCv3Dj6lR4HQq8Zte6GZapuP6Q5BlcV
         +faA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414132; x=1799018932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=zLsTqhMDfEA1CcSuxLVxENgieQy1K45xYQfEOBFi5Mm2adBjLJMLoAzmyvJTKTKvkx
         XCmh7ts38/MJYV1ojqpUkNAiUUlXd9qAgfDOlz/cU5TVMA69KbNgn9LRtp6P2hqUnPRV
         5jn7e0UoSZmc2MrGSvLZNb4s7P72vmUDIcidwpZPOewnqReM/5dkqlyNJ1GPyModjks+
         ag4pQ6bhfxAy/grVeaW2Z1vRYbNBvaswacZKwf7LFkSmq/L7SktuwX73T/vYMt1j8A6C
         9Y4l2NRLbGVAQdoFO1Zn1YsZPaFclrz0qwtZKkz1hH9S1ZBa9kNKYiPzaM/fc32BXIZD
         /Jnw==
X-Forwarded-Encrypted: i=1; AL+hErHOEISPftOWxKh4BrLxRVSAZqadaNXJF9fGySdYldpe1+uvhz7oegXGs1IzQsUN0IBorI8F9g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjfi1YVmj5w5hgfXZVMrXH21QK8LLDSi0VpqmXuzZAwp6riXmX
	VfpznFndQ4mGaXJ/B78FPer5tQ6ucn0et33AkOw95vj5tRftcvgraiwBZi7lcNIgpD8=
X-Gm-Gg: AZFdTZcKH16me7AkIgawjKeV4LaUwwpTsksFuLlMHmISUN1EYGS09dTqFo5SaN/nyFv
	CUjpIVrOwcpsGWh34iRXzZoIQihP2P8wlvu4HX899ZxwKYiG3jUpnAnQ0JmXKImg2XZavvchuqP
	eg7rzPkWlREdRL/kYm0uncaXUjLS8u6JUtpMPbxoABKZpWFCG6Ma4nRTMsbkntmp3wxJh6rESEm
	WEEw21/fxLmNeKVDE79wyVAUTC6SZALnDCU5mpWtYWUpGZbVgdEiTQ8UeUll6/wpcxhBxyAuw9F
	wj+5m/kY7PDoOFo3s63/LH87YRpVUOBhpd+uZLrmbUvKgnp60oTCp1jEY0OmNYdgvTw+ycMzzJ+
	gR0MNU3cP0gmQeJT6obweZZ4hC19qJeUK4EcsSNjtEd4L+ZLAqPLOacKI+FzDXnPpk8iW4LmPDG
	DPhCNnfTfaVVipxITg0opckE8JgOGdqfcQDzq1ykmnKKXYR8zLW1O5I/Kpmq3q2dBPzulHQ/2s6
	SzjQ5XOmVGCf7gaO3BdmLkob9xQ/JXgyPzV2u9X4D1vN2uoXsobj0M2qP72vGuTcd8qPJ04zZbo
	zdFSZDt94QOZFY5AVV9fWjm15QqErd4T2TddY/fM6irRLuyLpUshVAHO
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr321719065e9.17.1798414132459;
        Sun, 27 Dec 2026 15:28:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm679831845e9.7.2026.12.27.15.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:51 -0800 (PST)
Date: Mon, 28 Dec 2026 00:28:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org, 
	vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, 
	iweiny@kernel.org, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org, 
	oleksandr_tyshchenko@epam.com, baohua@kernel.org, xiaqinxin@huawei.com, 
	m.szyprowski@samsung.com, robin.murphy@arm.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, xen-devel@lists.xenproject.org, 
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Message-ID: <azGentFhSLAJfC2u@monoceros>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="j26xmhfaemxtynzb"
Content-Disposition: inline
In-Reply-To: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>


--j26xmhfaemxtynzb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
MIME-Version: 1.0

Hello Danilo,

On Sun, Dec 27, 2026 at 11:26:24PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
> >   driver core: fix allow_driver_override in the workaround comment
> >   docs: driver-model: document driver_override restrictions
> >   nvdimm: ramdax: Allow untainted use of driver_override
> >   gpio: aggregator: Allow untainted use of driver_override
> >   bus: simple-pm-bus: Allow untainted use of driver_override
> >   vdpa: Allow untainted use of driver_override
> >   xen/pciback: Allow untainted use of driver_override
> >   dma-mapping: benchmark: Allow untainted use of driver_override
> >   driver core: Add device_driver_override_excludes()
> >   spi: Fix driver matching for devices created via new_device
>=20
> I'd like to include this in a -fixes PR to Linus before -rc1, please let =
me know
> if there are any concerns.

I didn't review the individual drivers in detail, but on a quick glance
they all seem reasonable. I wonder how you found those.

Acked-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Thanks for cleaning up behind me
Uwe

--j26xmhfaemxtynzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxnywACgkQj4D7WH0S
/k4f1ggAoC9dnuiuePZB2XhwQBFNFsKm/FaQX7PZkLSunESW9i2PY9o4wKRg0CPS
nv374b3YqjFUiUyfm2G6BGi+C7z7cYwBg+/LrEIE1LS4xPUx3zeXA1Xq81X54zr+
nvcL4VWl4RickU9PF1RtCbPfKnNSElJBVw/PM2wYZ6rwQyoDhG0Lv27LtFbWDV3e
kBe/80426VymlyLkYPY7VpCY1blBeDfUxAgPMk5eN9f6L/WCRBjR+wRVvsJraYeG
ls2sS9Oic2BVgylzcuoTMYp5bItLKARYAN8+2ZTF9HnNTUyNTF7rYiqrB6bcSG6x
8gq3PmT8eacfRWSbFDWRbMh9MK2g8w==
=GZ3Q
-----END PGP SIGNATURE-----

--j26xmhfaemxtynzb--
