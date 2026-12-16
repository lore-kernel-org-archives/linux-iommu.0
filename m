Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434600;
	b=qnkx/RAHlZgo5ySX9m+mL+KVHn3H5sivc5EGG8TV7/BN1sW38EdIC257iknjApLIS/Uf
	 SCY35/+6xsIJazVBRjRFNCXVTe6VcQ8LXa8uEcFgHfDdo1dHIiC/dle7HT+5yZLTa+SzT
	 1uvIay3GR7XjZvGJnM6pYpaL5qszxhr5xKlm2thgHoBRONTNRN9x0jDnrg2ovSa4PqACW
	 CZL3HT6OimDnquGryBFRIbMb9QWHEfzkN7+EcjRlg/d7znZe7gy7uMzcE5rIZpi/UGzWB
	 Ytw73kVTTwi9ffQxV+AVrchD4y3CO5SgRqX2WmhX08Fk5aG2QSj7NODLeIW/4GyXh+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434600;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sNudzAP3VrDlfUPiB71X2BBJBW+xkI4IN5pPkrg0eMo=;
	b=KMQM/FKhRu2q8TK3R7XZST9a4miGN2Px6CXTgvKSOzGUuq5gGJunrPM1RX7QbUI5h0wh
	 sZ5aAkHcrhA6MgZ58CtmNoMhi2G0tjFcfOiz9FltNYfOLssgJk517FwlOjGiMmGHrkjPj
	 KCvTkMeQYmkXJHcw/EOMjvzG9/ZbJ4IuTnQFTg7GqbjI7zUVHqKOYX/itdhCLQw6D7VKT
	 nLnFwlzZSscY7IBbeL1LT7IyAgnl2PI2NkYIkyIwnBkS8l/9gRCIPZWdddoJfSrwtMBnZ
	 2wvch4HDsdsDmQ4H4VDW+c4EDo5wonJv5Nq10wiw/4cNG5AxDaZYNvDlTUUsKb9Qe+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbcoeae4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED52E606A321;
	Wed, 16 Dec 2026 15:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbcoeae4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B981F00936;
	Wed, 16 Dec 2026 15:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434599;
	bh=sNudzAP3VrDlfUPiB71X2BBJBW+xkI4IN5pPkrg0eMo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bbcoeae4dwNRImsGdhxN6dqpFl1KDjLUpzOG6+ZE5WR4x+G5pzSRHg+33pxSU5OI0
	 j8iO5rU5lXynJ8NTnBldogLy6X+XJUWhDspvW6p1kqEDpLJHB5Uij5Vdz0nu7zqoj8
	 i0OWBK3b2qQTW8W4nacVeBJIt4WfW318Cr904XRiQLEGh1y8++UiOWrYWeI7iv7fMJ
	 rQmKVzQdS1QVZR5RwT5eXfCQQ2NFqtcUjZx38X1gEC1skogtlW8/Vqjgm6avqMwgn4
	 vhzg29+fS6Cf+xjaeKPMIl3jK4twdz4lW9HfqWYiH8DcUQxFHWbopJxzYvV2stg25/
	 ooGJFRQ6sErIg==
Date: Wed, 16 Dec 2026 17:23:15 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>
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
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Greg Kroah-Hartman <gregkh@suse.de>, linux-sound@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v5 22/33] driver core: Expose device trust authorization
 interfaces
Message-ID: <20261216152315.GL32164@unreal>
References: <20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com>
 <20261203-device-trust-core-v5-22-485cc6eddd46@nvidia.com>
 <09caaddd-19a2-4422-9cfd-fb51cc3e6621@amd.com>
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
In-Reply-To: <09caaddd-19a2-4422-9cfd-fb51cc3e6621@amd.com>

On Fri, Dec 11, 2026 at 11:55:00PM +1100, Alexey Kardashevskiy wrote:
> On 3/12/26 23:03, Leon Romanovsky wrote:
> > From: Leon Romanovsky <leonro@nvidia.com>
> > 
> > An initrd must be able to authorize a blocked device after attestation and
> > distinguish that permission from a successful driver binding. Existing bus
> > authorization interfaces also need a way to grant access without bypassing
> > the common policy.
> > 
> > Expose policy and active trust through sysfs, with shared authorization
> > rules for bus callers. Authorizing a blocked device fixes the choice for
> > its lifetime, so a failed probe cannot reopen the decision. Require boot
> > opt-in for the new writable interface to preserve legacy attachment
> > assumptions.
> > 
> > Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> > ---
> >   Documentation/ABI/testing/sysfs-devices-trust |  32 +++++++
> >   MAINTAINERS                                   |   1 +
> >   drivers/base/base.h                           |   2 +
> >   drivers/base/core.c                           |  15 ++-
> >   drivers/base/trust.c                          | 129 ++++++++++++++++++++++++++
> >   include/linux/device.h                        |   5 +
> >   include/linux/device/trust.h                  |   3 +
> >   7 files changed, 186 insertions(+), 1 deletion(-)

<...>

> > +/**
> > + * device_trust_set_policy_locked - Request policy with the device locked
> > + * @dev: registered device
> > + * @policy: requested policy
> > + *
> > + * Apply the admission rules while the caller holds the device lock.
> > + *
> > + * Return: 0 on success, -EBUSY if the policy can no longer change, or
> > + * -ENODEV if the device is being removed outside explicit unrestricted mode.
> > + */
> > +int device_trust_set_policy_locked(struct device *dev,
> > +				   enum device_trust_policy policy)
> > +{
> > +	device_lock_assert(dev);
> > +	if (device_trust_policy_frozen())
> 
> a nit: "frozen" confused me, sounds more like "immutable" or "explicit_unrestricted".

Let's change to "immutable".

> 
> > +		return policy == dev->trust_policy ? 0 : -EBUSY;
> 
> a nit: EBUSY gives some hope that it is going to allow things some time later but this is not the case here. EPERM?

I agree that -EPERM will be cleaner.

> 
> 
> 
> Tested-by: Alexey Kardashevskiy <aik@amd.com>
> Reviewed-by: Alexey Kardashevskiy <aik@amd.com>

Thanks
