Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030219;
	b=0wrwG16Eaixyz+BVYUG05kEIUzS0yA1ar6OyXRdxw067D39Xu9l7Zf/efqE/Yz/Lkmah
	 vdjnvteYKTMzFtLc1rV/00pdG7cj2VMk0ocrnC5xg5RPdaX59kgsDDZrCZVxjG3gDX4um
	 5lbsxLSZQ+jfK63FASp2eT4dwfya7uWG1CqAEY/VAvPOaUVdjYOckhjsHywfh7dxRSSPu
	 Sg8vrVbL8Wkv3RDrcwnnPxNs2sk9xK7RoRq2pX2FaK7dqKddnQm9TEs2oTwijnu9/Myxl
	 zvszNtakGN5LEHWSV9xKY4uGVzaUNNALUNMzQlbJB0lXc5UAEvA79NwUHAeexPn7vpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
	b=xeUXFwnp0VnwQNafXoolWS+dsbc1tcecjUOan9BIosRGJmzVp7tojpsvZY9ly3V3rqrI
	 HV9d68Bwc2npgf9OvHpE8+rukEUnkK1XxtX6s7DWqtG1gXqLH+VQgmQ9kkD4Ke2rOn9sc
	 uLmtVOQemGyGpNwCoGWE/QTslERUMSha7INWW+BjcjRvYm1heVVLXMXN2qaGwwxKqlnNP
	 dlo7RHJZ5j6Sq29/sUEoohD2ERadKwNiuSLzbJCkeTf5hvVnJNAjxLTvQwiwDsBQVafKA
	 hTSoplrze4IVNljO3CyfqCfTzsnPUQC7FjK4QUVpJSYtWqFz5hujrnJypSGoouGDtsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+wStTpE;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DBD606A327
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 23:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DBD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+wStTpE
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d28f75d62so230030366b.0
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 15:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030217; x=1797635017; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=C+wStTpEvGVS57iEAmuwi8m6xAmhy+Q1d58urdTxqjd5/2NiIFExTf4ECgP4liQKPp
         O/VEzAr65Dt7vixJ12D9Z6paKR/DoPAYFKuBdqGVFNAo7II+C3g3LFze/DbppVhTnvzl
         1LQRA5XshRm2GhIcySa24m545wzHkMjzb7ifJc3BXnujsfxxKVTlzwRMxvbiSkIvzS0c
         uYx64U7stNAdJfa3LlLEFOo/O/LH0/Xnjl+6Dte4XiUMy81GijkJiKUxv2ycPivYE+wp
         NblyzSgTWyruI2OkP2IItsvNJtuUOKKgVvxIHztKNsQ9ZlxtZJYRkPrA3vr24IdTLXeH
         sbeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030217; x=1797635017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=J0V6HuXFrvtvaH2ucx48dsZls5bBolBL3yVIfI2t6N5wQHbfuaQLh1cN9sZKnGQjZO
         j3Y0NWvUi7xpQefMZW6NSGqAm9WYlBh5pHmM2opjieL7lS+ndaLwjsYdORWxKXgE6Jh2
         NcXNGM4tXhAetL07VQPjMCu0Fp1jAVGI6c9vO+25m8Qo5KFBHYlqgqkTOlX0ym7Wd2Wx
         vJ0pLVJGfoo4sycsjwGH20Tc/iTzUT4AlFn8nCCxdaVhUP2Nrdvz17b7XpLjxYc5WIt4
         UTZfNi0yKj3G3bTqCMqZ76Z7jcbJsVgkxcDQKPTfAMU99zkxKmDypE5T/dUVegFxqCWm
         yoEw==
X-Forwarded-Encrypted: i=1; AL+hErGO2fVSZ99fpkSqT6yOJMNixbJ+P7kTZtoUUw1IrXSCACsLMZHAT2fLoF6AGkBN6MTsF1DHdg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGnPYoQCEb9i2sWHdHuDNoxtOGFKAQNcHWTzPkAowiShxHRHtOX
	j0ktSbGJ2JAP1ZTzbkmSbNa1pBualv/v0DY+gAmfbviNe/qHVmTIh8xA
X-Gm-Gg: AZFdTZdm2Ej62u8vF5W2XCiZ4+rHfqH0m7jFvnD741LeZxllNUv7vghoocOpQOwED8T
	Jp7O4UhTMCH0CMg8kQ6WI29iqafcpcdsYCTMDAOCPIzTBWpt7Md/oML305tegkRjZYCCB8TDvq4
	1j9whV3V0wQZGFSNWzAbKbSCmGEmQq0IeRD8PCRQ1RTvk9/3sakkYfeP1IkFJ6MXag9lClBkQ9/
	1pMNIUNV+L4VstLDdeVyFedhthyIrcQwQdslPbNUKY31/3dq3/dptUKqts+yEApmzE62FJRDMJ1
	iH9G9D8z/HRmYXg6n7WdHhXaOkTqOTBos+Jf6eRHJiGFcRFpzTFF89fa0ldyk64Ib79MwAzwkb2
	CboJ7Ja6J2+KhvZgnDEjJOpjwKYxDY+Ylxj/QrSE6q/9bFKdRJ8UzKfs9xg7lVJOtGtApIdDgOC
	9w6GA1h2nkEAswS0fY+W3RlPeFzU0kgLVgxy7cE7xFiYL0XGKjW5VaJvTjk3xP8/4uJoTWQkUG/
	hC7ZJf0H57e8oZXROUMCjfe0s2GzDHTGpma6V84x1HEBepjWFDl4V3lWzuE2SIL2YGxt/vj/eS5
	UFqGv9cA7unHuL10LCG8rhOj988OHnnTeFy/LygZHJe1vneHPI2637cS92QQEzKZ/6Li0/BcFqw
	=
X-Received: by 2002:a17:907:3f1c:b0:c55:c418:4c30 with SMTP id a640c23a62f3a-c55d1155e7amr295155466b.32.1797030217287;
        Fri, 11 Dec 2026 15:03:37 -0800 (PST)
Received: from lfs508-Zenbook (83-238-211-118.static.ip.netia.com.pl. [83.238.211.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae8b0sm130200966b.55.2026.12.11.15.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:03:35 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: Laurence Oberman <loberman@redhat.com>,
	linux-block@vger.kernel.org,
	linux-ide@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Johnathan Chan <johnathanc@novasilicon.dev>,
	=?UTF-8?q?=C5=A0imon=20Posp=C3=ADchal?= <70sp@protonmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Baolu Lu <baolu.lu@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	David Woodhouse <dwmw2@infradead.org>,
	Will Deacon <will@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Aigeus <info@aigeus.net>,
	regressions@lists.linux.dev,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when integrated graphics is enabled
Date: Sat, 12 Dec 2026 00:03:17 +0100
Message-ID: <20261211230317.809355-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> Since booting with intel_iommu=on,sp_off avoids the problem, disable
> superpages early during boot with a PCI class fixup when a Haswell
> integrated graphics device is present

Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
this patch, booted without sp_off. This is the AHCI case I reported in
https://lore.kernel.org/all/CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com/

The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
superpages"). There were no DMAR faults or ATA errors using the fio
reproducer (30 s, 12 GiB read at 411 MiB/s, err=0) or with a 4 GB
write in 4 MiB blocks (dd bs=4M conv=fsync). Before, large writes on
this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
ext4 corruption.

Tested-by: Łukasz Sobala <lsobala1@gmail.com>

Best,
Łukasz
