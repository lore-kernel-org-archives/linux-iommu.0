Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005736;
	b=HCAnxrrvLTgSnWRl9hw11qRUzYD5WkM1RgD8f6WlfrRqr5MCgDBEwr3o+xp9jew73H/v
	 E+Bn84DhmGErjBgkAefT6DwqQVsk8OxtRCTDQADb8xmRANX93wT772AIqlztUXj3VrnDH
	 IQFZiuWEoaa0OLQxp53AAh6o/NRVaSAuTH2yHr29sDk2fpCgY8fC+wCzOYMVyQulH57pz
	 bxRS7/88Ul8O3Qo4SDMqi5y0VhyyZR3gr9rRePHxvUdcTsmpH9nhuXU0bGScLC6JQVYPY
	 +kSJ8eUGqtoplNV0BG9y2mvC8mqIeD/MWvM6mz5LiDPPs35jxKUzBcGj3fuMkzo5T2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005736;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hOGJafJYtVZQE9oHTFWYh4Ua2tEPpp68Z/oRIecqAx0=;
	b=jhT6I/A/9EV6H7kyoFlb0xPmJ6s3H2aJnzswcP04U2V4a77RTvYXPSFxKuiN0E9i8oPk
	 PS4u0uoO0VZrHHUJjwfRpK8HYq4k2ai4s+cim6dChPJK9rU1WbWMd1beGpQeI1BC97OgF
	 k/4iyMaS6GheP5DK3mgBdSuEXLOWVypKgpDdjDOtRFDizo3ba7YbCYKxHDJ5yWi/cDcnB
	 Sq18NVAdX6uQ9oo5v16qFBuVsOC3d0ZvCkJQKCD4WSBDEK3n4ruUEpN2WNa642Hux64NC
	 EzBJ4thF2uVysmfzDGvbVgfiIpv5DrT73FHW1iCBgkvN0TObwoSw9+CocrvBTMtRr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J3xipbou;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5A1606A325;
	Mon, 30 Nov 2026 02:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5A1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J3xipbou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796005734; x=1827541734;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3ps5lJxL8+mzju3DskaGXB03PBNLojiA07DtrjF4QN4=;
  b=J3xipbou0lNOUHNNQt2UwyGEVkP3tBWSB6FG3xuPJb+ZQwKh+4PTnlV8
   0IJ0qPuRu6ZzXwYXtW3ilkXnkdROCJp486w+sHHGx80WfaCoEIJ83jHEp
   KJ7v5tnuPfIWPLerOUoWHz9hTA9RR96oRdMmkDBvLwLizMopsBLMj3rld
   xmEFhdSOVSRu9bbGo7vPF7KtM3S1gWWQDDSYeo4PTek2gZr43cqZOlK2u
   Bnol6aWP/xNt/zJRVE+1+6YU2Va9jNW/Onw1sR9sIuc8BLn6CQE8TVgx3
   S6bL2X7KuEwGkQHt6t7fJB3JZhVT8Rc7fC6lACP1qb2rKQqKIeBsP1/JY
   A==;
X-CSE-ConnectionGUID: 52ccoNyWT2Wmkm6jRiTIeQ==
X-CSE-MsgGUID: YeC6m5cJT4mktsVZAt+Y5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4811890"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4811890"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:28:53 -0800
X-CSE-ConnectionGUID: iDQHFH7VSumKrF8UdTUZhw==
X-CSE-MsgGUID: ZCRqYLY2SHOIQInv9sSDjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12688795"
Received: from unknown (HELO gnr-sp-2s-612) ([10.112.229.148])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:28:45 -0800
Date: Mon, 30 Nov 2026 10:28:38 +0800
From: Zhenzhong Duan <zhenzhong.duan@intel.com>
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
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH 16/17] driver core: Document trust admission and initrd
 authorization
Message-ID: <awzfVpjr0UWk5PJD@gnr-sp-2s-612>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-16-1e536825b4eb@nvidia.com>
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
In-Reply-To: <20261105-device-trust-core-v1-16-1e536825b4eb@nvidia.com>

On Thu, Nov 05, 2026 at 01:42:29PM +0200, Leon Romanovsky wrote:
> From: Leon Romanovsky <leonro@nvidia.com>
> 
> Policy agents and bus drivers need a shared definition of authorization,
> commitment and active trust across boot and device lifetime.
> 
> Document the admission state machine and disabled-to-authorized initrd
> sequence, including built-in probes and pending work. Explain DMA domain
> preparation, binding restrictions, device replacement and current userspace
> integration requirements. Distinguish attestation and containment from the
> permission to bind a functional driver.
> 
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> ---
>  .../driver-api/driver-model/device-trust.rst       | 294 +++++++++++++++++++++
>  Documentation/driver-api/driver-model/index.rst    |   1 +
>  2 files changed, 295 insertions(+)
> 
> diff --git a/Documentation/driver-api/driver-model/device-trust.rst b/Documentation/driver-api/driver-model/device-trust.rst
> new file mode 100644
> index 0000000000000..1013784daeaca
> --- /dev/null
> +++ b/Documentation/driver-api/driver-model/device-trust.rst
> @@ -0,0 +1,294 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +============
> +Device trust
> +============
> +
> +Device trust controls how the kernel uses a device. It does not verify the
> +device's identity or firmware. Driver core tracks the requested policy,
> +permission to bind, and active trust level separately.
> +
> +Policy and active trust
> +=======================
> +
> +The writable ``trust_policy`` attribute accepts ``default``, ``disabled``,
> +``adversary``, or ``full``. The bus may set the initial policy; otherwise it
> +starts as ``default``. Boot options can override it for all devices, a
> +named driver, or an individual device. See `Boot policy`_ for precedence.
> +
> +The read-only ``trust`` attribute reports the active trust level:
> +
> +``DEVICE_TRUST_DISABLED`` (``disabled``)
> +  There is no active driver setup or binding. The requested policy decides
> +  whether a later bind is allowed.
> +
> +``DEVICE_TRUST_ADVERSARY`` (``adversary``)
> +  The kernel treats the device as potentially malicious. The bus and DMA
> +  layers must enforce the restrictions needed to operate it.
> +
> +``DEVICE_TRUST_FULL`` (``full``)
> +  The device uses the normal privileges allowed by the bus and DMA policy.
> +
> +Policy resolution
> +=================
> +
> +A bus can implement ``bus_type::trust_resolve`` to choose the active level
> +from the device, candidate driver, and requested policy. For ``default``,
> +it may use topology or firmware information. Other policies must resolve
> +to the matching level or fail.
> +
> +The callback must not enable the device or grant DMA access. Those steps
> +belong in setup callbacks, after resolution and before probe.
> +
> +Without this callback, ``default`` and ``full`` resolve to
> +``DEVICE_TRUST_FULL``, and ``adversary`` to ``DEVICE_TRUST_ADVERSARY``.
> +Explicit ``disabled`` blocks binding. The bus remains responsible for
> +enforcing the chosen level's restrictions.
> +
> +Admission and policy writes
> +===========================
> +
> +Authorization is userspace's choice of adversary or full for a disabled
> +device. Commitment happens when the kernel accepts a policy and operating
> +level, before starting driver setup. Both limit later policy changes.
> +
> +The states below are internal; they are not additional sysfs values.
> +``P`` is the requested policy and ``L`` is the committed operating level.
> +
> +.. list-table:: Admission states
> +   :header-rows: 1
> +   :widths: 25 40 35
> +
> +   * - State
> +     - Meaning
> +     - Policy writes
> +   * - SELECTABLE
> +     - The device has not been authorized or committed.
> +     - Any policy is allowed. Selecting disabled enters WAITING.
> +   * - WAITING
> +     - Policy is disabled - no operating level is committed.
> +     - Choose adversary or full to enter AUTHORIZED(P).
> +   * - AUTHORIZED(P)
> +     - Userspace has chosen adversary or full from WAITING.
> +     - The policy cannot change, even before setup begins.
> +   * - COMMITTED(P, L)
> +     - The kernel has accepted P and L for setup.
> +     - Neither the policy nor the operating level can change.
> +
> +Bus defaults and boot options set the initial state: disabled starts in
> +WAITING; other policies start in SELECTABLE. Driver boot rules apply later,
> +when a matching driver attempts to bind. They may still replace this
> +initial state, including WAITING, unless a per-device boot entry or a
> +successful policy write takes precedence.
> +
> +Userspace cannot move WAITING back to SELECTABLE by writing ``default``.
> +Choosing adversary or full from WAITING locks that policy immediately.
> +
> +After boot initialization, the state transitions are::
> +
> +  SELECTABLE ----select disabled----> WAITING
> +      |                                 |
> +      |                             authorize
> +      |                           adversary/full
> +      |                                 |
> +      |                                 v
> +      |                            AUTHORIZED(P)
> +      |                                 |
> +      +------ permitted resolution -----+
> +                       |
> +                       v
> +                 COMMITTED(P, L)
> +
> +Binding and device lifetime
> +============================
> +
> +A manual bind that reaches WAITING returns ``-EPERM`` before driver or DMA
> +setup. Automatic matching skips the rejected driver and tries the next
> +candidate. Repeated rejected attempts leave the policy writable for later
> +authorization.
> +
> +Active trust stays at L through DMA setup, probe, operation, removal, and
> +``bus_type::dma_cleanup``. It returns to disabled only after cleanup ends.
> +
> +The state lasts for the device object's lifetime, including the switch
> +from initrd to the root filesystem. Unbinding and rebinding a registered
> +device does not reset it. A removed device cannot be registered again; a
> +new object starts with bus and boot policy.
> +
> +A driver can claim a USB interface before it is registered. The claim fails
> +if the interface's own policy is disabled. A driver rule and other claims
> +are admitted when the interface is registered, and a refusal then releases
> +the claim. The policy of a claimed interface cannot be changed, and
> +registration does not admit it while ``drivers_autoprobe`` is disabled.
> +
> +Boot policy
> +===========
> +
> +Built-in drivers can probe before userspace starts. Use boot options to
> +set their initial policy. All three options accept default, disabled,
> +adversary, and full.
> +
> +``device_trust.default=`` sets policy for all devices. If omitted or set
> +to default, it preserves bus policy. Other values replace bus policy,
> +including topology and removability defaults. The last valid value wins;
> +invalid values are reported and ignored.
> +
> +``device_trust=`` sets policy for individual devices::
> +
> +  device_trust=pci:0000:01:00.0=adversary,pci:0000:02:00.0=disabled
> +
> +Each entry is ``<bus>:<device>=<policy>``. Names must match
> +``/sys/bus/<bus>/devices/<device>`` exactly. The first colon separates the
> +bus name; later colons are part of the device name. Names cannot contain
> +whitespace, control characters, commas, equals signs, or double quotes.
> +Wildcards are not supported.
> +
> +A device entry overrides driver rules, the global setting, and bus policy,
> +regardless of option order. Explicit default asks the bus or generic
> +resolver to choose a level, even if the global setting is disabled. The
> +last entry for a device wins. If the option is repeated, the last valid
> +list replaces all earlier lists. A malformed list is ignored in full,
> +with a warning.
> +
> +``device_trust.driver=`` sets policy by driver name::
> +
> +  device_trust.driver=pci:e1000=disabled,pci:nvme=full
> +
> +Each entry is ``<bus>:<driver>=<policy>``. Use exact names from
> +``/sys/bus/<bus>/drivers/<driver>``, not module names or aliases. The name
> +restrictions and list handling are the same as for device entries. The
> +two lists are independent. Driver rules cover built-in drivers, modules,
> +and hotplug.
> +
> +The first bind attempt with a matching driver rule applies it before
> +resolution and setup. It overrides bus and global defaults, including
> +global disabled. It cannot override a per-device entry, any successful
> +sysfs policy write, or an existing authorization or commitment. It applies
> +only once per device object, even if resolution or setup fails.

In a corner case, if two drivers matching a device, first failed probe and
next driver inherits a policy that was chosen for a different driver.
E.g., device_trust.driver=pci:drvA=full,pci:drvB=adversary

drvB's policy is ignored, and drvB runs at FULL instead of the ADVERSARY level
it was configured for.

Do we allow driver policy outlive beyong that driver's binding lifetime.

Thanks
Zhenzhong

> +
> +After a disabled driver rule applies, rejected probes and driver changes
> +leave the device in WAITING until userspace authorizes it. Before any rule
> +applies, a driver with no matching rule may still bind. Use global or
> +per-device disabled to block every driver.
> +
> +For example, an initrd can hold all devices except one needed at boot::
> +
> +  device_trust.default=disabled device_trust=pci:0000:00:01.0=full
> +
> +Include exceptions for every device and supplier needed to reach the
> +initrd and perform attestation. These exceptions allow operation before
> +fresh initrd attestation. Unlisted devices stay disabled even if their
> +bus would normally choose adversary or full.
> +
> +Global and per-device rules apply before device registration. Buses that
> +need policy earlier call ``device_trust_init()`` after setting the bus,
> +name, and initial policy. PCI does this during discovery, before header
> +fixups, ACS setup, and IOMMU configuration. PCI applies topology and
> +removability defaults only to default policy. A child's explicit boot
> +entry overrides inherited policy. Driver rules wait until a candidate
> +driver is known and cannot change these earlier discovery choices.
> +
> +All boot rules remain available for newly discovered devices. Reapplying
> +initialization to an already registered device does not reset its state.
> +These options are not runtime controls or proof of hardware identity.
> +Disabled blocks early binding and allows later authorization. Adversary
> +and full permit early binding without fresh initrd attestation.
> +
> +DMA containment
> +===============
> +
> +Disabled blocks driver binding, not DMA that hardware starts on its own.
> +The bus and IOMMU must provide containment while a device waits for
> +authorization.
> +
> +For PCI devices whose policy is disabled or adversary at discovery, the
> +IOMMU core selects a strict translated default domain for the whole group.
> +AMD domain selection and Intel bypass checks apply the same restriction.
> +This prepares a disabled device for later adversary authorization without
> +granting permission to bind. Later full authorization may keep these
> +restrictions. PCI does not record the ATS capability of such a device, even
> +after a later full authorization, and sets ACS Translation Blocking for it
> +where the path supports it.
> +
> +Adversary does not require an IOMMU. Without an IOMMU group, or with IOMMU
> +support compiled out, binding uses the platform's normal DMA configuration.
> +Adversary policy alone does not provide DMA isolation.
> +
> +Binding does not check the IOMMU domain. Neither a driver rule nor a sysfs
> +policy write reconfigures it, so a policy selected after discovery may
> +bind with an identity or deferred-invalidation domain. Select the policy
> +with ``device_trust=`` or ``device_trust.default=`` for it to apply at
> +discovery. Outside PCI, discovery does not select a domain. Changing a
> +group's domain type through sysfs is not checked against trust. A setup
> +failure after commitment leaves the chosen mode fixed; it cannot fall back
> +to full.
> +
> +Adversarial IOMMU mappings that are not aligned to IOMMU pages need an
> +active SWIOTLB bounce-buffer pool. Low-memory x86 systems may need
> +``swiotlb=force`` to keep this pool available. Without it, mappings can fail
> +even after the driver binds.
> +
> +Drivers marked ``driver_managed_dma`` bypass the kernel DMA API's default
> +domain handling and must provide their own DMA containment. Drivers that
> +do not use DMA need no domain.
> +
> +Initrd attestation sequence
> +===========================
> +
> +For a device that uses normal driver attachment, such as a PCI function:
> +
> +1. Boot with ``device_trust.default=disabled`` to hold all devices, or
> +   ``device_trust=pci:0000:01:00.0=disabled`` to hold one. Add exceptions
> +   needed to reach the initrd and provide DMA containment while waiting.
> +   ``device_trust.driver=pci:e1000=disabled`` can instead hold a known
> +   driver; global disabled also covers other drivers. Disabled attempts
> +   remain in WAITING, including attempts by built-in drivers.
> +2. In the initrd, control probing and attest the current device through a
> +   transport that works without its functional driver. Keep policy disabled
> +   during verification and preparation. Leave it disabled if verification
> +   fails or is unavailable. Removal or replacement invalidates the result;
> +   a reused bus address is not proof of identity. Repeat attestation if a
> +   reset or preparation step invalidates the evidence.
> +3. Once all checks and preparation are complete, write adversary or full
> +   to ``trust_policy``. This locks the choice and allows binding.
> +4. Request binding through ``drivers_probe`` or another attach path. The
> +   kernel commits the operating level before setup. Retries keep the same
> +   policy and level. An attachment deferred before the driver's probe
> +   callback returns ``-EAGAIN``; retry later. A successful write does not
> +   guarantee that a driver bound, so check the device's ``driver`` link.
> +
> +Queued or concurrent probes may start as soon as step 3 completes, before
> +step 4. Evidence must still be valid when authorizing the device.
> +Boot exceptions that permit adversary or full allow early operation
> +without fresh initrd attestation.
> +
> +The kernel interface provides neither an attestation transport nor a verifier.
> +
> +Driver use and independent properties
> +=====================================
> +
> +Drivers read active trust with ``device_get_trust_level()`` or
> +``device_is_adversarial()``. They may cache it while bound, but must not
> +change requested policy or treat trust as proof of other security
> +properties. Use the adversary check for features such as peer-to-peer DMA,
> +device memory, PASID/SVA, or paths that bypass the DMA API. General DMA
> +containment belongs in bus and IOMMU code.
> +
> +Discovery code uses ``device_policy_is_adversarial()`` to check requested
> +policy before binding or after unbind. This helper does not resolve
> +default policy or report active trust.
> +
> +Code that needs the level fixed for the device's lifetime can use
> +``device_get_committed_trust_level()``. It returns disabled before
> +commitment and the fixed level afterwards, including after failed setup
> +or unbind. It does not permit operation while unbound.
> +
> +Trust does not describe transport protection, TDISP T=1/RUN, link
> +encryption, private MMIO, verified evidence, or access to private versus
> +shared memory. T=1 can use either adversary or full. In particular,
> +``force_dma_unencrypted()`` describes DMA addressability and must not be
> +derived from trust.
> +
> +Policy writes cannot revoke authorization or switch an operating device
> +between adversary and full. Stopping it requires a separate procedure to
> +quiesce the driver, tear down DMA, and contain the device on its bus.
> diff --git a/Documentation/driver-api/driver-model/index.rst b/Documentation/driver-api/driver-model/index.rst
> index abeb4b36636b6..af547cd13b2c4 100644
> --- a/Documentation/driver-api/driver-model/index.rst
> +++ b/Documentation/driver-api/driver-model/index.rst
> @@ -9,6 +9,7 @@ Driver Model
>     bus
>     design-patterns
>     device
> +   device-trust
>     devres
>     driver
>     overview
> 
> -- 
> 2.56.0
> 
