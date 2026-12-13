Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157895;
	b=Lw8f1CVuBDHVeIksv6IRkeS+MfvAlqY/fMd9NSlvJHRacMuQGHnjJO5sjgSxmS5EMFzd
	 9ZkPUmD5F3FkSBoefj3fAUXTWi/ut2xt7Cze5c6PPUlhCccsIP1DnNn2z8TfMhmn6vgLA
	 RwwN85SFVO18ZrX5MYtW89rU96gN10mw2oEGmwAWZeHWsJWa59ww/xkpo8MnhIqLP7Qu7
	 ZywL7uCvV6Uo84Vq+CJ3seWjBLUnk7BC1HNaUnRNB3w0ecEiG/ku2kPqPdbwXS6SeaR4f
	 3m/Q7UYa/fpwZHkutx5F9LZkzFiVFTKbBngPY2LLvVxV8RxamLr2WH6vC88FzTv3lQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6hBErixlBDxMIetTQwMTb1OhEiTXcN+OU/69saXbdmk=;
	b=a4+EmBt258PfpTRuHKgYAvtW0IGxGg03mjSxByfVkjzI0IUXTtIr3yWiQEpBnUePUlFX
	 Yg1NPzV9U4wPbN5i/lDq4G6hQeMbjBJx0PpdQwS0up2w7mGaHJtEwE8ItIphy3v80w5+u
	 WOnKQxqSi7U6vlFmwLyn7lk9PGwuxD/+Bbksb+PbHk10HPmVg45b5o0wSel7/YhFr/Ato
	 ZNU7kPiT91GK6HkTOmVMiTokMqk3RXwLiFcg9ue+emWTQf+LFgIy3gfk869tpSI4T5lOH
	 Jb85u8GlnalnkJcWep4bXDHl/wC/VQ2Ui0564VkZP0lH13ZQospOqhNcyARxxmDHHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGKhP3Et;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2F1606A330
	for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 10:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2F1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGKhP3Et
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1383091f8f.1
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 02:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157892; x=1797762692; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6hBErixlBDxMIetTQwMTb1OhEiTXcN+OU/69saXbdmk=;
        b=PGKhP3EtCeajeWWMeEo6svfRoLznimGPlhFPTQciD3ougKlEqEpI8BcGnIvGDVxgWo
         5Xk3Bw/3JZkOcQ92s57QYntzPSAHtq7pKoQPjfo74kp3yC7uVdJF9ra0CgweLgTaSj4F
         /nyBPmMnaxJrJHs18AMWMu4Uf1jhR9pcfCe4kkSDc2UZK9/jYlENlUO031kw943kwG0q
         d0LKaVFrXbXYm0vSobSI6lMtmMz98dL4kpJSFcp9wc669Kuxf6LvieJh8Mv64gDaQE3E
         uSZ7q40t4nPW/1TxSNENk6QDLRGe17l8zes3IHbwW1oe7azLQZU7WwqTcoe2DVgq+vl6
         lnIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157893; x=1797762693;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6hBErixlBDxMIetTQwMTb1OhEiTXcN+OU/69saXbdmk=;
        b=ZUjWrOmzVROoejTleP2hjT/gA+pBXC6/OGUBYGuh16mwnRLoSuOH0BexNQX5rYa27w
         O2FCKKSO8br+OoTrYqGqxatmRQwUOGTclWiTANaHQXQiUSp9RPlBSs2x/41HYr/bA/fV
         GlsuYUqVnN2nI74rSCpaG5uZAUsz81CXNSnZE1P9dp/T75psri4NMkz2aq300jMC6CUg
         pb70/Z8Hy1rNW+gaekRpHaVlQ9buZXv9imIiqaigUbdZ4CfGKnSI2+zJxwTIBUvtQyux
         WZIfnT701S3L9BKCoPfLdhJTpC2sWANedvazXZkAallJJMok1WwLDEm9xvZUz2L8qSA7
         Kh1w==
X-Forwarded-Encrypted: i=1; AL+hErEGtlJF7ZrdLcSU7Z2k4FVAx7iIwaZHRy3G3CjJXA85ZL4gYp0R/vKNJm+y1BWO6z0s3MQv4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEhzr5Jug9lvka+quqD/MKjCpPzXmIWHRfmgt6kXYluDw7hT0iz
	KMfKxLtxRX5Vq3BLAj3r/qAdDswRHL5pGDPm/kUzw7qUG+NnQsTqxniS
X-Gm-Gg: AZFdTZf9Yz+oTzJt1KaBv6brJ8DqOvHoNZsNvxsETcBQe6tB2It9cahNs0H2jJ9KCEs
	x47ZRAb7WPhhehB7JV8CVSRmrsbXnR3bb4W7Nl1ofZy8/KaGOPb16mLHzviV7E5GCLWMrVhRnmc
	3OEuqPk8mBNvTltx9vS2EiJfwTdP556/ztQyKEM4zJx1/+IqGTk5QOu3OOQ7nVfWY/PQZ2Q3y6m
	B+kGCdSWvC23rpXpu81ltHIzmmx9i8JE+/Sjh0mA+6w1xju8ytxIhME+TPqptsNCBHFITNut+1o
	2AjVAJOEx1TspTdW826IQUkCEl9/pzNYOrqLyXa9/M58mD6ZLgU7dLZ8m/fTkjSOQdBX/wvmgGp
	NzvqJyHSPj7Kq5KXuaydHqnWImVmUww/rQQaOOIHuEdm618EDSRz6BUuZxpSRxrU7Ecu5tHIGjr
	C4drKvvlhsX23/zlAk2BOOImCRhMkl4T8zofAJbSwIS6JWq00d7khN3ALT6Ix2hnslIwxD/ppNK
	FKUsJrvYI+QQUSz5vfFgU0htPEyQ2H+0+gWHBecostJ0OIc6vniD4I7lxgiYxNOtKSRICJwjhdG
	8iCxw9xnBl8JpF1w7uHSayygdIUMiaekYjj3gNiDlzE3F0dl7QDx5CQlQJTb+e+SjQ==
X-Received: by 2002:a05:6000:4912:b0:4e0:24a1:6428 with SMTP id ffacd0b85a97d-4e4b76c2c0cmr8446806f8f.26.1797157892493;
        Sun, 13 Dec 2026 02:31:32 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ccf2sm2938441f8f.41.2026.12.13.02.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:31:32 -0800 (PST)
Date: Sun, 13 Dec 2026 10:31:30 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Tobias Laas <tobias.laas@posteo.de>, Laurence Oberman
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
Message-ID: <20261213103130.4117b1ae@pumpkin>
In-Reply-To: <c42933be-35b5-4621-9981-a32dcb544230@linux.intel.com>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	<sashiko-outbox-256317@kernel.org>
	<E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
	<7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
	<52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
	<c42933be-35b5-4621-9981-a32dcb544230@linux.intel.com>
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

On Sun, 13 Dec 2026 16:20:47 +0800
Baolu Lu <baolu.lu@linux.intel.com> wrote:

> On 12/10/2026 4:00 PM, Tobias Laas wrote:
> > Intel Haswell client processors have two DMAR units, one for the
> > integrated graphics (dmar0) and one for all other devices (dmar1). While
> > the latter supports superpages, they must be disabled when the integrat=
ed
> > graphics is enabled to avoid DMAR faults. According to section 3.1 of
> > volume 1 of the Intel Haswell client datasheets (328897-010, 328901-006
> > and 329001-007), the BIOS is required to disable superpages in this cas=
e,
> > but unfortunately some implementations fail to do so.
> >=20
> > This can result in DMAR faults such as:
> > DMAR: DRHD: handling fault status reg 3
> > DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault addr
> > 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
> >=20
> > Before v6.13-rc1, the superpage level used was the smallest common
> > denominator across all DMAR units. Since the Haswell graphics DMAR unit
> > reports SLLPS =3D 0, superpages were not used when the integrated graph=
ics
> > was enabled. In this case, the BIOS exposes two DMAR units; it only
> > exposes one DMAR unit when integrated graphics is disabled.
> >=20
> > Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> > changed this by determining the supported superpage level independently
> > for each DMAR unit. So the non-graphics DMAR unit can now use superpage
> > mappings even though the graphics DMAR unit does not support them,
> > resulting in the faults described above.
> >=20
> > Various non-graphics devices can trigger these when intel_iommu=3Don,
> > including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM guest,
> > an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f.2).
> >=20
> > The issue is more easily triggered with commit 9b8b84879d4a ("block:
> > Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased the default
> > max_sectors limit from 2560 to 8192. Since a superpage mapping can be u=
sed
> > for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers =
the problem
> > on my system: the kernel fails to mount the rootfs (XFS) on a SATA SSD
> > connected to the Intel AHCI controller due to DMAR faults.
> >=20
> > The issue can also be reproduced with the following commands:
> > echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
> >                                                  # v6.17-rc1
> > echo 64 > /proc/sys/vm/nr_hugepages
> > fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
> >      --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengine=
=3Dlibaio \
> >      --runtime=3D30 --time_based
> >=20
> > Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
> > superpages early during boot with a PCI class fixup when a Haswell
> > integrated graphics device is present (using INTEL_HSW_IDS from
> > include/drm/intel/pciids.h ).
> >=20
> > The issue appears to be limited to Haswell client processors: earlier
> > Intel Core generations do not support superpages in their IOMMUs, while
> > both DMAR units support superpages starting with Broadwell.
> >=20
> > Tested on an ASRock H97M Pro4 mainboard (BIOS P2.30) with an Intel Core
> > i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).
> >=20
> > Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> > Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > Closes: https://lore.kernel.org/20260929151832.80069-1-johnathanc@novas=
ilicon.dev
> > Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > Reported-by: Aigeus <info@aigeus.net>
> > Closes: https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@li=
nux.intel.com
> > Reported-by: Tobias Laas <tobias.laas@posteo.de>
> > Closes: https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo=
.de
> > Suggested-by: Bart Van Assche <bvanassche@acm.org>
> > Suggested-by: Laurence Oberman <loberman@redhat.com>
> > Link: https://askubuntu.com/q/1565093
> > Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
> > Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
> > Link: https://bugs.debian.org/1112627
> > Link: https://github.com/omacom/omarchy/issues/12550
> > Assisted-by: LLM
> > Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
> > Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > Reviewed-by: Laurence Oberman <loberman@redhat.com>
> > Cc: stable@vger.kernel.org =20
>=20
> I would like to express my sincere thanks to everyone who helped report,
> test, root-cause, and ultimately put together this fix. Great team
> effort across the community!
>=20
> > ---
> > Changes in v4:
> > - Resending because my email client broke the lines incorrectly
> > Changes in v3:
> > - Minor update of the loop to only call risky_device when there is a ma=
tch
> >    to avoid warnings for devices where the quirk does not apply
> >    (identified by Sashiko AI review)
> > Changes in v2:
> > - Fixed a logical error in the description identified by Sashiko AI rev=
iew
> > - Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
> >    DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS from
> >    include/drm/intel/pciids.h as suggested by Sashiko AI review
> > ---
> >   drivers/iommu/intel/iommu.c | 29 +++++++++++++++++++++++++++++
> >   1 file changed, 29 insertions(+)
> >=20
> > diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> > index 5a2e705a2f2e..4121656cb269 100644
> > --- a/drivers/iommu/intel/iommu.c
> > +++ b/drivers/iommu/intel/iommu.c
> > @@ -23,6 +23,7 @@
> >   #include <linux/syscore_ops.h>
> >   #include <linux/tboot.h>
> >   #include <uapi/linux/iommufd.h>
> > +#include <drm/intel/pciids.h>
> >=20
> >   #include "iommu.h"
> >   #include "../dma-iommu.h"
> > @@ -4143,6 +4144,34 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x=
2e30, quirk_iommu_rwbf);
> >   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_rwb=
f);
> >   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_rwb=
f);
> >=20
> > +#define INTEL_DEV_ID(_id, ...) (_id)
> > +static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
> > +	INTEL_HSW_IDS(INTEL_DEV_ID)
> > +};
> > +
> > +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> > +{
> > +	int i;
> > +	/*
> > +	 * Haswell requires superpages to be disabled when integrated
> > +	 * graphics is enabled
> > +	 */
> > +	for (i =3D 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
> > +		    && (intel_iommu_superpage !=3D 0); i++) {
> > +		if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
> > +			if (risky_device(dev))
> > +				return;
> > +
> > +			pci_info(dev, "Disabling IOMMU superpages\n");
> > +			intel_iommu_superpage =3D 0;
> > +			break;
> > +		}
> > +	} =20
>=20
> One minor suggestion: could we return early if
> "intel_iommu_superpage =3D=3D 0"? For example:
>=20
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 4121656cb269..2b9e6351d56f 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -4152,12 +4152,15 @@ static const unsigned short=20
> intel_haswell_igfx_dev_ids[] =3D {
>   static void quirk_iommu_no_superpage(struct pci_dev *dev)
>   {
>          int i;
> +
> +       if (!intel_iommu_superpage)
> +               return;
> +
>          /*
>           * Haswell requires superpages to be disabled when integrated
>           * graphics is enabled
>           */
> -       for (i =3D 0; (i < ARRAY_SIZE(intel_haswell_igfx_dev_ids))
> -                   && (intel_iommu_superpage !=3D 0); i++) {
> +       for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
>                  if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
	&&
>                          if (risky_device(dev))
>                                  return;
>=20
> > +}
> > +
> > +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
> > +	PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16, quirk_iommu_no_superpage);
> > +
> >   #define GGC 0x52
> >   #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
> >   #define GGC_MEMORY_SIZE_NONE	(0x0 << 8) =20
>=20
> If you respin this as v5, could you also address the findings from
> "./scripts/checkpatch.pl --strict"?
>=20
> Thanks,
> baolu
>=20

