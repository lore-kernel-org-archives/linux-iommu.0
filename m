Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398164;
	b=TkQ+pK5dbU8E/PaMwfUEHd4bjbi1bbsVcAhrWcMOluvDW7Hykpd4NjszwJtf51UsY8pm
	 wyUVJ8L+JbKaSOjEJy8tBhrukZ2WCJnOlojYEDxZD95M+Iu37tHVwizS3a63R9G3M89nv
	 RpIxQRN58XcjCTzuRPANEV4E5LDwxCval5lyiNM/i06GUJKlrlhvTSDGwtYUtP3mPZf7X
	 Xw3qwKavufxf26bOOum1UhK8K7Li4mZqrUUzcp5FWaQxGnVIFoDHnrufu03i2P+VBx5gS
	 ZyYqJpXfl9zn8XH8TU5ukLvIFi+fHQUeSnNss4JmzTskYQfGEmdk+muNQKInrvgZTXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398164;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=a7uxaNWy+eOP2ip/k35DvpPmovY252MxGfku3elxnSI=;
	b=VPvhbsMH5J+9laoM29KbjmfNMDNr5ci+pHydsuxASIma90k6jd9o9EmJkcPUjqwXBhzK
	 byq4gjVUMtpt1/ZMsnFq0Hym6L4pk1zx71UQYNdXCp7urf4aCa2Eviqu97B2IPjYycFqN
	 dCY7X2LGjU7gUY0Sj+UqKAF9uK2vvukXff45crHi41ydGBEHDGAcpUP1lw9LszRxivqXR
	 0fFittUQ9C1pVURTW029SQwLT8QxvEoDIW7HOqo1i5OrQCBvCzxb/hr8NpGMTtVDe4nzQ
	 pRbJdS8NanNTR9r8nv8pCsVWf4g33/seV5ZNzI2v98cKWDGG8+WvokhDzfcMXPnphxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=f2P6zHz2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FA6d1V5B;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5B9606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 15:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=f2P6zHz2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FA6d1V5B
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 0D3637A01DB
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:29:22 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 10:29:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796398153;
	 x=1796484553; bh=a7uxaNWy+eOP2ip/k35DvpPmovY252MxGfku3elxnSI=; b=
	f2P6zHz2Ff93DAJfJMdqAxJVNTYmCB798I+M+Yq6MydhzTr7jskpkQbLW02KiGfv
	jLzdq+Bb8lElP5Mj80xoHLWCILWMYdUuTw1lt/H1FDyTSsVrqXFk+3j3sckEDT4r
	5EwTpnu1A9obKAV7PPnHGb+xwQ6UCgURN0X7xdQObY8ZY1y55+HD2w5XsT6MhOCd
	dvVhi3R6wzs4ewxU/qLOAu+ndzT2/HMNKPfkAV3zU92jBopoccUoauN4imw9lIKT
	mDmnbSsIddB9yzcki07/2FOCpa3CW2lOBXm18NOxTWSHZcJ2z8BI4JOdgx3Fv263
	ejcegBiDqJpcDaMcdwlSKg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796398153; x=
	1796484553; bh=a7uxaNWy+eOP2ip/k35DvpPmovY252MxGfku3elxnSI=; b=F
	A6d1V5BkCLSUd4mHFyW5XXO/SbQBuna0Hfier51Q++AzEL6Rp1/tWocA5371ZqJQ
	yshl0rVD+2MtCGm4T7Mcn4oYR/3n99bF3Gbnmq8LxF4n3VuBmXyPsQ8iZRrJy6fa
	PlctLy9i+1dhTlMZ231IaViEph+H6NwXw86kXmBf4ISH9RqMeXB5MLHqbbmFU7Qx
	G499dXgFudBermJc5Rr91nhxVrqTYjvheK7fT2qYYsEXFHs+svpCnON0j3ipTnM+
	fnPNIGnDec2iP1B3UgNZCb43piNyDmo8+7i0h6LgacuiuIawx7YKWkyEb3aHjZ4c
	3WJ0z16SpwbiYWiWiHXNA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796398153; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:UXdamqftFPoTleIMYH+CkVLxezNca5ot3kyyXFxHPtZS4g/
	0Z/RRn1f5hHWswAWAW3tiN/6h4dYNoPUCb6e8/P9Kb63p7s7TGU1wjEVR8FimJ/Q
	Aozc5C/i+3bGT7DfLoNCtlb9Tdv3NALPRCg1LJGqKcQyCyu1jH2kGkZNaVCYJ6By
	wImVhtn3xDkT8CuwZBlr56Va6HyVWlGWvvZj6g3ZoVHMmZvvpBjNUbmk2tTa3t1G
	jdfqxKOdrvqYw8/ljrp+fmqRJZMNntP0ty2LCY+v+y/hlUzKL0hxBN+8pbp8JCmi
	Wr9X05C2ncdyvh9ndHzZwjO7Pg31kBA53vwS8aw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m8yOqn6whhiwuffxuO9252Jdl+Rc+/GFJIvJLXC3pcM=:qrRIUelZv5JjtcBLGC2Av5g31T44+JmXs0FVqH6tM+8=;
X-ME-Sender: <xms:RNwSa_8qWhapkZHSZXz242BFJM6ZTqKXKxjb-MhajhNrnTh9VjVzlw>
    <xme:RNwSa2g8qCdhp5SVbsJouqvJUcM3QDczgvSTw29dTISt-_dkcO64Rv3wKktr3jSvH
    3HR-3h8y-C_VlMSMZReJPfXSxl_NhQ2x3bhmogvApijyWD4gMcVK-O7>
X-ME-Proxy-Cause: dmFkZTG4Aalr/FPjehTOrA/JJ05kUizlbZrUTttsjtyycusOWozqUaSUwDyc2kayHOMAYo
    gtYmF1mVelH6GVL7qeS+HGR/QH9x5AueCOdEuhIXQCpcfbfs1Jfdj/D1r61nfBSc3MXYql
    gT7YU2cPAjHtKpCc+sg+73o+WPdFCyJH7bkQP6yfUI0uUTz6wxpskWEvAxhEPjdVUiNcDw
    7nZNIwvNN3hU/qiq6xZJoWsoGPeuwI7gLcqMWENCXDC6nbqb8thuWbshyxxmQXkwa46R1h
    I4Z7fpRzJgFyCpdgi72TlTd2cINyo/FvEB+nXI1s2enDfN7OPB+tT8YdwC2iu1YBHR+SLq
    3HOvlpIQO+zi+7b6LeK5I4ljGgkTVvGK+R7GWUFXAZz0ha+Z2Axytf8kdKqNNmzLjfge2D
    2NtCAn+VgdsegQHEpZuB0FDKmjvx2pfQQjDvbOiDKqh4D5tdSxTDqYJxPW2hUdZpv9QFS0
    16+hEJcF7ry3BiUNVim0O/NJsysytDkw4JorXDftdrT/H79ZW8OYB/mlWYbtKqpfhavDhf
    QocPVv9ClPmNk3ndGgirtrCb1txWNWPG89XcCq+P/zdRicvGiXELV9TLUXM8/lDYZfE7iC
    bI3c4pvO3TWD1BexDAI4Fl4ImE6NGK4U2GNytEcnbjct4JAmclGW2CHSLmdQ
X-ME-Proxy: <xmx:RtwSa-0ftArz2qwPkWQ41HjhwD1bVvjelF8wlK2XcVR2UJUHZxmsaw>
    <xmx:RtwSa7xegnqYtJGgjPEBOl8u84DNiZmsxOqbKrlc93di9fdzUS1lnQ>
    <xmx:RtwSa9jwrrQfJQRw5qcIWa8p5Mn0LGWzfydioiaYoaat988A0X28ng>
    <xmx:RtwSa6w3Jw9GoNvAgp8gEZLdbBJOLMMO5xM0AjHYHBMj_PZPepuRMw>
    <xmx:SdwSa2ow2U525wpQojIsZKUuA0XeLy87s1bjJD-2szJoBeWjdKtK2BHi>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 257E732A0099; Fri,  4 Dec 2026 10:29:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AIl51u1AkR0c
Date: Fri, 04 Dec 2026 16:28:27 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Sven Schnelle" <svens@linux.ibm.com>, "Marc Zyngier" <maz@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>, "Joerg Roedel" <joro@8bytes.org>,
 "Will Deacon" <will@kernel.org>
Cc: "Robin Murphy" <robin.murphy@arm.com>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Sudeep Holla" <sudeep.holla@kernel.org>, "Ard Biesheuvel" <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>,
 "Hendrik Brueckner" <brueckner@linux.ibm.com>,
 "Ulrich Weigand" <Ulrich.Weigand@de.ibm.com>, linux-s390@vger.kernel.org
Message-Id: <bd827cbb-534a-4c5a-b4da-d6e126510700@app.fastmail.com>
In-Reply-To: <20261204144529.960326-4-svens@linux.ibm.com>
References: <20261204144529.960326-1-svens@linux.ibm.com>
 <20261204144529.960326-4-svens@linux.ibm.com>
Subject: Re: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 15:45, Sven Schnelle wrote:
> s390 support for ARM guests supports hardware acceleration for
> crypto and other functions. This is implemented by providing a special
> memory region that can be accessed via st64bv0. To allow userspace to
> utilize this functionality, add a driver to map the accelerator memory
> region into the userspace process. Note that the misc device files
> are created with permission 0666 so all userspace processes can use
> the driver without additional configuration.
>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>

Hi Sven,

I noticed a few details:

> +config PLATFORM_ACCEL
> +	tristate "Acceleration driver for arm64"
> +	depends on ARM64
> +	select IOMMU_SVA

CONFIG_IOMMU_SVA depends on CONFIG_IOMMU_SUPPORT, so you need to
make this

      depends on IOMMU_SUPPORT

Ideally it would also be 'depends on ARM64 || COMPILE_TEST' to
give it build test coverage on other architectures, but only
if you can easily make it compile portably.

> +static int platform_accel_mmap(struct file *filep, struct 
> vm_area_struct *vma)

Lorenzo has been going through device drivers to convert the .mmap()
callback to .mmap_prepare(), see https://lore.kernel.org/all/?q=mmap_prepare
for recent patches. It's probably best to do the same thing here.

> +static int platform_accel_probe(struct platform_device *pdev)
> +{
> +	struct platform_accel *dev;
> +	int err;
> +
> +	if (!system_supports_ls64_accdata())
> +		return -ENODEV;

I think the system_supports_ls64_accdata() call is the only compile time
dependency on my "arm64: dynamically enable st64bv0 for SVA" patch,  but it's
not actually a runtime dependency as the hypervisor platform should
only provide the device if it can be used, and the failure mode should
still be fine, as userspace should probably check the hwcap as well.

If you take out this call or open-code the check for ARM64_HAS_LS64_ACCDATA,
the series can be merged independently through another tree.

> +      dev_info(&pdev->dev, "mmio at %pR\n", r);

I'd drop this from the production version, as working drivers are
supposed to be quiet.

> +#if IS_ENABLED(CONFIG_ACPI)
> +static const struct acpi_device_id platform_accel_acpi_match[] = {
> +	{ "IBM077A", (kernel_ulong_t)&platform_accel_dev_cpacf },
> +	{ "IBM077B", (kernel_ulong_t)&platform_accel_dev_dfltcc },
> +	{},
> +};
> +MODULE_DEVICE_TABLE(acpi, platform_accel_acpi_match);
> +#endif

No need for the #if check here

> +#if IS_ENABLED(CONFIG_ACPI)
> +		.acpi_match_table = ACPI_PTR(platform_accel_acpi_match),
> +#endif

or the ACPI_PTR() here, which just duplicates the #if check.
I would just always leave the .acpi_match_table entry and waste
a few bytes of .rodata in favor of readability.

      Arnd
