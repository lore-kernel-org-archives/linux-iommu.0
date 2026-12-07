Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631110;
	b=CURELx1u6qXJRD2f7jIFYaxtyCXT9AgJ7WFW8OpeGjWgY+XJpXAc7qKiZnp7EqamyHni
	 fZfogAT4uE2LGTHHXEjsIqOp8O25ToEMPLVmdZi1ZBuc/Q28MP+sqOSLblI3lvni58HR1
	 MX45l8g/Qa21ySElAkmOY78b/QkuiW6Fqj+nz4bqGwKCrwkG6Kc3jcrZ9HsX7OiWyE0z+
	 2neUc+/Ds3vUQ9BU+H8R/Lh670BOpCS6LjLrJkB7p8b4inY8jH5O1dQA4LNXtuwE0+V/6
	 U2ZTxIshMrWJC++aFQ2sHwooEEba9CHy7jr2Wf+VCj+YpD7qY3WnYp/qpyvrxOnsX8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631110;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oOsvBrmoAGs3maZ3OmFRr1/7bZ8UqiT65mhLFPcmkwA=;
	b=BzIviersCPp0mnMTWW0q4Y7Ysg5qrOTAnDvCek69+XAKpRNzlmzfU5nGPlV+cpkEO3CU
	 iDpj5kd+wHERSFSV6gkBYtlrnlm/XYjhcMoszRS8TgvE4i0QY0vxwP2/yTn9QCBteNhaT
	 Sm1MOEGpKpST3251tQPSS84hUuntnFLBkH05clVzvf4ePJ5OtkRcyEk9jsvTeQGGqZJWT
	 QNVt26+aKOECGoTx6xtMoazBrTZTn3LeYuwbuttsGv379u3aQy2VrQZfJspiwj68aDno1
	 2hr3DFWj4Sisc2Eyarmlvj0WNOPXdajdfIscbeQ/nm6eJChLCA0zD+pKyIelirbqMRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/+z8NW/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A989C606A31D;
	Mon,  7 Dec 2026 08:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/+z8NW/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36A181F00936;
	Mon,  7 Dec 2026 08:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631110;
	bh=oOsvBrmoAGs3maZ3OmFRr1/7bZ8UqiT65mhLFPcmkwA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L/+z8NW/M9hffgUttC+RLdhAaLXfov6SkD3Qd9LYZpOyVBCpbJ3+VtLJz2fJMYY7S
	 43qTFn45ODCKAr8QIFd1HrygqpVKv0xz2NY1mJFhDJPRIdJihsGEXDazhxVVje3D9b
	 fFFDnO1QRU2NQaF91Vas1KG6x1K4uYs43IqPD9sZU0Nm7o278WGGENlfIfWgvI0D07
	 EP9iGhKZgo26mP+sfC7hsmJYjtW5h3gKE7QhmiCiHh7YJ2f6NriJuGtwTwVBGYz7Fd
	 zQMhYiF0NhOPABlLkQDwsIeXha2rjmO1HJoUYpdz1KX7OQFRM7sWoALAqT1n+A/VH8
	 3bl/LQytvynlw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaTp3-00000007AyE-3rlt;
	Mon, 07 Dec 2026 09:11:45 +0100
Date: Mon, 7 Dec 2026 09:11:45 +0100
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
Subject: Re: [PATCH v5 04/33] USB: serial: Register USB drivers with their
 owning module
Message-ID: <axZqQY8bMV_-exyY@hovoldconsulting.com>
References: <20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com>
 <20261203-device-trust-core-v5-4-485cc6eddd46@nvidia.com>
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
In-Reply-To: <20261203-device-trust-core-v5-4-485cc6eddd46@nvidia.com>

On Thu, Dec 03, 2026 at 02:03:26PM +0200, Leon Romanovsky wrote:
> From: Leon Romanovsky <leonro@nvidia.com>
> 
> The USB-serial core allocates each USB driver on behalf of its serial
> module, which deregisters and frees it during module exit. Registering
> through usb_register() instead identifies the USB-serial core as its
> owner, so a module reference does not retain the driver's allocation.

The change itself is fine (and restores the original intent) but there's
no mention of this patch in the change log and not clear from this
commit message why you want to fix it now (e.g. as nothing takes a
module reference until later in this series).

Note that this will also affect the async_probe module parameter which
will now control both the USB driver and the USB serial driver.

Also it seems most of the findings in this series are LLM-assisted but I
couldn't find any mention of how you used LLMs or links to Sashiko
reports etc.

> Pass the serial module's owner and KBUILD_MODNAME to usb_register_driver().
> Keep the module name separate from the USB driver name so built-in drivers
> also link to the correct module.
> 
> Fixes: 68e24113457e ("USB: serial: rework usb_serial_register/deregister_drivers()")
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> ---
>  drivers/usb/serial/usb-serial.c | 4 +++-
>  include/linux/usb/serial.h      | 4 +++-
>  2 files changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
> index 4a19621f08ba..ccbd0875339a 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c
> @@ -1513,6 +1513,7 @@ static void usb_serial_deregister(struct usb_serial_driver *device)
>   * @serial_drivers: NULL-terminated array of pointers to drivers to be registered
>   * @owner: owning module
>   * @name: name of the usb_driver for this set of @serial_drivers
> + * @mod_name: name of the module containing the serial drivers
>   * @id_table: list of all devices this @serial_drivers set binds to
>   *
>   * Registers all the drivers in the @serial_drivers array, and dynamically
> @@ -1520,6 +1521,7 @@ static void usb_serial_deregister(struct usb_serial_driver *device)
>   */
>  int __usb_serial_register_drivers(struct usb_serial_driver *const serial_drivers[],
>  				  struct module *owner, const char *name,
> +				  const char *mod_name,

Please keep owner and mod_name together here.

>  				  const struct usb_device_id *id_table)
>  {
>  	int rc;

Johan
