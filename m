Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630463;
	b=de4d6K4qr6Kt/LRSuiH4caNLUwCQOprxPxQlN9JP2VfFM9s++v6+4tSOiNr7RN2Sld1v
	 9ydnkJ05hoNKy5WtJXlS3U1Vls5bbNQyddWNc/sUcGYXdUNZL7b1Up0yoGCwlYNduOuJu
	 C8qXNgEwrMY66wRqvR1sV9b2U7g8hIixBTcsIlLKjFZ6ecuywcJJBuY4/BFo2wC0JTtbe
	 538wTKXBUw0zc4t8dr59CfXUt40T08JrGJE/kxSpYKUR3ChsT14O8vRkcTg+kUv7oDTFM
	 LBrugzBjTZxf3PqoLJML9ezWxeADv8hj+Z0YVB/QxbnzaQKr0SkRdhmVbQHU/YLvBRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630463;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jZhZFCATpEQ57zw/BZv5yQnPw6NU27Hn/DO2vmK6ebA=;
	b=PVvPeVrzbEHJa8IYRnbvUm+N4IvRbKadReYCwTrPAWcVg+kp3Ef95+EB7d84HIEogPTp
	 g7YfG+uTjkoLSGwyMtTfX0cp5CIDhK76kqin0A267Fq8ek5JdHPu3amRLXa/kylFBD33P
	 rd0SFp7x+vxtrIO3ePL99WX2luduiXJL2Sr5qVDl8JkPJ5jzaDUQOEqY8sVpRLNzZf0g4
	 ZaMJFAJdKhblzXhP5aks5h8hc9xVZWcNvt31YLHuPt7WV8Gup//I7iI8n9c8U/RxoKb7W
	 LpO+ZIrOtAREnX8CJBQOUgzyEgBDnrkNuZnVYpvUxOwecRAZkj2/le+f7BlqHaAbODA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ok+luNUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F52606A31F;
	Mon,  7 Dec 2026 08:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ok+luNUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9861A1F0093B;
	Mon,  7 Dec 2026 08:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630462;
	bh=jZhZFCATpEQ57zw/BZv5yQnPw6NU27Hn/DO2vmK6ebA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ok+luNUEomW8lOuco+y1sISrNXOhO89JKjSQX4kkKj0bQ9w1rhRQaTiiaHavw50uw
	 /GlEVKvDgYl+EgRLkEo2LJRUJI4rJQix+RXV5Y8fnNxiUGj6elmjY48Lh/4hlPlRJp
	 hBdFgs1v3Y+xm/+wB571LabkfH+fm5OOkflWYC3gP5S211c1Mqkw3O/CBR3QzdCvOA
	 IpyDrJBd9X9wpvYWj74lzh5gLMXVSnTnEdvYGGnhuhO3q6Gnp/C9AN40KRKWfEbj1H
	 dcjxP1HSgoTSyD7ukw3HXJTiW/Qm2Cuv2yaAPWGzHVGjx7szWaN3WNCaAEEcbYCayI
	 NFM50S2hjwvLw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaTec-00000007AqC-09U0;
	Mon, 07 Dec 2026 09:00:58 +0100
Date: Mon, 7 Dec 2026 09:00:58 +0100
From: Johan Hovold <johan@kernel.org>
To: Leon Romanovsky <leon@kernel.org>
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
Message-ID: <axZnukR7a9XCpXm5@hovoldconsulting.com>
References: <20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com>
 <20261203-device-trust-core-v5-10-485cc6eddd46@nvidia.com>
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
In-Reply-To: <20261203-device-trust-core-v5-10-485cc6eddd46@nvidia.com>

On Thu, Dec 03, 2026 at 02:03:32PM +0200, Leon Romanovsky wrote:
> From: Leon Romanovsky <leonro@nvidia.com>
> 
> A successful CDC-ACM control probe can claim its data interface before
> registration. If data registration fails, cleanup can race with module
> unload when no tty is open:
> 
> Thread A (cleanup)                            Thread B (unload)
> 
> usb_driver_release_refused_claim(data)

This function is not added until later in this series so this
commit message does not make much sense as it stands.

>  usb_unbind_interface(data)
>   acm_disconnect(data)
>    usb_driver_release_interface(control)
>     device_release_driver(control)
>      device_release_driver_internal()
>       __device_release_driver()
>        klist_remove() [last bound interface]
>                                               delete_module()
>                                                acm_exit()
>                                                 usb_deregister()
>                                                  driver_unregister()
>                                                   bus_remove_driver()
>                                                    driver_detach()
>                                                     [empty list]
>                                                free_module()
>    [resumes in freed acm_disconnect()]
>    tty_port_put()
> 
> The empty list lets unload skip the USB device lock and free the module
> before the callback returns. Hold a module reference through registration
> or cleanup, preparing for the cleanup added next.
> 
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>

Johan
