Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430650;
	b=nqBk5WCefVsuCBWYgh7TXIPNZvKQGbIUFdvcZo6JUtEtuJhiYhpFrMbjUg2o/qPmTb9F
	 8fryidY0FSdhpXG3JS++DQumf9oKsIBm13nllktguKVANNNYjqLAR+mIQrT3/IzsbY+2M
	 YRq6OWO03Vs/DR1nlTgJuFoaTx2i2mIu3K1RGPQ9RrCLlLr1sNcZvD23DDYagWbhx9V9L
	 U93Cq7pL7GtwIhS2W1KKQDmqIIyxNi2TJ3LNzWg94XToIvUQNwwYee+Sj9Yb7cflXVoWt
	 NhWC9Ec2j7aPzAzx4jHQs37s2+8HCe7R/JCTh1jfl9XjWyNc+rolrkgG+ZVGaOWPo4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430650;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wprBSJx0gndlms8CCwEhoK5TFzOr1SuCCPxAMaZo2RU=;
	b=mTvhiBvmlTg3deifjbXyQ/dIarhrRCIhcYPFNZnbFMW0u4jchQI6EtDQhl3ljTBMCLxL
	 9imIJ+rnFM4dhaPYEKxS2Rbv1n83WFG8uJXbg+pjnH5FAgHRoQJ/s3chdt5QxoZSloxUu
	 OfZ4OfRa9gAFOLtxID3jR1pjNx/iJAut9XWx9kUiEVPJRcVwhIlYvqc9p7E8VrGDlk6jH
	 6Jdyyov1qtGfFNLHwCcKt9D1gWBRkHIVbYOrQxK5JA+mAoEIMakpdqvNXEFSlfkI2XF24
	 z0brc1ycDp9hA/x0apvhYj4DZonL7JNUMXK7A+JyhOtIAxQsRldXMadCd1zgHgccgSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3Rhn1Pq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFA5606A31D;
	Wed, 16 Dec 2026 14:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3Rhn1Pq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8441F01565;
	Wed, 16 Dec 2026 14:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430650;
	bh=wprBSJx0gndlms8CCwEhoK5TFzOr1SuCCPxAMaZo2RU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k3Rhn1PqUQO/7181s2tn+MdQO8WMarLsGgM2XXDAJkLgLdWdyKRa5Ae4CGH9eJP/K
	 ek0ngI8rWKSwg5TUjwDVvjCKEefcZUbj7ELhLRk/7No7Fcyc7yxjJF66KNihRES0HO
	 +phwoIg0YtVFTtGdvMDPBvTvWvSji5FifdInVo3oNQJihkZu0Trh502lFP38tjNCbF
	 5oilV+XtcmptelzIZ9uylj8YwPv6HWQNpJKH1mmF4RBbLr/gCQb+e8AJQMwmN5pkCF
	 iiYMRrhOo1LDmP45hIIH8J4AtYQb7UT5Q5oF71rxiOeYBmBlDLYcR4TEcAU1WydeGQ
	 OTUReBAP3uZ9A==
Date: Wed, 16 Dec 2026 16:17:25 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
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
	Eric Dumazet <edumazet@kernel.org>,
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
	Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v5 10/33] USB: Pin modules for unregistered interface
 claims
Message-ID: <20261216141725.GK32164@unreal>
References: <20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com>
 <20261203-device-trust-core-v5-10-485cc6eddd46@nvidia.com>
 <axZnukR7a9XCpXm5@hovoldconsulting.com>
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
In-Reply-To: <axZnukR7a9XCpXm5@hovoldconsulting.com>

On Mon, Dec 07, 2026 at 09:00:58AM +0100, Johan Hovold wrote:
> On Thu, Dec 03, 2026 at 02:03:32PM +0200, Leon Romanovsky wrote:
> > From: Leon Romanovsky <leonro@nvidia.com>
> > 
> > A successful CDC-ACM control probe can claim its data interface before
> > registration. If data registration fails, cleanup can race with module
> > unload when no tty is open:
> > 
> > Thread A (cleanup)                            Thread B (unload)
> > 
> > usb_driver_release_refused_claim(data)
> 
> This function is not added until later in this series so this
> commit message does not make much sense as it stands.

Sure, let's simplify it a little bit.

Thanks
