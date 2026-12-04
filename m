Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416459;
	b=hCtVBp2sgLTPFbqB6i7rWnb1dYRHg1veeY1tNIjVdN6BdAH0nBxBkBtnF7kcx5F/YFMa
	 9/4pPqG0tVzLAN6jzlYkdF4NfUBmbdSBp+dxKRE0XAFokLlqQ6BkKLKix2x66mYiNtCeq
	 X+CIs1f3BKFd62y43LcaTpcoNi5nOBPGwfUpZoIRUoEW/wegdYire6Dc027pmTXHDG3bP
	 pXqsVWiUdaStF7zKhc61J/bTGTtS5o8wJcCefAIGF5EaFLPQlnXDzPzbP4jDTAwEQL0Df
	 dBsKuMe2DLpbpdu3DBlztd7UZvirNfLkB+j+ngmD27uKlcjsmM5gB3t89PVfgo00wjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416459;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8d1ZxnYAR2ghzydCsREk/je5bSQWOIWEi3rIS4x2ya0=;
	b=Rql2UvDXJbpV2Sop6RqxDHxQWvnztX9YgdKvu3kVkDLOa7pm8EhKzp0loy8aakwrFw7R
	 hcCV1uHtrvfg+YvWhL40fJTDMZFvvTnNEv4yf7Kf8deEWm7k7Uud1cpLD4HwWXuZe69n7
	 5L4k/M8T7uJysHzs07iML4Xu+wn8Z3p2AQRwbVc7jusVjgph5/fZCGzsv/OjGYFS7KVQi
	 azKrV/Pm80qyZPa+KS5wTW1RiVZwjcxlzjogi7kJPnB3/0zCJlfHdTTPEwLKO0XOE+wPW
	 1TNKOIw5I+7H70yqJhYin1yjKAX0iPMLcwYilbltvtY7Xzrk4398Eu3SIm2MQ2nc7xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OpN9UFxo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC889606A322;
	Fri,  4 Dec 2026 20:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OpN9UFxo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4DD1F00A20;
	Fri,  4 Dec 2026 20:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796416458;
	bh=8d1ZxnYAR2ghzydCsREk/je5bSQWOIWEi3rIS4x2ya0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OpN9UFxoofDsBK+cbGQogLZQckqu5j49OzQ2u3+z8oalamejdk8eJLD84DVcS0MCW
	 74qESQyJPvci4iyv8Ja6fAm+/af3dmm75mkKIcpn2B+NQH/SFBsh30MNMqtU/WS5N1
	 3lxbiCu3jfS1yAtuPmwcgxW4PppOTZNMeFqsV1+E=
Date: Sat, 5 Dec 2026 05:34:13 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Leon Romanovsky <leon@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	Chris Lu <chris.lu@mediatek.com>, Mans Rullgard <mans@mansr.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Cornelia Huck <cornelia.huck@de.ibm.com>,
	Andrew Morton <akpm@osdl.org>, Jeff Garzik <jeff@garzik.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Dan Williams <djbw@kernel.org>, Lukas Wunner <lukas@wunner.de>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-coco@lists.linux.dev,
	Alexey Kardashevskiy <aik@amd.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Greg Kroah-Hartman <gregkh@suse.de>, linux-sound@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>, Takashi Iwai <tiwai@suse.de>
Subject: Re: [PATCH v5 00/33] driver core: Authorize device trust before
 driver binding
Message-ID: <2026120528-unsigned-carnage-fa75@gregkh>
References: <20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com>

On Thu, Dec 03, 2026 at 02:03:22PM +0200, Leon Romanovsky wrote:
> Device trust policies need to precede driver setup, including manual
> attachment, so userspace can authorize devices before they operate.
> 
> This series introduces device trust policy, authorization, and lifetime
> commitment. Authorization does not reconfigure ATS capabilities or replace
> IOMMU domains selected during discovery and further ATS and IOMMU integration
> will follow in a separate series.
> 
> The table below tries to summarize the possible kernel command line
> options and system behavior after that:

<snip>

As many/most of these patches (or at least the start of the series),
deal with USB locking issues, let me go take those patches now, through
the USB tree, so that you can build on top of them for later releases.
That way we can get this work into 7.5-rc1 and then we can go and argue
policy and naming and the like for the rest of the series, and you
aren't having to juggle USB stuff around.

Sound good?  I can make you a named/tagged branch for this as well
(which I probably should anyway...)

thanks,

greg k-h
