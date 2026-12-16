Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429820;
	b=R6/XjCiRn1ecSj0VO0JMvQDN+4p4nfDeAfIgG+61BcuMk1d0+MJmrmpAJ+djLVBffT4f
	 Z703tkaNZOU8IahjNNswx5VeNAXDvQ4ja5CKS9qrKuGtInqgM4pWSRw0Exy6uV25ecHTY
	 CUN1tdJZCBLdYaC+Z3OZJNm8XATc1lDNQ/vOiqKCS3von/zywulPgLbi0ROuU+dFLGZEa
	 Z04CUmxLjOKWEr20ArHeCMPe9iP3Qif81m/RuKoo9wffAk6/4+bYQZ8pfx6s8xduPQeOH
	 1o8/RJHUWAxF0yUHTsFdfxWMg5MD0IjEER+pdKDTuOjX0mk/wEIeoCE/paPVQdroQAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429820;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=efHXiQHs6JqrgGNzdpOLT1t8O8tamlQmB7BZ7cVoOZE=;
	b=SLzQYqb+kqeXH77Lw+hyHu3354pJo2GafTX2ZW74J17YMya23JGJpy6bYFkRN4nmL22X
	 2f0QkJ86x720Gcj7pYFbmhJYFfHYYgGJyAnLWoE0gWF7tB4TK4gB3RhR8PZIhRsIRYESa
	 PSU0S2ZBKjHxuHCkl6EsoS0HDMpseYvsowBngpnK7fWMLOkTSflgACFxvB4P+iTq60u77
	 mEm3R/N9mf8RdwIOr+fI1eAv1cPG3yeJKnLN6r1ywW8R8gJQzcH7gJD4dUp7wZxBGqY0D
	 JehfND00dx/wCLeyCO66gGlfGDU2MR+EPT3UNjyLbrjrdJpbm2C7TUheIaQeTiyfFgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQKRRKip;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A598E606A32D;
	Wed, 16 Dec 2026 14:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQKRRKip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B868B1F01562;
	Wed, 16 Dec 2026 14:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429820;
	bh=efHXiQHs6JqrgGNzdpOLT1t8O8tamlQmB7BZ7cVoOZE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SQKRRKipfhq0xaemVLWJGI2k8WLsSLnKop2PVgFNS/3kXLskFROjnZudl6e7GM/QK
	 xdXQ3VqRaX+1sEmUv8vuyB2Lx/eYrNlRzQqBUomrjs4pbVVS+nzKZY9tFTyRp8LGUC
	 SCUs5AMeCBdoheNI4v3DRNodMiixmv800Ot5C77/iXeTEl6cAEkOdq5CnWHG9UrN8j
	 y4xlsV0p2mn/IrnC3wUg9t5I47EccTrwYC4D9MmZqzQ+ZlnIpcgvnYHv3sk5kvKNz5
	 Jd4eKliIcrxglBuigkxBG+DowXDyiAJVH9RtucdJxl65vfo4IQuID/Doox++jfBK9O
	 YHjAXUPPNiZig==
Date: Wed, 16 Dec 2026 16:03:35 +0200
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
Subject: Re: [PATCH v5 04/33] USB: serial: Register USB drivers with their
 owning module
Message-ID: <20261216140335.GJ32164@unreal>
References: <20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com>
 <20261203-device-trust-core-v5-4-485cc6eddd46@nvidia.com>
 <axZqQY8bMV_-exyY@hovoldconsulting.com>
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
In-Reply-To: <axZqQY8bMV_-exyY@hovoldconsulting.com>

On Mon, Dec 07, 2026 at 09:11:45AM +0100, Johan Hovold wrote:
> On Thu, Dec 03, 2026 at 02:03:26PM +0200, Leon Romanovsky wrote:
> > From: Leon Romanovsky <leonro@nvidia.com>
> > 
> > The USB-serial core allocates each USB driver on behalf of its serial
> > module, which deregisters and frees it during module exit. Registering
> > through usb_register() instead identifies the USB-serial core as its
> > owner, so a module reference does not retain the driver's allocation.
> 
> The change itself is fine (and restores the original intent) but there's
> no mention of this patch in the change log and not clear from this
> commit message why you want to fix it now (e.g. as nothing takes a
> module reference until later in this series).

The series is structured as follows: it begins with fixes needed to ensure the
remaining patches are error-free. This is why they are grouped together.

> 
> Note that this will also affect the async_probe module parameter which
> will now control both the USB driver and the USB serial driver.
> 
> Also it seems most of the findings in this series are LLM-assisted but I
> couldn't find any mention of how you used LLMs or links to Sashiko
> reports etc.

sashiko.dev, which runs gemini AI, is full of these reports.
v1: https://sashiko.dev/#/patchset/20261105-device-trust-core-v1-0-1e536825b4eb%40nvidia.com
v2: https://sashiko.dev/#/patchset/20261109-device-trust-core-v2-0-3b12d9a9f861%40nvidia.com
v3: https://sashiko.dev/#/patchset/20261118-device-trust-core-v3-0-d655875c4bfb%40nvidia.com
v4: https://sashiko.dev/#/patchset/20261124-device-trust-core-v4-0-037eb0d17b1f%40nvidia.com

In addition, I used local version of sashiko with two models: sol and opus-1m.

> 
> > Pass the serial module's owner and KBUILD_MODNAME to usb_register_driver().
> > Keep the module name separate from the USB driver name so built-in drivers
> > also link to the correct module.
> > 
> > Fixes: 68e24113457e ("USB: serial: rework usb_serial_register/deregister_drivers()")
> > Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> > ---
> >  drivers/usb/serial/usb-serial.c | 4 +++-
> >  include/linux/usb/serial.h      | 4 +++-
> >  2 files changed, 6 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
> > index 4a19621f08ba..ccbd0875339a 100644
> > --- a/drivers/usb/serial/usb-serial.c
> > +++ b/drivers/usb/serial/usb-serial.c
> > @@ -1513,6 +1513,7 @@ static void usb_serial_deregister(struct usb_serial_driver *device)
> >   * @serial_drivers: NULL-terminated array of pointers to drivers to be registered
> >   * @owner: owning module
> >   * @name: name of the usb_driver for this set of @serial_drivers
> > + * @mod_name: name of the module containing the serial drivers
> >   * @id_table: list of all devices this @serial_drivers set binds to
> >   *
> >   * Registers all the drivers in the @serial_drivers array, and dynamically
> > @@ -1520,6 +1521,7 @@ static void usb_serial_deregister(struct usb_serial_driver *device)
> >   */
> >  int __usb_serial_register_drivers(struct usb_serial_driver *const serial_drivers[],
> >  				  struct module *owner, const char *name,
> > +				  const char *mod_name,
> 
> Please keep owner and mod_name together here.

No problem.

Thanks

> 
> >  				  const struct usb_device_id *id_table)
> >  {
> >  	int rc;
> 
> Johan
