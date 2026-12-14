Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281162;
	b=hpsjCcuqg7cOacGV0UUMGnbiyc5RFfkODbcB4zcmO5vzgNUqozx2cJlaIiW1YG14MM0C
	 gEJDXfDF3V43o6vYFXC+MOAa1H7XiMH9EG/XFJrx8RHyY1OUp6lwp4gWi3QaWPNdmrkcd
	 ouXp5OC4im2E7qdwLk+8/jqxxJ+ZVlJhv5f7+hxaaJLzkj1EB0DTOEnwCYMaaoEi87w8M
	 p3+uSC87QcGKbXDC3VzFuFizIwB1eLVyqcM57Ua6SBNJFGOvtvXFdSBQGLypkP86YmrS5
	 gjrT7zSsDyQH+sdAj5d/7EIb/v9aRlaF0RfPo+JjM9+Bta17LQCXSRUqGP82S6qM2YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Gp+HUSQG5TNuYQ/jT8pqpIGOG1h/aiRBZipgQrSZ704=;
	b=xG7oqdcOxSpCOGmtG1ILKNxFpZpN57mmMc2y1zdyRdmhVH9d1TGQYiII5AiwDzJX3rTK
	 S7vLxo5oAALcNlBsOAwVfaw7HrQk+omjbZXakdBIhtlXO6hx7YET0n6MIugNPXnDtLLTK
	 XksZLpx19FrtuH7wxzZ9sDQcFES+zBitJqbbQqDiFoG8xJbElG5y9c5e7b1B7jOAWu23U
	 P2YgH/sCcq1VAwZV+4qcyFuQ+Xos5NIjj61abCPNy4ZwEO4uIiPVWR/OSfVZTNJf0i2Me
	 PBeq/wRDmJP25G7ArBGjJ9nZVSuJLex10ATJ20AFpDYiTak4IXmX3ERTDHAMurmCozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXUK3zVJ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45123606A33A
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 20:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45123606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXUK3zVJ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so547305e9.3
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 12:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281159; x=1797885959; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gp+HUSQG5TNuYQ/jT8pqpIGOG1h/aiRBZipgQrSZ704=;
        b=sXUK3zVJxsALFtjjkAqiPdNGye3nGcd/WaDDRNzzX1pmwshsMwO+XsvpIEaSqLNy2e
         eRcKXTFiLMZx05ooOLUC3G5sNxIYgyBVCdWW2/MLFrjfcvWGboM30++tmO+sWIDV+dER
         SLLVFMbqeLM5LAoJP2l6yI6vcjxBJrvREflWe4p71Bf9UcFlsJ0gIZDNoOy/8zXeoehT
         lmtpLB7eJG1wmSQ21ytFgwpOeA4x4E95xP+IqS5RUwqD27CsmXqcnJ6gBQNN1/yZw28y
         REWZDQ1qAH3dXjE75JKt6eah+QF7RVOo/t3XYH9kOzKVWoWepJFkK4fgIS4KSccuU91d
         t6fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281159; x=1797885959;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gp+HUSQG5TNuYQ/jT8pqpIGOG1h/aiRBZipgQrSZ704=;
        b=1IVvL6j7ZadHrRn41rA1q8dNLWnaagYlJFAQd6E48BJx0j2JNr5md4Xh7GSherbNBO
         xUXFoPQo4CRbrCT+qOheJpBEJAwfjPb0oh2zaXyAc4k27uJnufxqAfPIljZ0zfk4zjQt
         fnBr+t9PRbeegPrABAA1neWITD4BjLO3vPWmIhw/e1n0Ceg+TaKX0Yt2OYTzS1RcQODM
         aDmc6NorwEZm68fqSanIa3UuyP1cWOHNNZbNQA4PABJ8Jb9gLVFsBXS0x6E0PJtv0nMa
         qeLu3u1u6vWZwE3ILvjf3ExnHCN9HYzj7rzfTfeSQpem4AUnUUBowrEOhjlTY4iAJ7ul
         5tpw==
X-Forwarded-Encrypted: i=1; AL+hErEzwE9qcB2mvQZ1Bj17Y9MoljT3mbiq9POkT1ZKLVTW9mfanu1jlcRrqMwdJkEpMKpxlH4FlA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+AZwliXJpLxlZGSv6/xuynJvIuF5y9bZPCmnW6O8H8t26oct27
	m+ZnSjoran9ydeKKdYpxZEegpYwXukQL/OEMjYYYdIIjNnfQf+yyK2jT
X-Gm-Gg: AZFdTZcvj5tosSK3vSiFk8l3B9LknkwLqJg8/IjJ+q0p0kEvip4LQTsrdIB7p97DNA7
	VXckdQL6qeCy6ypcxieOofAZKvkAj60FVz1tTQ4r8s28yeqUl0w/X9QeBiQ/qTyce4Obcsa/hxm
	v6UgkJguRDzAxO2qH6/Z1GGzgvfM/PX8GY0GUv/lcfyTGms7hWR2GbEWTa+uPICs98nxXx9Uo9E
	StOPNTV14VkK0aWXC8TL/kz488Gs6AC04Em+VJyRnefscFgEEve/5Lx/LxqKbE6824nW1+fy4hV
	2S9W1nO5c6/GEvhUxLg9uOVtdjliYyrcGy4ksDV0a2RFc0ZN5eNLKeJeGUbVqAeqKQ/FJkKCXyK
	H3IgdDCzp8ycDMzi9Q4n3K5Qa3lGSnVIwUOpITEgyoQOhz4egkEwNMWUHoj2CWQ0G+kuEi2sSy3
	52mQXMP9sFa8DZut3gFGtbtSqaZGvRNQ4JpxMsyv/5d1zECcHp2cKgHlc4ccTkecxd6i3Prjl81
	Zv988CtXqbXYbYI+YZxDhzUq757SAG8P+fSR+Y58wxERZwmtZOpU7bg34sxbJXuJ2mUpZpV0xnS
	v+BxbvvQ7m5Oz5V8x09bXBI4PdCpKx6TgeYiOHhk/WCwMCC4hc8MIVhQAlHoYdGFvw==
X-Received: by 2002:a05:600c:6290:b0:4bc:3a74:5cdd with SMTP id 5b1f17b1804b1-4bc3a745ec6mr107230175e9.18.1797281158486;
        Mon, 14 Dec 2026 12:45:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm192497225e9.0.2026.12.14.12.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:45:58 -0800 (PST)
Date: Mon, 14 Dec 2026 20:45:56 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: Baolu Lu <baolu.lu@linux.intel.com>, Laurence Oberman
 <loberman@redhat.com>, linux-block@vger.kernel.org,
 linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev, Johnathan
 Chan <johnathanc@novasilicon.dev>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?=
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Jason
 Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Damien Le Moal
 <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, David Woodhouse
 <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel
 <cassel@kernel.org>, Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
Message-ID: <20261214204556.36907b3d@pumpkin>
In-Reply-To: <0F1E398F-1347-4554-B354-768F696F8FA3@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	<sashiko-outbox-256317@kernel.org>
	<E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
	<7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
	<52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
	<c42933be-35b5-4621-9981-a32dcb544230@linux.intel.com>
	<20261213103130.4117b1ae@pumpkin>
	<0F1E398F-1347-4554-B354-768F696F8FA3@posteo.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Transfer-Encoding: quoted-printable

On Sun, 13 Dec 2026 22:18:01 +0000
Tobias Laas <tobias.laas@posteo.de> wrote:

> Am 13.12.2026 11:31 schrieb David Laight:
> > On Sun, 13 Dec 2026 16:20:47 +0800
> > Baolu Lu <baolu.lu@linux.intel.com> wrote:
> >  =20
> >> On 12/10/2026 4:00 PM, Tobias Laas wrote: =20
> >> > Intel Haswell client processors have two DMAR units, one for the
> >> > integrated graphics (dmar0) and one for all other devices (dmar1). W=
hile
> >> > the latter supports superpages, they must be disabled when the integ=
rated
> >> > graphics is enabled to avoid DMAR faults. According to section 3.1 of
> >> > volume 1 of the Intel Haswell client datasheets (328897-010, 328901-=
006
> >> > and 329001-007), the BIOS is required to disable superpages in this =
case,
> >> > but unfortunately some implementations fail to do so.
> >> >
> >> > This can result in DMAR faults such as:
> >> > DMAR: DRHD: handling fault status reg 3
> >> > DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault addr
> >> > 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
> >> >
> >> > Before v6.13-rc1, the superpage level used was the smallest common
> >> > denominator across all DMAR units. Since the Haswell graphics DMAR u=
nit
> >> > reports SLLPS =3D 0, superpages were not used when the integrated gr=
aphics
> >> > was enabled. In this case, the BIOS exposes two DMAR units; it only
> >> > exposes one DMAR unit when integrated graphics is disabled.
> >> >
> >> > Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> >> > changed this by determining the supported superpage level independen=
tly
> >> > for each DMAR unit. So the non-graphics DMAR unit can now use superp=
age
> >> > mappings even though the graphics DMAR unit does not support them,
> >> > resulting in the faults described above.
> >> >
> >> > Various non-graphics devices can trigger these when intel_iommu=3Don,
> >> > including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM gue=
st,
> >> > an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f.2=
).
> >> >
> >> > The issue is more easily triggered with commit 9b8b84879d4a ("block:
> >> > Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased the def=
ault
> >> > max_sectors limit from 2560 to 8192. Since a superpage mapping can b=
e used
> >> > for I/O requests when max_sectors =E2=89=A5 4089, this change uncove=
rs the problem
> >> > on my system: the kernel fails to mount the rootfs (XFS) on a SATA S=
SD
> >> > connected to the Intel AHCI controller due to DMAR faults.
> >> >
> >> > The issue can also be reproduced with the following commands:
> >> > echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
> >> >                                                  # v6.17-rc1
> >> > echo 64 > /proc/sys/vm/nr_hugepages
> >> > fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
> >> >      --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengi=
ne=3Dlibaio \
> >> >      --runtime=3D30 --time_based
> >> >
> >> > Since booting with intel_iommu=3Don,sp_off avoids the problem, disab=
le
> >> > superpages early during boot with a PCI class fixup when a Haswell
> >> > integrated graphics device is present (using INTEL_HSW_IDS from
> >> > include/drm/intel/pciids.h ).
> >> >
> >> > The issue appears to be limited to Haswell client processors: earlier
> >> > Intel Core generations do not support superpages in their IOMMUs, wh=
ile
> >> > both DMAR units support superpages starting with Broadwell.
> >> >
> >> > Tested on an ASRock H97M Pro4 mainboard (BIOS P2.30) with an Intel C=
ore
> >> > i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).
> >> >
> >> > Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> >> > Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
> >> > Closes: https://lore.kernel.org/20260929151832.80069-1-johnathanc@no=
vasilicon.dev
> >> > Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> >> > Reported-by: Aigeus <info@aigeus.net>
> >> > Closes: https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509=
@linux.intel.com
> >> > Reported-by: Tobias Laas <tobias.laas@posteo.de>
> >> > Closes: https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@pos=
teo.de
> >> > Suggested-by: Bart Van Assche <bvanassche@acm.org>
> >> > Suggested-by: Laurence Oberman <loberman@redhat.com>
> >> > Link: https://askubuntu.com/q/1565093
> >> > Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
> >> > Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
> >> > Link: https://bugs.debian.org/1112627
> >> > Link: https://github.com/omacom/omarchy/issues/12550
> >> > Assisted-by: LLM
> >> > Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
> >> > Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> >> > Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> >> > Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> >> > Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> >> > Reviewed-by: Laurence Oberman <loberman@redhat.com>
> >> > Cc: stable@vger.kernel.org =20
> >>=20
> >> I would like to express my sincere thanks to everyone who helped repor=
t,
> >> test, root-cause, and ultimately put together this fix. Great team
> >> effort across the community!
> >>  =20
> >> > ---
> >> > Changes in v4:
> >> > - Resending because my email client broke the lines incorrectly
> >> > Changes in v3:
> >> > - Minor update of the loop to only call risky_device when there is a=
 match
> >> >    to avoid warnings for devices where the quirk does not apply
> >> >    (identified by Sashiko AI review)
> >> > Changes in v2:
> >> > - Fixed a logical error in the description identified by Sashiko AI =
review
> >> > - Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
> >> >    DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
> >> >    include/drm/intel/pciids.h as suggested by Sashiko AI review
> >> > ---
> >> >   drivers/iommu/intel/iommu.c | 29 +++++++++++++++++++++++++++++
> >> >   1 file changed, 29 insertions(+)
> >> >
> >> > diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu=
.c
> >> > index 5a2e705a2f2e..4121656cb269 100644
> >> > --- a/drivers/iommu/intel/iommu.c
> >> > +++ b/drivers/iommu/intel/iommu.c
> >> > @@ -23,6 +23,7 @@
> >> >   #include <linux/syscore_ops.h>
> >> >   #include <linux/tboot.h>
> >> >   #include <uapi/linux/iommufd.h>
> >> > +#include <drm/intel/pciids.h>
> >> >
> >> >   #include "iommu.h"
> >> >   #include "../dma-iommu.h"
> >> > @@ -4143,6 +4144,34 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL,=
 0x2e30, quirk_iommu_rwbf);
> >> >   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_=
rwbf);
> >> >   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_=
rwbf);
> >> >
> >> > +#define INTEL_DEV_ID(_id, ...) (_id)
> >> > +static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
> >> > +	INTEL_HSW_IDS(INTEL_DEV_ID)
> >> > +};
> >> > +
> >> > +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> >> > +{
> >> > +	int i;
> >> > +	/*
> >> > +	 * Haswell requires superpages to be disabled when integrated
> >> > +	 * graphics is enabled
> >> > +	 */
> >> > +	for (i =3D 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
> >> > +		    && (intel_iommu_superpage !=3D 0); i++) {
> >> > +		if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
> >> > +			if (risky_device(dev))
> >> > +				return;
> >> > +
> >> > +			pci_info(dev, "Disabling IOMMU superpages\n");
> >> > +			intel_iommu_superpage =3D 0;
> >> > +			break;
> >> > +		}
> >> > +	} =20
> >>=20
> >> One minor suggestion: could we return early if
> >> "intel_iommu_superpage =3D=3D 0"? For example:
> >>=20
> >> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> >> index 4121656cb269..2b9e6351d56f 100644
> >> --- a/drivers/iommu/intel/iommu.c
> >> +++ b/drivers/iommu/intel/iommu.c
> >> @@ -4152,12 +4152,15 @@ static const unsigned short
> >> intel_haswell_igfx_dev_ids[] =3D {
> >>   static void quirk_iommu_no_superpage(struct pci_dev *dev)
> >>   {
> >>          int i;
> >> +
> >> +       if (!intel_iommu_superpage)
> >> +               return;
> >> +
> >>          /*
> >>           * Haswell requires superpages to be disabled when integrated
> >>           * graphics is enabled
> >>           */
> >> -       for (i =3D 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
> >> -                   && (intel_iommu_superpage !=3D 0); i++) {
> >> +       for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++)=
 {
> >>                  if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i])=
 { =20
> > 	&& =20
> >>                          if (risky_device(dev))
> >>                                  return;
> >>  =20
> >> > +}
> >> > +
> >> > +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
> >> > +	PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16, quirk_iommu_no_superpage);
> >> > +
> >> >   #define GGC 0x52
> >> >   #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
> >> >   #define GGC_MEMORY_SIZE_NONE	(0x0 << 8) =20
> Hi David, hi Baolu,
>=20
> of course I can move the early return for intel_iommu_superpage =3D=3D 0 =
from the for-loop condition to a separate if statement before the loop for =
better readability.
>=20
> But before sending out a v5, I would like to understand David's comment: =
what is the motivation for merging both if statements?

I may have misread the diff due to the lines following not being
included.

(and keep email lines down to sane length)

David

> To be honest, I don't see how this improves the code, because I would sti=
ll need an extra if statement to set intel_iommu_superpage =3D 0 when dev->=
device =3D=3D intel_haswell_igfx_dev_ids[i] && !risky_device(dev) .
>=20
> For comparison, the suggested approach would look like this:
> for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
>         if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i] && risky_dev=
ice(dev))
>                 return;
>=20
>         if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
>                 pci_info(dev, "Disabling IOMMU superpages\n");
>                 intel_iommu_superpage =3D 0;
>                 break;
>         }
> }
>=20
> compared to the original approach
>=20
> for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
>         if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
>                 if (risky_device(dev))
>                         return;
>=20
>                 pci_info(dev, "Disabling IOMMU superpages\n");
>                 intel_iommu_superpage =3D 0;
>                 break;
>         }
> }
>=20
> >> If you respin this as v5, could you also address the findings from
> >> "./scripts/checkpatch.pl --strict"? =20
> Okay, if I understand correctly I should remove "Assisted-by: LLM".
>=20
> Regarding the checkpatch.pl warning about a too long line in the commit d=
escription: I believe this is a false positive. The following line is 74 co=
lumns long, which is within the 75 column limit documented at https://docs.=
kernel.org/process/submitting-patches.html :
> for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers th=
e problem
> However, checkpatch.pl seems to count =E2=89=A5 as 3 columns, presumably =
because it is 3 bytes long in UTF-8 encoding.
>=20
> Best regards,
> Tobias Laas
> >>=20
> >> Thanks,
> >> baolu
> >>  =20

