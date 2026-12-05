Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464057;
	b=gTejHMlEev+eOICDnQbez66axCuouI9CuPQxj2G3VHnETDsc1tmDR43TPVb74SaONi2U
	 QBDaE0HWKe5MOgG1kI0he2GXrd+rsTGSr7WPAFpbIvPyE5GbXoTVhpzl4q2wwyowz96CU
	 aBwHNyHoWZS8GffdpB7/Spgad3dijb5KRkZ7+nFB49DF4auqAr1xRpARBLgDwsrNA/YS/
	 Hwz5NHPsfsSX9f1GvxPzbB7Z5cUprmG0EJEIA9kA2UUscE84ASt/3z0f0NHmPb4tEmluF
	 aeYNONqcU1Ha+8P+1X+EdvU2Sg7GHwFQbZNYGyvwOK6TIu2lUpf1xnHJjxGAOLxDvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
	b=BTiyPrM839GqW2HtMZq6bouv06Q/eAeZGhePjrSbWC1djHfdw/SbK2Gi7uWgd3IyIsv2
	 QLXkZ16V/86sGOATIzC0UtEky74zc4cO2JZznHeFJsbHCM9BcOV6eyg1AVIB8WF9+ATjb
	 WI+D/7rsGEPIWBtDxLmcmteoHo8negulPTjXoq23wh6kmepJkU/UtBjVoEfhu9pFfewPd
	 PzInbiAIEqBS/Rvm32gAqooCKXiRAyLAdTf5PRSgW6fNM5Z2Cj9DeHvm3kn7ARw6RmrcU
	 1gtzGScChzHFdHhPUkDQxHKevKu/+IM5ZX6My75/DyOUeoNYmcAgBgdobFTgGfL0kLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Y2Bi6srU;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4222B606A330
	for <iommu@lists.linux.dev>; Sat,  5 Dec 2026 09:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4222B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Y2Bi6srU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so13602175e9.3
        for <iommu@lists.linux.dev>; Sat, 05 Dec 2026 01:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796464056; x=1797068856; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
        b=Y2Bi6srUKUEYIIyTJLvZhQRvb6oWzLyqBxpZN6/zg5jgyDIYcxGWflcDGBFLutyU9q
         jBP2pjy+5M37MRE4qZ5G89J/xSBB6HFCLxBWKdzjjoKzV2XFpCT1AA6KlEmPNJ0AJEhc
         r3mDbgXKSorbnOQSsUpSHRmW6l5ci3BAMgIBZYI+HPjUCh9AAoed5IEDbd9F5wHSTQ1V
         5iDKwNsUwkslz4fIdinnzfExqI4HN66E9MNVfuSmEq0CR0BHzWGDnx1ICmcORWmRDgVL
         SiBgEyMr9MONGESy60H9jBwWr5nXiWzVJIXQPLuLCdxtfXtCN9uGLlcUVMJ3XwM4tuOA
         S6ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464056; x=1797068856;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
        b=V8IMgogGyB5MZrbpnIghOPHbW9E6IqcaffhLvJZhYfiFIG5fRcNZmj7MLyX/ENSaIU
         i5gSW02lvHgZ+rEk8J+9PaibOrdzg9dZQLwc2VywkmeNIz1ta27/a0tEy4rd2ueQ06Ur
         fuXR/7B/d7htpFR8vNA/ph/RjNhjhI5pHlq6h1NN4Y8LuJwUrEKundfPknXuHyoTiTbn
         GjiOEFoXt8CXjHXa7G60VZTTpgavI2kteOP2/X00mVnk8c8nAQeRS/XbFdAv0axqL6dJ
         Bbvy/o85KVrItnpGwbzs2KMczYCaAKK4wpCpCA9TXrjejMOJsIl5iyygCmBN+B9clXLE
         XJZg==
X-Forwarded-Encrypted: i=1; AL+hErHvbvto/Ye6WlWLM/liXEkgCZd4nVdwp/B5kiUGVO085gCvmti/q50EbPzB6aVR+LBqpaKYsw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8E8EuJwZbUi93A3aW+y/LzX2JfSX6gHcl51gtUpdrgR1zbwUsS
	MIII/t4FMQ8OVe6Qmt6vrS9I9xms8ntVYRi+GRHFk1xsfoAQU7tm3QvTIj//jB/Kobw=
X-Gm-Gg: AZFdTZfn5nD5GBj+0pSTVZVB5dkp0lIMMT4MPwVR7CyIZrd/Vib3DumMhwilfkNegr4
	7rO6eR2NneJ2wa+w/2MYlbPQl0FnpiZsrRJ4np/EL1SYf96eazBGFWywMEDLI5rrei2DktPnR08
	CJQ2B5VpC+WMSoBrRvNuNz7xgySHEgMxKV1vi/EREJt57x1aC8TMm9AW4VNr6YKXENrU0dnjq9K
	ohbFlsaKHKJZBUSVJDjZo9dycF1lEEW+jVK/CPRz1S2Qc/UKPCvsAZ+FeljYBD2p0DPp1sh59u2
	xCsqw8AhvwPsAEpdZ9J6sxQ65zwp30ItXxSIoYBwokV7rr495KXqiAmh72/cWrTDpn/DNnxXgU3
	/YfnCFRlsg6mXojkJ04e6hd3lWWnXUgg3jO72MtNzOib+MIi1jkiQlIWU9dcJwfvK9VyDpUtYM9
	ex7tDf3KlBQfsil+mXsfRDC+KLT1i/Yg78nzZqVGanNysV9d7/exnv1MCrRyq3NReJxlfxo1Kdr
	Xn3Sq/XqFmpXAUjq66IN3dxeDrA3e3Ox8wY5VQ7Y4vPHunqe+4oO5E2y1pvv21ayBN5VkQWzFLP
	wvMzjS8uTxs306DzOsZ8+k88YKN45swctg==
X-Received: by 2002:a05:600c:1d05:b0:4bb:6823:3d3c with SMTP id 5b1f17b1804b1-4bbeb8d2315mr92040435e9.20.1796464055648;
        Sat, 05 Dec 2026 01:47:35 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00daf7fsm234548425e9.13.2026.12.05.01.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:47:34 -0800 (PST)
Date: Sat, 5 Dec 2026 10:47:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Sven Schnelle <svens@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Hendrik Brueckner <brueckner@linux.ibm.com>, 
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: Re: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
Message-ID: <axPcb4_Z6UJIBf2d@monoceros>
References: <20261204144529.960326-1-svens@linux.ibm.com>
 <20261204144529.960326-4-svens@linux.ibm.com>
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
	protocol="application/pgp-signature"; boundary="rr645amwjien2dq5"
Content-Disposition: inline
In-Reply-To: <20261204144529.960326-4-svens@linux.ibm.com>


--rr645amwjien2dq5
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
MIME-Version: 1.0

Hello,

On Fri, Dec 04, 2026 at 03:45:29PM +0100, Sven Schnelle wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides acpi_device_id and
of_device_id, so please don't include <linux/mod_devicetable.h>. I want
to remove the latter and so appreciate every driver that doesn't
introduce a use. (And for your motivation: <linux/mod_devicetable.h>
pulls in several definitions that your driver doesn't need and thus
introduces useless build dependencies.)

> [...]
> +static const struct of_device_id platform_accel_of_match[] = {
> +	{ .compatible = "ibm,platform-accel-v1.0-cpacf", .data = &platform_accel_dev_cpacf },
> +	{ .compatible = "ibm,platform-accel-v1.0-dfltcc", .data = &platform_accel_dev_dfltcc },
> +	{},
> +};
> +MODULE_DEVICE_TABLE(of, platform_accel_of_match);
> +
> +#if IS_ENABLED(CONFIG_ACPI)

Is this still how things are done? I thought these tables are supposed
to be used unconditionally nowadays.

> +static const struct acpi_device_id platform_accel_acpi_match[] = {
> +	{ "IBM077A", (kernel_ulong_t)&platform_accel_dev_cpacf },
> +	{ "IBM077B", (kernel_ulong_t)&platform_accel_dev_dfltcc },
> +	{},

Please use named initializers and drop the trailing comma after the list
terminator. Also note that { } is more common than {}. (Also applies to
the of_device_id array above.)

> +};
> +MODULE_DEVICE_TABLE(acpi, platform_accel_acpi_match);
> +#endif
> +
> +static struct platform_driver platform_accel_driver = {
> +	.probe = platform_accel_probe,
> +	.remove = platform_accel_remove,
> +	.driver = {
> +		.name = "platform-accel",
> +		.of_match_table = platform_accel_of_match,
> +#if IS_ENABLED(CONFIG_ACPI)
> +		.acpi_match_table = ACPI_PTR(platform_accel_acpi_match),
> +#endif
> +	},
> +};
> +

That empty line is unusual.

> +module_platform_driver(platform_accel_driver);
> +
> +MODULE_AUTHOR("IBM Corporation");
> +MODULE_DESCRIPTION("IBM s390 ARM acceleration platform driver");
> +MODULE_LICENSE("GPL");

Best regards
Uwe

--rr645amwjien2dq5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsT3bIACgkQj4D7WH0S
/k77DQgAidO6W9UkrESMHAXz9GEbm/3CciN+xIkmLzO7eMJE2Cwf2ORuJ5W/BDpe
v8gL+5kmIvoKovgZot4NPZr6kI7QKxjxKejo/bbvNuhkWgEsVccO1OCASqbODmTj
c+sEwRIwT0XV3wP83vB6OYqDqXRZjtPj1AlrLwpGXy/mbmbSQ5Fde6FT6D4gt0Ay
GK9p5AOxnTia4mcaNvJXS/lIp0blyAsTvh59DmzX6/vAlFLonsj5f14k1yIvatgL
cO9A4p2GNhGvQXhsqy3YiFB3hZOkJp0uXQh31z+EIiWLG+jfIbX2ub1V4/mvBtYI
Nxh+yoNAPjJ+S8y9rmaxt/Eg6fACGw==
=7z5B
-----END PGP SIGNATURE-----

--rr645amwjien2dq5--
